# ============================================================
# MASTER NIC
# ============================================================

resource "azurerm_network_interface" "master" {
  name                = "${var.master_vm}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = local.public_subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.master.id
  }
}

resource "azurerm_public_ip" "master" {
  name                = "${var.master_vm}-ip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface_security_group_association" "master" {
  network_interface_id      = azurerm_network_interface.master.id
  network_security_group_id = local.master_sg_id
}

# ============================================================
# AGENT NIC
# ============================================================

resource "azurerm_network_interface" "agent" {
  name                = "${var.agent_vm}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = local.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface_security_group_association" "agent" {
  network_interface_id      = azurerm_network_interface.agent.id
  network_security_group_id = local.agent_sg_id
}

# ============================================================
# MASTER VM
# ============================================================

resource "azurerm_linux_virtual_machine" "master" {
  name                = var.master_vm
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = "Standard_D2s_v3"

  admin_username = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.master.id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = local.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "almalinux"
    offer     = "almalinux-x86_64"
    sku       = "9-gen2"
    version   = "latest"
  }
}

# ============================================================
# AGENT VM
# ============================================================

resource "azurerm_linux_virtual_machine" "agent" {
  name                = var.agent_vm
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = "Standard_D2s_v3"

  admin_username = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.agent.id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = local.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "almalinux"
    offer     = "almalinux-x86_64"
    sku       = "9-gen2"
    version   = "latest"
  }
}

# ============================================================
# MASTER SETUP
# ============================================================

resource "null_resource" "master_setup" {
  depends_on = [
    azurerm_linux_virtual_machine.master,
    azurerm_linux_virtual_machine.agent
  ]

  connection {
    type        = "ssh"
    host        = azurerm_public_ip.master.ip_address
    user        = var.admin_username
    private_key = file(var.ssh_private_key_path)
    timeout     = "25m"
  }

  provisioner "remote-exec" {
    inline = [
      # ── System update & deps ──────────────────────────────────
      "sudo dnf update -y",
      "sudo dnf install -y java-21-openjdk java-21-openjdk-devel git wget curl openssh-server",

      # ── Jenkins repo & Pre-import GPG keys ────────────────────
      "sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo",
      "sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key",
      "sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io.key",
      "sudo dnf clean all",
      "sudo dnf install -y jenkins",

      # ── Skip setup wizard ─────────────────────────────────────
      "sudo mkdir -p /etc/systemd/system/jenkins.service.d",
      "printf '[Service]\nEnvironment=\"JAVA_OPTS=-Djenkins.install.runSetupWizard=false\"\n' | sudo tee /etc/systemd/system/jenkins.service.d/override.conf",
      "sudo systemctl daemon-reload",
      "sudo systemctl enable jenkins",
      "sudo systemctl start jenkins",

      # ── Wait for Jenkins to be FULLY ready ───────────────────
      "echo 'Waiting for Jenkins HTTP...'",
      "until curl -sf http://localhost:8080/login >/dev/null; do sleep 5; done",
      "echo 'HTTP up, waiting for Jenkins to finish init...'",
      "until sudo test -f /var/lib/jenkins/config.xml; do sleep 5; done",
      "sleep 30",

      # ── Download plugin manager ───────────────────────────────
      "curl -fsSL https://github.com/jenkinsci/plugin-installation-manager-tool/releases/download/2.13.2/jenkins-plugin-manager-2.13.2.jar -o /tmp/plugin.jar",

      # ── Write plugin list ─────────────────────────────────────
      "tee /tmp/plugins.txt >/dev/null <<'EOF'\ngit\nworkflow-aggregator\nssh-slaves\nterraform\ndocker-workflow\npipeline-stage-view\ncredentials-binding\nws-cleanup\nbuild-timeout\ntimestamper\nansicolor\ngithub\nkubernetes\nEOF",

      # ── STOP Jenkins before installing plugins ────────────────
      "sudo systemctl stop jenkins",
      "sleep 10",

      # ── Install plugins (offline, against stopped Jenkins) ────
      "sudo java -jar /tmp/plugin.jar --war /usr/share/java/jenkins.war --plugin-file /tmp/plugins.txt --plugin-download-directory /var/lib/jenkins/plugins",
      "sudo chown -R jenkins:jenkins /var/lib/jenkins/plugins",

      # ── Groovy init scripts ───────────────────────────────────
      "sudo mkdir -p /var/lib/jenkins/init.groovy.d",
      "sudo mkdir -p /var/lib/jenkins/.ssh",
      "sudo ssh-keygen -t rsa -N '' -f /var/lib/jenkins/.ssh/id_rsa 2>/dev/null || true",

      "sudo tee /var/lib/jenkins/init.groovy.d/security.groovy >/dev/null <<'EOF'\nimport jenkins.model.*\nimport hudson.security.*\ndef i = Jenkins.get()\ndef realm = new HudsonPrivateSecurityRealm(false)\nrealm.createAccount('admin', 'Admin123@')\ni.setSecurityRealm(realm)\ni.setAuthorizationStrategy(new FullControlOnceLoggedInAuthorizationStrategy())\ni.save()\nEOF",

      "sudo tee /var/lib/jenkins/init.groovy.d/agent.groovy >/dev/null <<'EOF'\nimport jenkins.model.*\nimport hudson.plugins.sshslaves.*\nimport hudson.slaves.*\nimport com.cloudbees.plugins.credentials.*\nimport com.cloudbees.plugins.credentials.domains.*\nimport com.cloudbees.jenkins.plugins.sshcredentials.impl.*\n\ndef domain = Domain.global()\ndef store = SystemCredentialsProvider.getInstance().getStore()\n\ndef privateKeySource = new BasicSSHUserPrivateKey.FileOnMasterPrivateKeySource('/var/lib/jenkins/.ssh/id_rsa')\ndef creds = new BasicSSHUserPrivateKey(CredentialsScope.GLOBAL, 'agent-ssh', '${var.admin_username}', privateKeySource, '', 'Agent SSH Key')\n\nstore.addCredentials(domain, creds)\n\ndef launcher = new SSHLauncher('${azurerm_network_interface.agent.private_ip_address}', 22, 'agent-ssh')\ndef node = new DumbSlave('agent-1', '/home/${var.admin_username}/Jenkins', launcher)\nnode.numExecutors = 2\nJenkins.get().addNode(node)\nEOF",

      "sudo chown -R jenkins:jenkins /var/lib/jenkins",

      # ── Start Jenkins and wait for it to be healthy ───────────
      "sudo systemctl start jenkins",
      "echo 'Waiting for Jenkins to come back up...'",
      "until curl -sf http://localhost:8080/login >/dev/null; do sleep 5; done",
      "echo 'Jenkins is ready!'"
    ]
  }
}

