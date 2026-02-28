#!/bin/bash
set -e

echo "===== Mise à jour du système ====="
sudo apt update -y

echo "===== Installation Java 8, 11, 17 ====="
sudo apt install -y openjdk-8-jdk openjdk-11-jdk openjdk-17-jdk

echo "===== Création configuration Java globale ====="
sudo tee /etc/profile.d/java.sh > /dev/null <<'EOF'
#!/bin/bash

JAVA8_HOME="/usr/lib/jvm/java-8-openjdk-amd64"
JAVA11_HOME="/usr/lib/jvm/java-11-openjdk-amd64"
JAVA17_HOME="/usr/lib/jvm/java-17-openjdk-amd64"

export JAVA_HOME="$JAVA11_HOME"
export PATH="$JAVA_HOME/bin:$PATH"
EOF

sudo chmod +x /etc/profile.d/java.sh
source /etc/profile.d/java.sh

echo "JAVA_HOME par défaut : $JAVA_HOME"
java -version

echo "===== Création commande set-java ====="
sudo tee /usr/local/bin/set-java > /dev/null <<'EOF'
#!/bin/bash

JAVA8_HOME="/usr/lib/jvm/java-8-openjdk-amd64"
JAVA11_HOME="/usr/lib/jvm/java-11-openjdk-amd64"
JAVA17_HOME="/usr/lib/jvm/java-17-openjdk-amd64"

case "$1" in
  8)  JAVA_HOME="$JAVA8_HOME" ;;
  11) JAVA_HOME="$JAVA11_HOME" ;;
  17) JAVA_HOME="$JAVA17_HOME" ;;
  *)
    echo "Usage: set-java {8|11|17}"
    exit 1
    ;;
esac

sudo tee /etc/profile.d/java.sh > /dev/null <<EOF2
#!/bin/bash
export JAVA_HOME="$JAVA_HOME"
export PATH="\$JAVA_HOME/bin:\$PATH"
EOF2

sudo chmod +x /etc/profile.d/java.sh

echo "Java changé vers version $1"
source /etc/profile.d/java.sh
java -version
EOF

sudo chmod +x /usr/local/bin/set-java

echo "===== Création utilisateur Tomcat ====="
sudo groupadd tomcat || true
sudo useradd -s /bin/false -g tomcat -d /opt/tomcat tomcat || true

echo "===== Téléchargement Tomcat 9 ====="
cd /tmp
wget -q https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.88/bin/apache-tomcat-9.0.88.tar.gz

echo "===== Installation Tomcat ====="
sudo mkdir -p /opt/tomcat
sudo tar xzf apache-tomcat-9.0.88.tar.gz -C /opt/tomcat --strip-components=1

echo "===== Permissions Tomcat ====="
sudo chgrp -R tomcat /opt/tomcat
sudo chmod -R g+r /opt/tomcat/conf
sudo chmod g+x /opt/tomcat/conf
sudo chown -R tomcat /opt/tomcat/{webapps,work,temp,logs}

echo "===== Création du service Tomcat ====="
sudo tee /etc/systemd/system/tomcat.service > /dev/null <<EOF
[Unit]
Description=Apache Tomcat Web Application Container
After=network.target

[Service]
Type=forking

EnvironmentFile=/etc/profile.d/java.sh
Environment=CATALINA_PID=/opt/tomcat/temp/tomcat.pid
Environment=CATALINA_HOME=/opt/tomcat
Environment=CATALINA_BASE=/opt/tomcat
Environment='CATALINA_OPTS=-Xms512M -Xmx1024M -server -XX:+UseParallelGC'
Environment='JAVA_OPTS=-Djava.awt.headless=true -Djava.security.egd=file:/dev/urandom'

ExecStart=/opt/tomcat/bin/startup.sh
ExecStop=/opt/tomcat/bin/shutdown.sh

User=tomcat
Group=tomcat
UMask=0007
Restart=always

[Install]
WantedBy=multi-user.target
EOF

sudo chmod +x /opt/tomcat/bin/shutdown.sh
sudo chmod +x /opt/tomcat/bin/startup.sh

echo "===== Démarrage Tomcat ====="
sudo systemctl daemon-reload
sudo systemctl enable tomcat
sudo systemctl start tomcat

echo "===== Tomcat installé avec succès ====="
java -version
