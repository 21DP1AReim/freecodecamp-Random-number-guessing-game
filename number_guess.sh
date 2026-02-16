#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

RANDOM_NUMBER=$((1 + $RANDOM % 1000))
ok=0

while [[ $ok = 0 ]]
do
 echo "Enter your username:"
  read USERNAME
  if [ ${#USERNAME} -gt 22 ]
  then
    echo Too long - 22 characters max
  else
    ok=1
  fi
done


USER_SELECT=$($PSQL "SELECT username, count(*), min(guesses) from users join games using(user_id) where username='$USERNAME' group by username")


if [[ -z "$USER_SELECT" ]]
then
  INSERT_USER=$($PSQL "INSERT INTO users(username) values('$USERNAME')")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  USER_ID=$($PSQL "select user_id from users where username='$USERNAME'")
  GAMES_PLAYED=$($PSQL "select count(game_id) from games where user_id = $USER_ID ")
  BEST_GAME=$($PSQL "select min(guesses) from games where user_id = $USER_ID ")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi
echo "Guess the secret number between 1 and 1000:"
NUMBER_GUESS=1001
echo $RANDOM_NUMBER
GUESS_COUNT=0
while [[ $NUMBER_GUESS != $RANDOM_NUMBER ]]
do 
  read NUMBER_GUESS
  GUESS_COUNT=$(($GUESS_COUNT+1))
  
  if ! [[ $NUMBER_GUESS =~ ^[0-9]+$ ]] 
  then 
    echo "That is not an integer, guess again:"
  elif [[ $NUMBER_GUESS < $RANDOM_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  elif [[ $NUMBER_GUESS > $RANDOM_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $RANDOM_NUMBER. Nice job!"
  fi
done


NEW_ID=$($PSQL "select user_id from users where username ilike '$USERNAME' ")
INSERT_GAME=$($PSQL "insert into games(user_id, guesses) values( $NEW_ID, $GUESS_COUNT)")
