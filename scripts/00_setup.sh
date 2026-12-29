# 00_setup.sh

```bash


# 00. Environment Setup
# Project: Genome-wide Genotype Quality Control
# Environment: Ubuntu 24.04 LTS on WSL2



# 1. update and upgrade of terminal


# Update available packages 
sudo apt update

# Upgrade installed packages
sudo apt upgrade -y



# 2. install LINUX utilities


sudo apt install -y \
    wget \
    curl \
    git \
    build-essential \
    unzip \
    zip \
    nano \
    tree \
    ca-certificates \
    software-properties-common



# 3. create directories of your choice 

mkdir -p ~/bioinformatics/{projects,datasets,software,scripts}



# 4. verify system


# Linux kernel and system architecture
uname -a

# Ubuntu distribution information
lsb_release -a



# 5. Verify installed utilities


git --version
curl --version
wget --version
tree --version



# 6. display directories


tree -L 2 ~/bioinformatics




echo "Bioinformatics environment setup completed."
```

