#!/bin/bash
yum update -y
yum install -y docker git
systemctl start docker
systemctl enable docker

curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
  -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

mkfs -t ext4 /dev/xvdf
mkdir /jenkins-data
mount /dev/xvdf /jenkins-data
echo "/dev/xvdf /jenkins-data ext4 defaults,nofail 0 2" >> /etc/fstab

cd /opt
git clone ${github_repo} jenkins
cd jenkins

docker-compose up -d
