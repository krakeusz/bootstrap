#!/bin/bash

set -euxo pipefail

sudo apt update
sudo apt upgrade -y

sudo apt install -y \
    gh
gh auth login -p ssh -h github.com -w

cd $HOME
git clone git@github.com:krakeusz/linux-confs.git

cd linux-confs
./bootstrap.sh
