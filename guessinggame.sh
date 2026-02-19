#!/usr/bin/env bash
# Fichier: guessinggame.sh

function count_files {
    local number=$(ls -1 | wc -l)
    echo $number
}

correct_number=$(count_files)
user_guess=-1

echo "Marhba bik f l3ba dial l-guessing!"
echo "F ndarek chhal mn fichier kayn f had l-dossier l-7ali?"

while [[ $user_guess -ne $correct_number ]]
do
    read -p "Dkhel r9m li t-w93ti: " user_guess

    if [[ $user_guess -lt $correct_number ]]
    then
        echo "Habet bezaf (Too low)! Zid chwiya."
    elif [[ $user_guess -gt $correct_number ]]
    then
        echo "Tale3 bezaf (Too high)! N9es chwiya."
    else
        echo "Mabrouk! Jbtiha las9a. Kaynin $correct_number dial l-fichiers."
    fi
done