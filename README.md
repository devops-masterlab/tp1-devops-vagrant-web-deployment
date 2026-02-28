# TP1 – DevOps : Virtualisation, Linux et Déploiement Web
## Description

Ce projet est un travail pratique DevOps portant sur la virtualisation, l’administration Linux et le déploiement d’applications web Java.
L’objectif est de mettre en pratique les concepts DevOps à travers la création et la configuration d’une machine virtuelle, l’installation d’environnements logiciels et le déploiement d’une application web.

## Technologies utilisées

Vagrant

Ubuntu Linux ubuntu/focal64 BOX utilisé

Java (JDK 8, 11, 17) default 17

Apache Tomcat 9

Shell scripting

## Objectifs du projet

Création d’une machine virtuelle avec Vagrant

Configuration d’un serveur Linux

Installation de plusieurs versions du JDK

Installation et configuration de Tomcat 9

Déploiement d’une application web Java

Création d’un script deploy.sh pour gérer le serveur Tomcat via un menu interactif



## Structure du projet

![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/image_structure.png)

## Création automatique de VM

Accès SSH à la machine virtuelle

Installation automatisée des dépendances

Gestion du serveur Tomcat via script

## Exécution du projet
vagrant up

![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/vbox.png)

vagrant ssh

chmod +x deploy.sh ##Ajoute le droit d'executer le fichier
cd /vagrant
./deploy.sh
  Exemple 
  
  1)Démarrer Tomcat 

   ![alt text](<https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/immage-start .png>)

  Resultat 

![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/image-start-response.png)
 
 1)Arrêter Tomcat 

 ![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/image-stop.png)

 Resultat 

  ![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/image-stop-resp.png)


cd /vagrant/app_test/app_test

mvn clean package & ls target

mvn clean package && java -jar target/*.jar

url : http.//192.168.56.10:8081
  

Resultat

![alt text](https://github.com/devops-masterlab/tp1-devops-vagrant-web-deployment/tree/main/images/PAGEweb.png)

## Auteur

Projet réalisé dans le cadre d’un TP DevOps – Virtualisation et Déploiement Web.

## Remarque

Ce projet vise à renforcer les compétences en DevOps, automatisation et administration système.