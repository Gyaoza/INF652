#!/bin/bash


# A Number Guessing Game
# Players guess the number
# The program tracks each player's history.


PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo "Enter your username:"
read USERNAME
PLAYER_ID=$($PSQL "select user_id from users where USERNAME='$USERNAME'")

if [[ -z $PLAYER_ID ]]
  then
    INSERT_USER=$($PSQL "insert into users(username) values('$USERNAME')")
   
    PLAYER_ID=$($PSQL "select user_id from users where username='$USERNAME'") 
   
    echo "Welcome, $USERNAME! It looks like this is your first time here."
  else
    GAMES_PLAYED=$($PSQL "select count (*) from games where user_id=$PLAYER_ID")
   
    BEST_GAME=$($PSQL "select min(number_of_guesses) from games where user_id=$PLAYER_ID")
   
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo "Guess the secret number between 1 and 1000:"
read ANSWER

GUESS_AMOUNT=1

while true
  do
    if [[ ! $ANSWER =~ ^[0-9]+$ ]]
      then
         echo "That is not an integer, guess again:"
         
    elif (( 10#$ANSWER > SECRET_NUMBER ))
      then
         echo "It's lower than that, guess again:"

    elif (( 10#$ANSWER < SECRET_NUMBER ))
      then
        echo "It's higher than that, guess again:"

    else
        break
    fi
    read ANSWER
    (( GUESS_AMOUNT++ ))
  done

echo "You guessed it in $GUESS_AMOUNT tries. The secret number was $SECRET_NUMBER. Nice job!"

GAME_ON=$($PSQL "insert into games(user_id, number_of_guesses) values($PLAYER_ID, $GUESS_AMOUNT)")



