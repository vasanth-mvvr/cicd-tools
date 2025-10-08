# **Jenkins**

# Install Plugins:
* pipeline stage view
* AnsiColor
* Pipeline utility steps
* nexus artifact uploader
* Rebuilder
* SonarQube 
* Sonar Scanner
* AWS Steps
* AWS Credentials

Restart Jenkins once plugins are installed

# Manage Credentials:
* Create ssh credentials for jenkins to connect to agent. In my case i am using ssh_auth
* Add aws credentials in jenkins to connect with aws for deployments.

# Configure Agent
* In my case I have created the name as AGENT-1.

# Configure Jenkins Shared Library
* Go to manage jenkins --- > System
* Find Global trusted pipeline section
* Name as jenkins-shared-library-roboshop , default version is main and load the script implicitly. 
* I have created a repository named jenkins-shared-library-roboshop in github.

