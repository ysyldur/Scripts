#!/bin/bash

sudo apt install curl

# repo yubikey
sudo apt-add-repository ppa:yubico/stable

# repo for GO
sudo add-apt-repository ppa:longsleep/golang-backports
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 52B59B1571A79DBC054901C0F6BC817356A3D45E

# repo for Terraform
sudo apt-add-repository "deb [arch=$(dpkg --print-architecture)] https://apt.releases.hashicorp.com $(lsb_release -cs) main"

# repo atom
sudo sh -c 'echo "deb [arch=amd64] https://packagecloud.io/AtomEditor/atom/any/ any main" > /etc/apt/sources.list.d/atom.list'

# repo docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo \
  "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update

sudo apt install apt-transport-https atom clusterssh containerd.io docker-ce docker-ce-cli expect git gnupg golang-go gpg htop keepass2 locate pcscd python3-pip rbenv remmina rclone restic scdaemon software-properties-common terraform tilix tmux tree vim vlc yubikey-manager zsh

# helm sops kubectl terraform-provider-proxmox install mano
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
helm plugin install https://github.com/databus23/helm-diff
curl -LsSf https://github.com/jkroepke/helm-secrets/releases/latest/download/helm-secrets.tar.gz | tar -C "$(helm env HELM_PLUGINS)" -xzf-

(
  set -x; cd "$(mktemp -d)" &&
  OS="$(uname | tr '[:upper:]' '[:lower:]')" &&
  ARCH="$(uname -m | sed -e 's/x86_64/amd64/' -e 's/\(arm\)\(64\)\?.*/\1\2/' -e 's/aarch64$/arm64/')" &&
  curl -fsSLO "https://github.com/kubernetes-sigs/krew/releases/latest/download/krew.tar.gz" &&
  tar zxvf krew.tar.gz &&
  KREW=./krew-"${OS}_${ARCH}" &&
  "$KREW" install krew
)
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH" # add in .zsh.rc
kubectl krew install view-secret
kubectl krew install view-utilisation
kubectl krew install view-utilization
kubectl krew install rbac-view

# python venv
mkdir ~/.virtualenvs
pip3 install virtualenvwrapper
# add in .zsh.rc
# Python3 virtualenvwrapper settings:
export WORKON_HOME=$HOME/.virtualenvs
VIRTUALENVWRAPPER_PYTHON=/usr/bin/python3
. /home/pioupiou/.local/bin/virtualenvwrapper.sh

# rbenv
eval "$(rbenv init -)" # add in .zsh.rc

