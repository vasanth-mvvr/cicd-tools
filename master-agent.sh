#!/bin/bash

source ./common.sh
check_root

yum install fontconfig java-21-openjdk -y  &>>$LOG_FILE

#resize disk 
growpart /dev/nvme0n1 4 &>>$LOG_FILE

lvextend -L +10G /dev/RootVG/rootVol &>>$LOG_FILE
lvextend -L +10G /dev/mapper/RootVG-varVol &>>$LOG_FILE
lvextend -l +100%FREE /dev/mapper/RootVG-varTmpVol &>>$LOG_FILE

xfs_growfs / &>>$LOG_FILE
xfs_growfs /var/tmp &>>$LOG_FILE
xfs_growfs /var &>>$LOG_FILE

# terraform install
yum install -y yum-utils &>>$LOG_FILE
yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo &>>$LOG_FILE
yum -y install terraform &>>$LOG_FILE
dnf module disable nodejs -y &>>$LOG_FILE
dnf module enable nodejs:20 -y &>>$LOG_FILE
dnf install nodejs -y &>>$LOG_FILE
yum install zip -y &>>$LOG_FILE

#docker
dnf -y install dnf-plugins-core &>>$LOG_FILE
dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo &>>$LOG_FILE
dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y &>>$LOG_FILE
systemctl start docker &>>$LOG_FILE
systemctl enable docker &>>$LOG_FILE
usermod -aG docker ec2-user &>>$LOG_FILE

#helm
curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/refs/heads/main/scripts/get-helm-3 &>>$LOG_FILE
chmod +700 get_helm.sh &>>$LOG_FILE
./get_helm.sh &>>$LOG_FILE

# maven
dnf install maven -y &>>$LOG_FILE

#python for python project
dnf install python3.11 gcc python3-devel -y &>>$LOG_FILE