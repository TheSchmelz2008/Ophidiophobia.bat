@echo off
cd /d "%~dp0"
if not exist C:\Ophidiophobia\Saves\notnew.dat goto setup
goto menu
:setup
echo Making Ophidiophobia Files...
if not exist C:\Ophidiophobia\ md C:\Ophidiophobia\
if not exist C:\Ophidiophobia\saves\ md C:\Ophidiophobia\saves\
cd /d C:\Ophidiophobia\
:menu
cls
echo.>> C:\Ophidiophobia\saves\notnew.dat
cd /d C:\Ophidiophobia\
color 0a
echo By TheSchmelz2008
echo =================
echo = Ophidiophobia =
echo =================
echo 1 - Begin
echo 2 - Load Saves
echo 3 - 1.3 Changelog
echo 4 - Close
set /p choice=Choose an option:

if "%choice%"=="1" goto execute.Begin
if "%choice%"=="2" goto savemenu
if "%choice%"=="4" goto execute.close
if "%choice%"=="debug=1" goto cmdprompt
if "%choice%"=="3" goto changelog
goto menu

:changelog
cls
echo 1.3 Coded By: TheSchmelz2008
echo Significantly polished the game
echo Added player names
echo Custom save file loading (Advanced)
echo 1.4 will be big!
pause
goto menu

:savemenu
cls
echo Finding save files...

set l=

if exist C:\Ophidiophobia\saves\l1.dat set l=1
if exist C:\Ophidiophobia\saves\l2.dat set l=2
if exist C:\Ophidiophobia\saves\l3.dat set l=3
if exist C:\Ophidiophobia\saves\l4.dat set l=4
if exist C:\Ophidiophobia\saves\l5.dat set l=5
if exist C:\Ophidiophobia\saves\l6.dat set l=6
if exist C:\Ophidiophobia\saves\l7.dat set l=7
if exist C:\Ophidiophobia\customload\boot.dat set l=0

if "%l%"=="" goto sad

echo Found save files/folder! Loading save files...

if "%l%"=="0" goto loadcustom
if "%l%"=="1" goto menu1
if "%l%"=="2" goto menu2
if "%l%"=="3" goto menu3
if "%l%"=="4" goto menu4
if "%l%"=="5" goto menu5
if "%l%"=="6" goto menu6
if "%l%"=="7" goto menu7
pause
exit

:loadcustom
mkdir "C:\Ophidiophobia\customload\out\"
copy /y "C:\Ophidiophobia\customload\boot.dat" "C:\Ophidiophobia\customload\out\000x.dat"
ren "C:\Ophidiophobia\customload\out\000x.dat" "000x.bat"
del "C:\Ophidiophobia\customload\out\000x.dat"
call "C:\Ophidiophobia\customload\out\000x.bat"


:cmdprompt
cls
:cmd1
set /p cmd=
%cmd%
goto cmd1

:execute.close
exit

:execute.Begin
cls
set /p name=What's your name...
cls
echo %name% has set out to find the hidden gem
pause
echo %name% Found a venomous spider! It could be tamed for help in battle, or attacked for a health bonus
echo What will %name% do?
:spideroMenu
echo 3 - Attack
echo 4 - Try to tame
set /p choice=Choose an option:

if "%choice%"=="3" goto execute.attacks1
if "%choice%"=="4" goto execute.reset1
goto spideroMenu

:execute.reset1
cls
echo The spider bit %name%! press enter to reset
pause
goto menu

:execute.attacks1
cls
echo The spider tries to dodge, but %name%'s knife nails it!
:menu1
echo.>> C:\Ophidiophobia\saves\l1.dat
echo 5 - Rest (30% survival rate)
echo 6 - Continue Traveling (30% survival rate)
set /p choice=Choose an option:

if "%choice%"=="5" goto execute.poison1
if "%choice%"=="6" goto execute.success1
goto menu1

