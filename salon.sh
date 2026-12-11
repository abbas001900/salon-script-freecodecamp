#!/bin/bash

# Reusable PostgreSQL command for salon database queries.
PSQL="psql -U postgres -d salon -X -t --no-align -q -c"

# Escape apostrophes before inserting text into SQL queries.
ESCAPE_SQL() {
  echo "${1//\'/\'\'}"
}

echo -e "\n~~~~~ MY SALON ~~~~~\n"

# Display the main menu and route the selected service.
MAIN_MENU() {
  if [[ $1 ]]
  then
    echo -e "\n$1"
  else
    echo -e "Welcome to My Salon, how can I help you?\n"
  fi

  echo -e "\n1) manicure\n2) pedicure\n3) soin du visage\n4) coiffure\n5) Exit"

  read SERVICE_ID_SELECTED

  case $SERVICE_ID_SELECTED in
    1) MANICURE_MENU ;;
    2) PEDICURE_MENU ;;
    3) SOIN_DU_VISAGE_MENU ;;
    4) COIFFURE_MENU ;;
    5) EXIT ;;
    *) MAIN_MENU "I could not find that service. What would you like today?"
  esac
}

# Get the customer's phone number and find or create their customer record.
SERVICE_SELECTION() {
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  if [[ -z $CUSTOMER_PHONE ]]
  then 
    MAIN_MENU "Veuillez entrer un numero valide. Que puis je faire pour vous?"
    return
  fi

  CUSTOMER_PHONE_ESCAPED=$(ESCAPE_SQL "$CUSTOMER_PHONE")
  CUSTOMER_INFO=$($PSQL "SELECT name || '|' || customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE_ESCAPED'")

  if [[ -z $CUSTOMER_INFO ]]
  then
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME

    if [[ -z $CUSTOMER_NAME ]]
    then
      MAIN_MENU "Veuillez entrer un nom valide. Que puis je faire pour vous?"
      return
    fi

    CUSTOMER_NAME_ESCAPED=$(ESCAPE_SQL "$CUSTOMER_NAME")
    CUSTOMER_ID=$($PSQL "INSERT INTO customers (name, phone) VALUES ('$CUSTOMER_NAME_ESCAPED', '$CUSTOMER_PHONE_ESCAPED') RETURNING customer_id")
  else
    IFS='|' read -r CUSTOMER_NAME CUSTOMER_ID <<< "$CUSTOMER_INFO"
  fi

  echo -e "\nWhat time would you like your $1, $CUSTOMER_NAME?"
  read SERVICE_TIME

  if [[ -z $SERVICE_TIME ]]
  then
    MAIN_MENU "Veuillez entrer une heure valide. Que puis je faire pour vous?"
  fi
}

# Create an appointment for a manicure.
MANICURE_MENU() {
  SERVICE_SELECTION "manicure"
  [[ -z $CUSTOMER_ID || -z $SERVICE_TIME ]] && return

  SERVICE_ID=$($PSQL "SELECT service_id FROM services WHERE name='manicure'")
  SERVICE_TIME=$(ESCAPE_SQL "$SERVICE_TIME")
  $PSQL "INSERT INTO appointments (service_id, customer_id, time) VALUES ($SERVICE_ID, $CUSTOMER_ID, '$SERVICE_TIME')"

  echo -e "I have put you down for a manicure at $SERVICE_TIME, $CUSTOMER_NAME."
  exit 0
}

# Create an appointment for a pedicure.
PEDICURE_MENU() {
  SERVICE_SELECTION "pedicure"
  [[ -z $CUSTOMER_ID || -z $SERVICE_TIME ]] && return

  SERVICE_ID=$($PSQL "SELECT service_id FROM services WHERE name='pedicure'")
  SERVICE_TIME=$(ESCAPE_SQL "$SERVICE_TIME")
  $PSQL "INSERT INTO appointments (service_id, customer_id, time) VALUES ($SERVICE_ID, $CUSTOMER_ID, '$SERVICE_TIME')"

  echo -e "I have put you down for a pedicure at $SERVICE_TIME, $CUSTOMER_NAME."
  exit 0
}

# Create an appointment for a facial.
SOIN_DU_VISAGE_MENU() {
  SERVICE_SELECTION "soin du visage"
  [[ -z $CUSTOMER_ID || -z $SERVICE_TIME ]] && return

  SERVICE_ID=$($PSQL "SELECT service_id FROM services WHERE name='soin du visage'")
  SERVICE_TIME=$(ESCAPE_SQL "$SERVICE_TIME")
  $PSQL "INSERT INTO appointments (service_id, customer_id, time) VALUES ($SERVICE_ID, $CUSTOMER_ID, '$SERVICE_TIME')"

  echo -e "I have put you down for a soin du visage at $SERVICE_TIME, $CUSTOMER_NAME."
  exit 0
}

# Create an appointment for a haircut.
COIFFURE_MENU() {
  SERVICE_SELECTION "coiffure"
  [[ -z $CUSTOMER_ID || -z $SERVICE_TIME ]] && return

  SERVICE_ID=$($PSQL "SELECT service_id FROM services WHERE name='coiffure'")
  SERVICE_TIME=$(ESCAPE_SQL "$SERVICE_TIME")
  $PSQL "INSERT INTO appointments (service_id, customer_id, time) VALUES ($SERVICE_ID, $CUSTOMER_ID, '$SERVICE_TIME')"

  echo -e "I have put you down for a coiffure at $SERVICE_TIME, $CUSTOMER_NAME."
  exit 0
}

EXIT() {
  echo -e "\nThanks for visiting, see you soon."
}

MAIN_MENU