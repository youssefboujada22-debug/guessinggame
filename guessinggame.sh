#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel.

# Compte les fichiers non cachés (sans les sous-répertoires)
count_files() {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

total=$(( $(count_files) ))

echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    read -r -p "Votre réponse : " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif (( 10#$guess < total ))
    then
        echo "Trop bas ! Essayez encore."
    elif (( 10#$guess > total ))
    then
        echo "Trop haut ! Essayez encore."
    else
        break
    fi
done

echo "Félicitations ! Il y a bien $total fichier(s)."
