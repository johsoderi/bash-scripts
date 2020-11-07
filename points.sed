#!/usr/local/bin/gsed -rf
#title:       points.sed 
#description: Parse points and names from a file and print them
#author:      Johannes Söderberg Eriksson - DevOps18
#date:        2019-10-09
#usage:       [chmod u+x] ./points.sed [FILE] [ ... ]
#version:     0.01


/^[A-Z][a-z]+[[:space:]]+[A-Z][a-z]+[[:space:]]+[0-9]+$/!d

#  /		Start mönster
#  ^		Indikerar att nästa uttryck ska ligga i början av raden för att matcha
#  [A-Z] 	En versal (hakparanteser definerar en range)
#  [a-z]+	En eller flera gemener
#  [[:space:]]+	Ett eller flera blanksteg (mellanslag, tab, etc)
#  [A-Z] 	En versal
#  [a-z]+	En eller flera gemener
#  [[:space:]]+	Ett eller flera blanksteg
#  [0-9]+	En eller flera siffror
#  $		Indikerar att föreg. uttryck ska ligga i slutet av raden för att matcha
#  /		Slut mönster
# !d		Radera allting som inte matchar mönstret

s/^(.+)[[:space:]]+(.+)[[:space:]]+(.+)$/\3 \2, \1/g

#  s		Substitution
#  /		Start mönster
#  ^		Indikerar att nästa uttryck ska ligga i början av raden för att matcha
#  (.+)	 	Ett eller flera tecken - Grupp 1 (paranteser definerar en grupp)
#  [[:space:]]+	Ett eller flera blanksteg
#  (.+)	 	Ett eller flera tecken - Grupp 2
#  [[:space:]]+	Ett eller flera blanksteg
#  $		Indikerar att föreg. uttryck ska ligga i slutet av raden för att matcha
#  /		Slut mönster
#  \3 		Skriv ut Grupp 3 (poäng)
#  \2, 		Skriv ut Grupp 2 (efternamn)
#  \1 		Skriv ut Grupp 1 (förnamn)
