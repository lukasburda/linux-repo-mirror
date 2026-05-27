# Local Linux Repository in Docker / Podman

Simple solution for hosting a local RHEL/Rocky/AlmaLinux repository from an ISO/DVD image using a containerized web server.

---

## Initial Configuration

1. **Prerequisites**: Download and install `podman` and `podman-compose` on your host machine:
   ```bash
   # For RHEL 9 / Rocky Linux 9 / AlmaLinux 9
   sudo dnf install -y podman podman-compose
   ```
2. **Mount Media**: Insert the physical DVD or mount the installation ISO file into the CD-ROM drive.
3. **Start the Container**: Execute the startup script in your terminal:
   ```bash
   ./start.sh
   ```

---

## Client Configuration

Choose one of the following options to configure the repository on your client servers. Remember to replace `IP_ADDRESS` with the actual IP of your container host.

### Option 1: Manual File Creation

Create a new configuration file manually:

  ```bash
  sudo vi /etc/yum.repos.d/local-cdrom.repo
  ```

Paste the following content:

  ```ini
  [BaseOS]
  name=CDROM - BaseOS
  baseurl=http://IP_ADDRESS:8080/BaseOS
  enabled=1
  gpgcheck=0

  [AppStream]
  name=CDROM - AppStream
  baseurl=http://IP_ADDRESS:8080/AppStream
  enabled=1
  gpgcheck=0
  ```

Change IP_ADDRESS to your Host IP.

### Option 2: Automated via DNF Config-Manager
Run the commands directly on the client based on your distribution version.

* **For modern OS with DNF5 (e.g., Fedora 41+):**

  ```bash
  sudo dnf config-manager addrepo --from-repofile=http://IP_ADDRESS:8080/BaseOS
  sudo dnf config-manager addrepo --from-repofile=http://IP_ADDRESS:8080/AppStream
  ```

* **For older OS with DNF4 (e.g., RHEL 8/9, Rocky 9):**
  *(Requires `dnf-plugins-core` package)*

  ```bash
  sudo dnf config-manager --add-repo http://IP_ADDRESS:8080/BaseOS
  sudo dnf config-manager --add-repo http://IP_ADDRESS:8080/AppStream
  ```

---

## Verification

Verify that the client can see the new repository by clearing the cache and listing active repos:

```bash
sudo dnf clean all
sudo dnf repolist
```

