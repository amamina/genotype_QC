
# check system architecture and install PLINK2
uname -m # if turned out x86_64 then proceed instlaiing Plink2
# create software directory
mkdir -p ~/bin
cd ~/bin
# download plink 2.0
wget https://github.com/chrchang/plink-ng/releases/download/v2.0.0-b.1.6/plink2_linux_x86_64.zip
# extract the downloaded file
unzip plink2_linux_x86_64.zip
# chcek list
ls
# make plink executable
chmod +x plink2
# add plink to your path
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
#activate and verify instllation
source ~/.bashrc
plink2 --version
ls ~/bin



# get chr {} data
mkdir -p 1000_Genomes_Chr22_QC/{data,metadata,results,logs,scripts}
which plink2
plink2 --version

# install bcf tools
sudo apt install -y bcftools tabix
#check installation
bcftools --version
tabix --version
# chcek available storage
df -h ~
# Download data of your chr {}
wget -c https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/release/20130502/ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz
#donload index
wget -c https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/release/20130502/ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz.tbi
# verify 
ls -lh

## test integrity
gzip -t ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz

# chcek vcf index
ls -lh *.tbi
# count samples
bcftools query -l ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz | wc -l
# count variants
bcftools index -n ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz

# inspect structure
bcftools view -h ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz | head -30

# inspect variants 
bcftools view -H ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz | head -5

# generate ststistical summary
bcftools stats ALL.chr1.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz > ../inspection/chr1_stats.txt

less ../inspection/chr1_stats.txt
