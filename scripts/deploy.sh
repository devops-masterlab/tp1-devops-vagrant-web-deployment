#!/bin/bash

SERVICE_NAME=tomcat

start_tomcat() {
    echo "Démarrage de Tomcat..."
    sudo systemctl start $SERVICE_NAME
    sleep 2
    sudo systemctl status $SERVICE_NAME --no-pager
}

stop_tomcat() {
    echo "Arrêt de Tomcat..."
    sudo systemctl stop $SERVICE_NAME
    sleep 2
    sudo systemctl status $SERVICE_NAME --no-pager
}

restart_tomcat() {
    echo "Redémarrage de Tomcat..."
    sudo systemctl restart $SERVICE_NAME
    sleep 2
    sudo systemctl status $SERVICE_NAME --no-pager
}

tomcat_status() {
    sudo systemctl status $SERVICE_NAME --no-pager
}

while true
do
    echo "========================== INSTITUT SUPERIEUR DE L'INFORMATIQUE =========================="
    echo "========================== Ahmadou Macka Diallo =========================="
    echo "1) Démarrer Tomcat"
    echo "2) Arrêter Tomcat"
    echo "3) Redémarrer Tomcat"
    echo "4) Statut Tomcat"
    echo "5) Quitter"
    echo "========================================================================================="
    read -p "Votre choix : " choix
    clear

    case $choix in
        1) start_tomcat ;;
        2) stop_tomcat ;;
        3) restart_tomcat ;;
        4) tomcat_status ;;
        5) exit 0 ;;
        *) echo "Choix invalide." ;;
    esac

    echo ""
    read -p "Appuyez sur Entrée pour continuer..." -n 1
    clear
done