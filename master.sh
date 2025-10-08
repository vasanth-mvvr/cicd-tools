#!/bin/bash
source ./common.sh
check_root

curl /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo &>>$LOG_FILE
rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key &>>$LOG_FILE
yum install fontconfig java-21-openjdk jenkins -y &>>$LOG_FILE


#resize disk
growpart /dev/nvme0n1 4  &>>$LOG_FILE

lvextend -L +10G /dev/RootVG/rootVol &>>$LOG_FILE
lvextend -L +10G /dev/mapper/RootVG-varVol &>>$LOG_FILE
lvextend -l +100%FREE /dev/mapper/RootVG-varTmpVol &>>$LOG_FILE

xfs_growfs / &>>$LOG_FILE
xfs_growfs /var/tmp &>>$LOG_FILE
xfs_growfs /var &>>$LOG_FILE


systemctl daemon-reload &>>$LOG_FILE
systemctl enable jenkins &>>$LOG_FILE
systemctl start jenkins &>>$LOG_FILE