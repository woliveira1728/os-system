#!/usr/bin/env bash

source .env

## Cache git credentials for 15 minutes
git config --global credential.helper cache

clone_repos() {
	## Backend
	if [[ ! -d "./os-system-backend" ]]; then
		echo "Clonando os-system-backend..."
		git clone -b "$RELEASE" git@github.com:woliveira1728/os-system-backend.git
  	else
		echo "os-system-backend já existe. Pulando clone."
  	fi

	## Frontend
  	if [[ ! -d "./os-system-frontend" ]]; then
    	echo "Clonando os-system-frontend..."
    	git clone -b "$RELEASE" git@github.com:woliveira1728/os-system-frontend.git
  	else
    	echo "os-system-frontend já existe. Pulando clone."
  	fi
}

clone_repos