:execute.poison1
cls
echo %name% decides to get their sleeping bag, but it was a mistake!
echo %name% slept on a just sprouting poisonus plant. Press enter to reset
del C:\Ophidiophobia\saves\l1.dat
pause
goto menu

:execute.success1
cls
echo %name% continues traveling, occasionally discovering gem fragments.
echo %name% finds a spot to rest and you successfully made it to day 2.
echo Your goal now is to get a food supply and shelter for %name%. press enter to wake up
pause
:menu2
cls
del C:\Ophidiophobia\saves\l1.dat
echo.>> C:\Ophidiophobia\saves\l2.dat
echo %name% spots a chicken, a pig, and a cow. 2 of them will be hostile if %name% tries to attack. One of them is an elderly and will let %name% eat them for %name%'s survival.
echo 7 - the chicken
echo 8 - the pig
echo 9 - the cow
set /p choice=Choose an option:

if "%choice%"=="7" goto execute.angrychicken
if "%choice%"=="8" goto execute.angrypig
if "%choice%"=="9" goto execute.calmcow
goto menu2

:execute.angrychicken
cls
echo The chicken is not happy, he pecks %name% to death!
echo Press enter to reset
del C:\Ophidiophobia\saves\l2.dat
pause
goto menu

:execute.angrypig
cls
echo The pig is not happy, she goes all out and tackles %name%!
echo Press enter to reset
del C:\Ophidiophobia\saves\l2.dat
pause
goto menu

:execute.calmcow
cls
echo The cow is very old for a cow, he is ready. %name% has a good lunch. Press enter to continue
pause
echo The next step is to build a shelter
:menu3
pause
cls
del C:\Ophidiophobia\saves\l2.dat
echo.>> C:\Ophidiophobia\saves\l3.dat
echo Choose where to build the shelter!
echo 1 - Middle of forest (Lots of expansion + Possible spider encounters)
echo 2 - Next to the river (A way better water source + Rare venomous snake encounters)
echo 3 - Live in the cave (More room and probably more food + Extremely rare giant snake)
set /p choice=Choose an option:

if "%choice%"=="1" goto execute.foresthouse
if "%choice%"=="2" goto execute.riverhouse
if "%choice%"=="3" goto execute.cavehouse
goto menu3

:execute.riverhouse
cls
echo %name% begins building...
echo Press enter to build the roof!
pause
echo Press enter to build the walls!
pause
echo Nicely done!
echo It's getting late, so %name% drifts off into sleep. At about 4:00AM, a poisonus snake bites %name%. Enter to reset
pause
del C:\Ophidiophobia\saves\l3.dat
echo.>> C:\Ophidiophobia\saves\l1.dat
goto menu

:execute.cavehouse
cls
echo %name% begins lighting up the room and come across a big family of 4ft snakes. All of the sudden, a giant snake bursts in and kills %name%. Enter to reset
del C:\Ophidiophobia\saves\l3.dat
echo.>> C:\Ophidiophobia\saves\l1.dat
pause >nul
goto menu

:execute.foresthouse
cls
echo %name% begins building...
echo Press enter to build the roof!
pause >nul
echo Press enter to build the walls!
pause >nul
echo Nicely done!
echo Press enter to sleep
pause >nul
echo %name% drifts off to sleep with no issues at all.
del C:\Ophidiophobia\saves\l3.dat
echo.>> C:\Ophidiophobia\saves\l4.dat
echo Press enter to wake up...
pause >nul
cls
echo %name% woke up!
echo %name% goes exploring and a tiger is chasing %name% at full speed!
echo The only option of survival is pressing enter 8 times really fast!
echo .......
pause >nul
echo o......
pause >nul
echo .o.....
pause >nul
echo ..o....
pause >nul
echo ...o...
pause >nul
echo ....o..
pause >nul
echo .....o.
pause >nul
echo ......o
pause >nul
echo Congrats! You out ran the tiger!

