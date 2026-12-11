#!/bin/bash
# Initialiser le dépôt Git
git init

# Lier au dépôt distant GitHub
git remote add origin https://github.com/abbas001900/salon-script-freecodecamp.git

# Ajouter tous les fichiers de l'architecture
git add .

# Faire le commit initial
git commit -m "feat: complete salon appointment scheduler with bash and postgresql"

# Envoyer sur la branche main de GitHub
git branch -M main
git push -u origin main