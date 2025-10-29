# Tutorial Install Cloud9 IDE - Step by Step


tutorial lengkap [youtube](https://www.youtube.com/@escr1337)

Tutorial lengkap untuk menginstall Cloud9 IDE di VPS/VM Linux menggunakan Docker.

## Prerequisites

- VPS atau VM dengan OS Linux (Ubuntu/Debian/CentOS)
- Akses SSH ke server
- Koneksi internet yang stabil

## Step 1: Siapkan VPS atau VM Linux

Pastikan Anda sudah memiliki:
- VPS atau VM dengan OS Linux (direkomendasikan Ubuntu 20.04 atau lebih baru)
- Akses root atau sudo privileges
- Port yang diperlukan terbuka (biasanya port 5000 - 5999)

## Step 2: Install Docker

### Untuk Ubuntu/Debian:

```bash
# Update package index
sudo apt update

# Install packages untuk menggunakan repository over HTTPS
sudo apt install ca-certificates curl gnupg lsb-release -y

# buat folder keyrings
sudo mkdir -p /etc/apt/keyrings

# Tambahkan Docker's official GPG key
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Setup repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker Engine
sudo apt update

sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
# Start dan enable Docker service
sudo systemctl start docker
sudo systemctl enable docker

# Tambahkan user ke docker group (opsional)
sudo usermod -aG docker $USER
newgrp docker
```

### Untuk CentOS/RHEL:

```bash
# Install yum-utils
sudo yum install -y yum-utils

# Setup repository
sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# Install Docker Engine
sudo yum install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Start dan enable Docker service
sudo systemctl start docker
sudo systemctl enable docker

# Tambahkan user ke docker group (opsional)
sudo usermod -aG docker $USER
```

### Verifikasi Instalasi Docker:

```bash
# Cek versi Docker
docker --version

# Test run Docker
sudo docker run hello-world
```

## Step 3: Download dan Jalankan Script C9.sh

### Cara 1: Copy Script Manual

1. **Buat file c9.sh:**
   ```bash
   nano c9.sh
   ```

2. **Paste script c9.sh dari repository:**
   - Copy script dari [sini](https://github.com/sonofescobar1337/tutorial-c9-docker/blob/main/c9.sh)
   - Paste ke dalam nano editor
   - Tekan `Ctrl + X`, kemudian `Y`, kemudian `Enter` untuk save

3. **Berikan permission executable:**
   ```bash
   chmod +x c9.sh
   ```

4. **Jalankan script:**
   ```bash
   ./c9.sh
   ```

### Cara 2: Download Langsung 

```bash
# Download script langsung dari repository
curl -O https://raw.githubusercontent.com/sonofescobar1337/tutorial-c9-docker//main/c9.sh

# Atau menggunakan wget
wget https://raw.githubusercontent.com/sonofescobar1337/tutorial-c9-docker//main/c9.sh

# Berikan permission
chmod +x c9.sh

# Jalankan script
./c9.sh
```

## Step 4: Tunggu Proses Instalasi

- Script akan otomatis menjalankan container Docker untuk Cloud9
- Tunggu beberapa saat hingga proses selesai
- Script akan menampilkan informasi port yang digunakan

## Step 5: Akses Cloud9 IDE

1. **Buka browser dan akses:**
   ```
   http://[IP_VPS_ANDA]:[PORT]
   ```
   
   Contoh: `http://192.168.1.100:5000`

2. **Setup workspace pertama kali jika diminta**

## Step 6: Konfigurasi Repository Ubuntu (Opsional)

Jika Anda menggunakan Ubuntu dan ingin mengupdate repository sources, jalankan command berikut di terminal Cloud9:

```bash
set -euo pipefail

# Backup sources.list yang ada
sudo cp /etc/apt/sources.list /etc/apt/sources.list.bak.$(date +%s)

# Update sources.list dengan repository Ubuntu official
sudo bash -c 'cat > /etc/apt/sources.list << "EOF"
deb http://archive.ubuntu.com/ubuntu/ jammy main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu/ jammy-updates main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu/ jammy-backports main restricted universe multiverse
deb http://security.ubuntu.com/ubuntu/ jammy-security main restricted universe multiverse
EOF'

# Update package list
sudo apt update
```

**Note:** Ganti `jammy` dengan codename Ubuntu version Anda jika berbeda:
- Ubuntu 20.04: `focal`
- Ubuntu 22.04: `jammy`
- Ubuntu 24.04: `noble`

## Troubleshooting

### Jika Docker tidak bisa start:
```bash
# Cek status Docker
sudo systemctl status docker

# Restart Docker service
sudo systemctl restart docker
```

### Jika port sudah digunakan:
```bash
# Cek port yang sedang digunakan
sudo netstat -tulpn | grep :8080

# Kill process yang menggunakan port
sudo kill -9 [PID]
```

### Jika tidak bisa akses dari browser:
1. Pastikan firewall tidak memblokir port
2. Untuk Ubuntu: `sudo ufw allow [PORT]`
3. Untuk CentOS: `sudo firewall-cmd --permanent --add-port=[PORT]/tcp && sudo firewall-cmd --reload`

## Tips Keamanan

1. **Ganti default password** jika Cloud9 menggunakan authentication
2. **Setup HTTPS** untuk koneksi yang aman
3. **Batasi akses IP** jika memungkinkan
4. **Update sistem secara berkala:**
   ```bash
   sudo apt update && sudo apt upgrade -y  # Ubuntu/Debian
   sudo yum update -y                       # CentOS/RHEL
   ```

## Perintah Berguna

### Mengelola Container Cloud9:
```bash
# Lihat container yang berjalan
docker ps

# Stop container
docker stop [CONTAINER_ID]

# Start container
docker start [CONTAINER_ID]

# Lihat logs container
docker logs [CONTAINER_ID]
```

### Backup/Restore Workspace:
```bash
# Backup workspace
docker cp [CONTAINER_ID]:/workspace ./backup-workspace

# Restore workspace
docker cp ./backup-workspace [CONTAINER_ID]:/workspace
```

---

## Selesai! 🎉

Cloud9 IDE Anda sekarang sudah siap digunakan. Anda dapat mulai coding langsung dari browser dengan semua fitur IDE yang lengkap.




**Happy Coding!** ✨