# ============================================================
# AGENT SETUP
# ============================================================
# ============================================================
# AGENT SETUP
# ============================================================

resource "null_resource" "agent_setup" {
  depends_on = [
    null_resource.master_setup
  ]

  connection {
    type        = "ssh"
    host        = azurerm_public_ip.master.ip_address
    user        = var.admin_username
    private_key = file(var.ssh_private_key_path)
  }

  # 1. Temporarily upload your local private key to the master VM
  provisioner "file" {
    source      = var.ssh_private_key_path
    destination = "/tmp/terraform_key.pem"
  }

  provisioner "remote-exec" {
    inline = [
      # 2. Secure the key permissions (SSH requires this)
      "chmod 600 /tmp/terraform_key.pem",

      # 3. Copy the Jenkins user's newly generated public key
      "sudo cat /var/lib/jenkins/.ssh/id_rsa.pub > /tmp/jenkins.pub",

      # 4. Use the temporary key to SCP the jenkins public key to the agent
      "scp -i /tmp/terraform_key.pem -o StrictHostKeyChecking=no /tmp/jenkins.pub ${var.admin_username}@${azurerm_network_interface.agent.private_ip_address}:/tmp/",

      # 5. Use the temporary key to SSH into the agent and configure it
      "ssh -i /tmp/terraform_key.pem -o StrictHostKeyChecking=no ${var.admin_username}@${azurerm_network_interface.agent.private_ip_address} 'mkdir -p ~/.ssh && cat /tmp/jenkins.pub >> ~/.ssh/authorized_keys && sudo dnf install java-21-openjdk git openssh-server -y && sudo systemctl enable sshd && sudo systemctl start sshd'",

      # 6. Clean up: Delete the private key from the Master VM for security
      "rm -f /tmp/terraform_key.pem /tmp/jenkins.pub"
    ]
  }
}