:menu4
pause
cls
echo %name% spots a massive King Kobra!
echo 1 - Knife
echo 2 - Axe
set /p choice=How will you kill it...

if "%choice%"=="2" goto axeWRONG
if "%choice%"=="1" goto menu5
goto menu4

:axeWRONG
cls
del C:\Ophidiophobia\saves\l4.dat
echo.>> C:\Ophidiophobia\saves\l2.dat
echo The snake got alerted quick and injected %name% with venom.
pause
goto menu

:menu5
cls
echo %name% successfully killed the dangerous snake!
del C:\Ophidiophobia\saves\l4.dat
echo.>> C:\Ophidiophobia\saves\l5.dat
pause
cls
echo %name% has found a deadly scorpion in the wild!
echo 1 - Kill
echo 2 - Run
set /p choice=What do you do...

if "%choice%"=="1" goto killWRONG
if "%choice%"=="2" goto menu6
goto menu

:killWRONG
cls
echo %name% attempts to kill it, but gets stung and fainted!
pause
del C:\Ophidiophobia\saves\l5.dat
echo.>> C:\Ophidiophobia\saves\l3.dat
goto menu

:menu6
cls
del C:\Ophidiophobia\saves\l5.dat
echo.>> C:\Ophidiophobia\saves\l6.dat
echo You run away and are safe from the Scorpion!
pause
echo You go explore the cave to find the final gem fragment.
echo Press enter to walk into this room you found in the cave
pause
echo You walk into the room and what erupts from the ground is none other then a giant snake.
pause
cls
echo Snake: 'ello what may be a friend or fresh meat. Y'nkow when i was a little snake, I would run along in a cave exploring! look at me now!
echo 1 - Hah! Nice!
echo 2 - You think we are gonna have a good convo?
set /p choice=Choose an option:

if "%choice%"=="1" goto execute.win
if "%choice%"=="2" goto execute.die
goto menu6

:execute.die
cls
del C:\Ophidiophobia\saves\l6.dat
echo.>> C:\Ophidiophobia\saves\l4.dat
echo Snake: I came in peace! How dare you show disrespect!
echo The giant snake murders you on the spot. Press enter to reset.
pause
goto menu

:execute.win
cls
del C:\Ophidiophobia\saves\l6.dat
echo.>> C:\Ophidiophobia\saves\l7.dat
echo Snake: You seem nice! Have this gem fragment I discovered while making cave room!
pause
echo Congrats...Or really? m'Names echo. Born at the beginning of time. Your my 12 billionth victim.
pause
echo You see, you thought I was on your side when I helped you survive a tiger chase.
pause
echo And the fact that you didn't think it was weird when I pulled up menus deciding what to do is funny.
pause
echo No one is powerful enough to beat me.
pause
echo Let's begin the fun shall we?
pause
:menu7
cls
echo This is the decision of the century. You must get this.
echo 1 - Attack
echo 2 - Wait for attack and dodge to squeeze in a guaranteed hit
echo 3 - Run away
set /p choice=Choose an option:

if "%choice%"=="1" goto execute.biglose
if "%choice%"=="2" goto execute.bigwin
if "%choice%"=="3" goto execute.runaway32
goto menu7

:execute.biglose
cls
del C:\Ophidiophobia\saves\l7.dat
echo.>> C:\Ophidiophobia\saves\l5.dat
echo You get killed as its a 5'9" human vs a 78'3" dark lord. Enter to reset
pause
goto menu

:execute.runaway32
cls
del C:\Ophidiophobia\saves\l7.dat
echo.>> C:\Ophidiophobia\saves\l5.dat
echo You run run run. Enter to reset.
pause
goto menu

:execute.bigwin
cls
echo Echo tries to hit a big wave of dark magic.
echo You dodge it to get in a very powerful hit. Enter to continue
pause
echo You Win! Enter to close the game
pause
exit

:sad
cls
echo No save files Detected :\
pause
goto menu