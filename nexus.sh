#!/bin/bash

source ./common.sh
check_root

yum install java-17-openjdk -y &>>$LOG_FILE

curl -L -o nexus.tar.gz https://sonatype-download.global.ssl.fastly.net/repository/downloads-prod-group/3/nexus-3.84.0-03-linux-x86_64.tar.gz &>>$LOG_FILE

mkdir /app &>>$LOG_FILE
cd /app &>>$LOG_FILE
rm -rf /app/* &>>$LOG_FILE
tar -xvf nexus.tar.gz &>>$LOG_FILE
mv nexus-3* nexus &>>$LOG_FILE
if id nexus &>>$LOG_FILE;
then 
    echo "user already exists $Y Skipping"
else
    adduser nexus  &>>$LOG_FILE
fi

chown -R nexus:nexus /app/nexus  &>>$LOG_FILE
chown -R nexus:nexus /app/sonatype-work  &>>$LOG_FILE

mv /home/ec2-user/cicd-tools/configuration/nexus.rc /app/nexus/bin/nexus.rc  &>>$LOG_FILE

mv /home/ec2-user/cicd-tools/configuration/nexus.service /etc/systemd/system/nexus.service  &>>$LOG_FILE

systemctl start nexus  &>>$LOG_FILE

systemctl enable nexus  &>>$LOG_FILE