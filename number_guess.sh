#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
echo "Enter your username:"
read USERNAME
USERNAME_DATA=$($PSQL "SELECT user_id, games_played, best_game FROM userstats WHERE username = '$USERNAME'")
if [[ -z $USERNAME_DATA ]]
then 
  INSERT_USER_ID=$($PSQL "INSERT INTO userstats(username,games_played,best_game) VALUES ('$USERNAME',0,9999)")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  GAMES_PLAYED=0
  BEST_GAME=9999
else
  IFS='|' read -r USER_ID GAMES_PLAYED BEST_GAME <<< "$USERNAME_DATA"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( (RANDOM % 1000) + 1 ))
echo $SECRET_NUMBER
NUMBER_OF_GUESSES=0
echo "Guess the secret number between 1 and 1000:"
while true; do
  read USERGUESS
  NUMBER_OF_GUESSES=$((NUMBER_OF_GUESSES + 1 ))
  if [[ ! $USERGUESS =~ ^[0-9]+$ ]]
  then 
    echo "That is not an integer, guess again:"
    continue
  fi

  GUESS=$USERGUESS

  if [[ $GUESS -eq $SECRET_NUMBER ]]
  then
    break
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

NEW_GAMES_PLAYED=$((GAMES_PLAYED + 1 ))
if [[ $NUMBER_OF_GUESSES -lt $BEST_GAME ]]
then
  NEW_BEST_GAME=$NUMBER_OF_GUESSES
else
  NEW_BEST_GAME=$BEST_GAME
fi

UPDATE_RESULT=$($PSQL "UPDATE userstats SET games_played = $NEW_GAMES_PLAYED, best_game = $NEW_BEST_GAME WHERE username = '$USERNAME'")