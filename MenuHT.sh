#!/bin/bash

echo "Loading system ..."
sleep 4
clear

echo -e "welcome to HackerTyper \n This game is a recreation from the website hackertyper.net in a vm!"
sleep 1
echo ""
echo "If youd like the explanation of this press 1, else press 2 (then hit enter)"
read ever

case $ever in 
   1)
    echo "this is a recreation of Hacker Typer which is a novelty website created in 2011 that simulates rapid 'hacking' or coding on a dark terminal screen as you press keys on your keyboard"
    echo "This script has two different functions, one is manually typing the letters and another which automatically types it out."
    echo "The script can be used in various ways like taking a break from work, ..., and just acting cool"
    echo "In the manual or auto mode, there are two sets of words, one is the option for docs and the other is for straight code"
    echo "this in turn gives you a variaty on options."
    echo "when finishing the prompts given, and in manual mode, please start typing random letters in any order, it will auto replace meaningless stuff with a fixed script."
    echo "explanation of settings:"
    echo "1) manual and auto mode means if you want to actually type random stuff or you want to let the computer do it for you."
    echo "2) [MANUAL ONLY] the typing speed makes inputs paste more letters per input, for example pressing a letter would intern display five."
    echo "thats it, press enter to continue:"
    read $aoshdagueiqui
   	;;

   2)
   	echo "alr bet"
   	;;

   *)
   	echo "Unfortunatly you have chosen an answer that wasnt part of the options, it will automatically continue"
   	;;
esac

echo "clearing"
sleep 3
clear 

echo -e "HACKERTYPER \n please input username:"

read Username
sleep 1
 sed -i "s/^Username:.*/Username: $Username/" Logininfo.txt

 sleep 1
 echo "username saved!"

 sleep 2
echo "Please input your Password:"

 stty -echo 
 #turns off terminal echoing

 read Password
 sed -i "s/^Password:.*/Password: $Password/" Logininfo.txt

 stty echo 
 #turns it back on

 echo ""
 #4 new line

echo -e "nice! \n this will definitely not come to harrass you later :)"
sleep 2
clear

echo "ANNNNNYWAYS"
sleep 1
echo "starting boot up..."
sleep 2
clear
echo "To boot up manual mode press 1 and to boot up auto mode press 2"

read input

case $input in 
  1)
    echo "bootin up manual"
    source Manual.sh  
    ;;
 
  2)
    echo "bootin up auto"
    source Auto.sh
    ;;
 
  *)
    echo "ur fried, booting up manual"
    source Manual.sh 
    ;;  
esac

exit 0

