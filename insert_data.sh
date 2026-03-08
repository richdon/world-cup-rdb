#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

$PSQL "TRUNCATE TABLE games, teams;"

# read data into arrays

YEAR=()
ROUND=()
WINNER=()
OPPONENT=()
WINNER_GOALS=()
OPPONENT_GOALS=()
ROWS=0
{ read header;
  while IFS="," read -r year round winner opponent winner_goals opponent_goals
  do
    YEAR+=($year)
    ROUND+=("$round")
    WINNER+=("$winner")
    OPPONENT+=("$opponent")
    WINNER_GOALS+=($winner_goals)
    OPPONENT_GOALS+=($opponent_goals)
    ((ROWS++))
  done
} < games.csv
echo $ROWS
echo ${#YEAR[@]}
echo ${#WINNER[@]}
echo ${#OPPONENT[@]}

# get all unique team names into an array

IS_IN () {
  local VALUE=$1
  shift # remove the first arg so the rest are the array values
  for ITEM in "$@"
  do
    if [[ $ITEM == $VALUE ]]
    then 
      return 0
    fi
  done 
  return 1
}

NAME=()

# check the winning teams
for winner in "${WINNER[@]}"
do
  if ! IS_IN "$winner" "${NAME[@]}"
  then
    NAME+=("$winner")
  fi
done

# check the losing teams
for opponent in "${OPPONENT[@]}"
do
  if ! IS_IN "$opponent" "${NAME[@]}"
  then
    NAME+=("$opponent")
  fi
done

echo ${NAME[@]}
echo ${#NAME[@]}

# insert them into the teams table
for name in "${NAME[@]}"
do
  $PSQL "INSERT INTO teams(name) VALUES ('$name');"
done

# iterate the teams array and query each team to get its ID to build associative array NAME -> TEAM_ID
declare -A TEAM_ID
for name in "${NAME[@]}"
do
  ID=$($PSQL "SELECT team_id FROM teams WHERE name='$name';")
  echo "ID for $name is $ID"
  TEAM_ID["$name"]=$ID
done
echo $TEAM_ID[@]

# iterate the arrays build INSERT queries using the associative array to get opponent_id and winner_id
for (( i=0 ; i<$ROWS; i++ ))
do
  year="${YEAR[$i]}"
  round="${ROUND[$i]}"
  winner="${WINNER[$i]}"
  opponent="${OPPONENT[$i]}"
  winner_goals="${WINNER_GOALS[$i]}"
  opponent_goals="${OPPONENT_GOALS[$i]}"
  winner_id=${TEAM_ID[$winner]}
  opponent_id=${TEAM_ID[$opponent]}

  # insert data
  $PSQL "INSERT INTO games(year, round, winner_goals, opponent_goals, winner_id, opponent_id) VALUES('$year', '$round', '$winner_goals', '$opponent_goals', '$winner_id', '$opponent_id');"
done
