#!/bin/bash
cat <<- 'EOF'

 ______   _______  _______ _________ _______  _          _______  _______          _________ _______  _______ 
(  __  \ (  ____ \(  ____ )\__   __/(  ____ \| \    /\  (       )(  ___  )|\     /|\__   __/(       )(  ____ \
| (  \  )| (    \/| (    )|   ) (   | (    \/|  \  / /  | () () || (   ) |( \   / )   ) (   | () () || (    \/
| |   ) || (__    | (____)|   | |   | |      |  (_/ /   | || || || (___) | \ (_) /    | |   | || || || (__    
| |   | ||  __)   |     __)   | |   | |      |   _ (    | |(_)| ||  ___  |  ) _ (     | |   | |(_)| ||  __)   
| |   ) || (      | (\ (      | |   | |      |  ( \ \   | |   | || (   ) | / ( ) \    | |   | |   | || (      
| (__/  )| (____/\| ) \ \_____) (___| (____/\|  /  \ \  | )   ( || )   ( |( /   \ )___) (___| )   ( || (____/\
(______/ (_______/|/   \__/\_______/(_______/|_/    \/  |/     \||/     \||/     \|\_______/|/     \|(_______/
                                                                                                              
EOF




echo "--- Installation de Terraform sur la machine locale ---"

sudo apt-get update && sudo apt-get install -y gnupg software-properties-common curl

wget -O- https://apt.releases.hashicorp.com/gpg | \
sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list

# Installation finale
sudo apt-get update && sudo apt-get install -y terraform

echo "--- Vérification de l'installation ---"
terraform -version