# 00_setup.sh

#!/bin/bash

# ============================================================
# 00. ENVIRONMENT SETUP AND SOFTWARE INSTALLATION
# ============================================================

# Project: 1000 Genomes Phase 3 Genotype QC
# Environment: Ubuntu 24.04 LTS on WSL2
# Prepare the Linux environment
# Install required utilities
# Install PLINK2, BCFtools and tabix
# Create project directories



# 1: Update ubuntu


echo "Updating Ubuntu..."

sudo apt update
sudo apt upgrade -y



# 2: Install essential linux utilities


echo "Installing basic Linux utilities..."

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



# 3: Choose project directories of your choice


echo "Creating project directories..."

mkdir -p ~/bioinformatics/{projects,datasets,software,scripts}

mkdir -p ~/variant_analysis/{raw_data,processed_data,results,logs,scripts}

mkdir -p ~/variant_analysis/results/genome_wide



# 4: Check system architecture

echo "Checking system architecture..."

ARCH=$(uname -m)

echo "System architecture: $ARCH"

if [[ "$ARCH" != "x86_64" ]]; then
    echo "Error: This PLINK2 installation requires x86_64 architecture."
    exit 1
fi



# 5: Installing PLINK2


echo "Installing PLINK2..."

mkdir -p ~/bin

if [[ ! -x ~/bin/plink2 ]]; then

    cd ~/bin || exit 1

    wget -c \
    https://github.com/chrchang/plink-ng/releases/download/v2.0.0-b.1.6/plink2_linux_x86_64.zip

    unzip -o plink2_linux_x86_64.zip

    chmod +x ~/bin/plink2

else
    echo "PLINK2 is already installed. Skipping download."
fi


# Add ~/bin to PATH if it is not already configured

if ! grep -q 'export PATH="$HOME/bin:$PATH"' ~/.bashrc; then
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
fi

export PATH="$HOME/bin:$PATH"



# STEP 6: Istalling BCFTOOLS and TABIX


echo "Installing BCFtools and tabix..."

sudo apt install -y bcftools tabix



# 7: Verify


echo "Verifying installed software..."

echo "PLINK2:"
plink2 --version

echo "BCFtools:"
bcftools --version

echo "Tabix:"
tabix --version

echo "Git:"
git --version

echo "Wget:"
wget --version | head -1

echo "Curl:"
curl --version | head -1



# 8: Verify project structure


echo "Project directory structure:"

tree -L 3 ~/variant_analysis




echo "============================================================"
echo "Environment setup completed successfully!"
echo "============================================================"

```

