include Irvine32.inc
include macros.inc
includelib winmm.lib

PlaySound PROTO,
        pszSound:PTR BYTE, 
        hmod:DWORD, 
        fdwSound:DWORD

.data


   CreateFile PROTO,           
pFilename:PTR BYTE,     
accessMode:DWORD,       
shareMode:DWORD,  
lpSecurity:DWORD,  
howToCreate:DWORD,    
attributes:DWORD,     
htlate:DWORD       

ReadFile PROTO,         
fileHandle:DWORD,   
pBuffer:PTR BYTE,    
nBufsize:DWORD,       
pBytesRead:PTR DWORD, 
pOverlapped:PTR DWORD 

filehandling_chain_ballsay byte 10 dup(15 dup('-'))
highscores_file_handle dword ?
highscores_file_name byte "highscores.txt",0
t_filehandling_score dd 0
t_filehandling_chain_ballsay byte 15 dup('-')
t_filehandling_chain_ballsay2 byte 15 dup('-')
t_index dd 0

t db 0
sidebar_empty byte "                                     ",0
hscr_str byte "H I G H S C O R E S",0
top5_stats_str byte 17 dup('-'),0,0
	

	Insb1 db "Press A to move left.",0ah, 0
	Insc1 db "Press D to move right.",0ah, 0
	Insd1 db "Press W to move up.",0ah, 0
	Inse1 db "Press S to move down.",0ah, 0
	Insf1 db "Press spacebar to shoot.",0ah, 0
	Insh1 db "Press P to pause the game.",0ah, 0
	Insi1 db "Press ESC to exit the game.",0ah, 0

	SND_FILENAME DWORD 00020000h
	SND_LOOP DWORD  00000008h
	SND_ASYNC DWORD 00000001h
	file db "music.wav", 0

	EnterName db "Enter your name: ",0
	NamePlayerString db "Player Name: ",0
	NamePlayer db 50 dup(?)
	PlayerNameLength dd 0


	   mazeLayout BYTE 28 dup (79 dup(?))
    pause_prompt db "GAME PAUSED", 0
welcomeT BYTE "                                                                                    ", 0
welcomeT1 BYTE "                                                                                   ", 0
welcomeT2 BYTE "                                                                                   ", 0
welcomeT3 BYTE "                                                                                   ", 0
welcomeT4 BYTE "                                                                                   ", 0
welcomeT5 BYTE "                                                                                   ", 0
welcomeT6 BYTE "                                                                                   ", 0
welcomeText1 BYTE "                                                         ", 0
welcomeText2 BYTE "          _       _    _____    _         ______    _______    _       _    _____         ________    _______    ", 0h
welcomeText3 BYTE "         ( )     ( )  ( )___)  ( )       ( )____)  ( )___( )  ( )\   /( )  ( )___)       (___  ___)  ( )___( )    ", 0h
welcomeText4 BYTE "          ( )     ( )  ( )__    ( )       ( )       ( )   ( )  ( ) (:) ( )  ( )__            ( )      ( )   ( )  ", 0h
welcomeText5 BYTE "         ( )     ( )  ( )__)   ( )       ( )       ( )   ( )  ( )     ( )  ( )__)           ( )      ( )   ( )   ", 0h
welcomeText6 BYTE "          ( ) (:) ( )  ( )___   ( )____   ( )____   ( )___( )  ( )     ( )  ( )___           ( )      ( )___( )  ", 0h
welcomeText7 BYTE "         (_)/   \(_)  (_)___)  (_)____)  (______)  (_)___(_)  (_)     (_)  (_)___)          ( )      (_)___(_)   ", 0h
welcomeText8 BYTE "                                                            ", 0h
welcomeText9 BYTE "                  ______     __     __    __        __    _______    _________     ", 0h
welcomeText0 BYTE "                 (____  )   (  )   (  )  (  )\    /(  )  (  )__( )  (  )___(  )    ", 0h
welcomeText10 BYTE "                    (  )    (  )   (  )  (  ) (::) (  )  (  )  ( )  (  )___(  )    ", 0h
welcomeText11 BYTE "                   (  )     (  )   (  )  (  )      (  )  (  )( )    (  )___(  )     ", 0h
welcomeText12 BYTE "                 (  )___   (  )___(  )  (  )      (  )  (  )__( )  (  )   (  )      ", 0
welcomeText13 BYTE "                (_______)  (__)___(__)  (-_)      (__)  (__)____)  (__)   (__)     ", 0
welcomeText14 BYTE "                                                                          (HALLOWEEN VERSION)            ", 0
welcomeText15 BYTE "                                                                                         (H)                          ", 0
welcomeText16 BYTE "                                                                                                   ", 0

namePrompt BYTE "Enter your name: ", 0
userNameBuffer BYTE 32 DUP (?)   ; Buffer to hold user's name
player_name BYTE 32 DUP (?)      ; Player's name


C1 BYTE "                                                                           ", 0
C2 BYTE "               _       _    _  _                                                  ", 0
C3 BYTE "               ( )\   /( )  ( )( )  ( )\  ( )  ( )   ( )                                               ", 0
C4 BYTE "               ( ) (:) ( )  ( )__   ( )(\)( )  ( )___( )                                                    ", 0
C5 BYTE "              ( )     ( )  (_)(_)  ( )  \( )  ( )___( )           ", 0
C6 BYTE "                                                                         ", 0
C7 BYTE "             1. Start New Game                                                             ", 0
C0 Byte "             2. Resume Game                                 ",0
C8 BYTE "             3. Levels                                ", 0
C9 BYTE "             4. Instructions                        ", 0
Ca BYTE "             5  High Score                             ", 0
Cb BYTE "             6. Exit                                                       ", 0
Cc BYTE "                                                              ", 0
Cd BYTE "                                                     ", 0

Center Byte ?

Ce BYTE "                                                                     ", 0
Cf BYTE "                                                                   ", 0
Cg BYTE "         ______    _     _    _  _    _  _  _    _  _  _    _     _    _  _    _  _  _    _    ______     _     _                 "  ,0
Cy BYTE "        (__  __)  ( )\  ( )  ( )( )  ( )( )( )  ( )( )( )  ( )   ( )  ( )( )  ( )( )( )  ( )  ( )___( )  ( )\  ( )                    ",0       
Ci BYTE "         _(_)_    ( )(\)( )    \\       ( )     ( )___( )  ( )___( )  ( )        ( )     ( )  ( )___( )  ( )(\)( )                    ",0
Cj BYTE "        (_____)   ( )  \( )  ( )( )     ( )     ( )   \\   ( )___( )  ( )( )     ( )     ( )  ( )___( )  ( )  \( )                   " ,0
Ck BYTE "                                                                     ", 0
Cz BYTE "          1. Use WASD to change face of Player and space to shoot.                         ", 0
Cm BYTE "          2. Match 3 or more balls of the same color to eliminate them.         ", 0
Cn BYTE "          3. Stop the balls from reaching the skull to win.                     ", 0
Cp BYTE "             Press 4 to exit               ", 0
Co BYTE "                             ", 0

Chp BYTE ?


Cq BYTE "                                                                       ", 0
Cr BYTE "                                                                       ", 0
Cw BYTE "                 _       _  _    _     _    _  _    _       _  _                          ", 0
Ct BYTE "                ( )     ( )( )  ( )   ( )  ( )( )  ( )     ( )( )                      ", 0
Cu BYTE "                ( )     ( )__    ( ) ( )   ( )__   ( )       \\                        ", 0
Cv BYTE "                (_)(_)  (_)(_)     ( )     (_)(_)  (_)(_)  ( )( )                      ", 0
C11 BYte "                                         ",0
C12 BYte "               1. Level 1                     ",0
C13 BYte "               2. Level 2                     ",0
C14 BYte "               3. Level 3                   ",0
C15 BYte "               4. Level 4                         ",0
C16 BYte "               5. Level 5                    ",0
C17 BYte "               6. Exit                       ",0
C18 BYte "                                  ",0
C19 BYte "                                       ",0
C20 byte ?

high1 BYte "                                                                                                             ",0
high2 BYte "                                                                                                                ",0
high3 BYte "            _     _    _    _  _      _     _    _  _    _  _    _______    _  _  _    _  _                      ",0
high4 BYte "           ( )   ( )  ( )  ( )( )    ( )   ( )  ( )( )  ( )( )  ( )___( )  ( )( )( )  ( )( )                       ",0
high5 BYte "           ( )( )( )  ( )  ( ) ---.  ( )( )( )    \\    ( )     ( )___( )  ( )___( )  ( )__                         ",0
high6 BYte "           (_)   (_)  (_)  (_)(_) |  (_)   (_)  ( )( )  (_)(_)  ( )___( )  ( )   \\   (_)(_)                         ",0
high7 BYte "                                                                                                                  ",0
high8 BYte "            press 1 to exit                                                                                     ",0
high9 BYte "                                                                                                         ",0
high10 BYte ?





pause1 BYTE "---------------------------------------------------------------------------------"
      BYTE "|                                                                                |"
      BYTE "|                                                                                |"   
      BYTE "|                                                                                |"   
      BYTE "|                                                                                |"   
      BYTE "|             ____   _____        ______   _______                               |"   
      BYTE "|            |    | |    | |    | |       |                                      |"   
      BYTE "|            |    | |    | |    | |       |            (.) (.)                   |"
      BYTE "|            |----  |____| |    | -----   |-----         --                      |"   
      BYTE "|            |      |    | |    |      |  |                                      |"   
      BYTE "|            |      |    | |____| _____|  |______                                |"   
      BYTE "|                                                                                |"   
      BYTE "|                        press 1 to resume                                       |"      
      BYTE "|                                                                                |"   
      BYTE "|                                                                                |"
      BYTE "---------------------------------------------------------------------------------",0
pause2 byte ?

looseText1   BYTE "                   ",0
looseText2   BYTE "                   ", 0
looseText3   BYTE "                             ", 0
looseText4   BYTE "              _     _    _______    _     _        _          _______    ______    ________   ", 0
looseText5   BYTE "             ( )   ( )  ( )___( )  ( )   ( )      ( )        ( )___( )  ( )____)  (___  ___)         ", 0
looseText6   BYTE "               ( ) ( )   ( )   ( )  ( )   ( )      ( )        ( )   ( )  ( )____     ( )           (>) (<)    ", 0
looseText7   BYTE "                ( )     ( )   ( )  ( )   ( )      ( )        ( )   ( )  ( )___ )      ( )            ---     ", 0
looseText8   BYTE "               ( )     ( )___( )  ( )___( )      ( )____    ( )___( )     __( )      ( ) "      , 0
looseText9   BYTE "                (_)     ( )___( )  (_)___(_)      (_)_____)  ( )___( )  ( )____)      (_)    "             , 0
looseText0   BYTE "                             ", 0
looseText10   BYTE "                             ", 0


looseText11   BYTE "                   ",0
looseText12   BYTE "                   ", 0
looseText13   BYTE "                             ", 0
looseText14   BYTE "              _     _    _______    _     _        _       _    _______    __      _     ", 0
looseText15   BYTE "             ( )   ( )  ( )___( )  ( )   ( )      ( )     ( )  ( )___( )  (  )    ( )         ", 0
looseText16   BYTE "              ( ) ( )   ( )   ( )  ( )   ( )      ( )     ( )  ( )   ( )  ( )( )  ( )       ", 0
looseText17   BYTE "                ( )     ( )   ( )  ( )   ( )      ( )     ( )  ( )   ( )  ( ) ( ) ( )         ", 0
looseText18   BYTE "                ( )     ( )___( )  ( )___( )      ( ) (:) ( )  ( )___( )  ( )  ( )( )     ", 0
looseText19   BYTE "                (_)     ( )___( )  (_)___(_)      (_)/   \(_)  ( )___( )  (_)    (__)      ", 0
looseText20   BYTE "                             ", 0
looseText21   BYTE "                             ", 0





    
    ; Level layout

Walls1    BYTE "-------------------------------------------------------------------------------",0
          BYTE "| .. . . . . . . . . . . . . . . . . . . . . . . . . . .. . . . . . . . . . . |",0  
          BYTE "| .  . . . . . . . . . . . . . . . . . . . . . . . . . .. . .   . .  . . . . .|",0   
          BYTE "| .  . =======================================================================|",0   
          BYTE "| .  .||                                                                       ",0   
          BYTE "| .   ||                                                                       ",0   
          BYTE "| .   ||        ==============================================================|",0
          BYTE "| .  .||        ||. . . . . . . .   . . . . .  . . . ..  . . . . . . . . . . .|",0   
          BYTE "| .  .||        ||. . . . . . . . . . . . . . . .. . . .. . . . . . . . . . . |",0   
          BYTE "| .. .||        || . .   .. . . . . . . . . . . .. . . .. . . . . . .. . . . .|",0   
          BYTE "| .. .||        || . .. .  . .  .============ . .. . .. ..  .. .  . .. . . . .|",0   
          BYTE "| .. .||        || . . . .. . . ||          || . . . ..  . . . ..  . . . . . .|",0   
          BYTE "| .. .||        ||. . . .  . . .||          || . . . . .. . . . . . . .  . . .|",0   
          BYTE "| .. .||        || . . . .. . . ||          ||. .. . . .. . . . . ..  .. . . .|",0   
          BYTE "| .. .||        || . . . .. . .  ============ . .. . ..  . . . . . . . . . .  |",0   
          BYTE "| .. .||        ||. . . .  . . . .   . . . . . . . . ..  .. . .  .. . . . .  .|",0     
          BYTE "| . . ||        ||. . . . . . . .   . . . . . . . . . .  .. . . . . . . . . ..|",0   
          BYTE "| .. .||        || . .  . . . .   . .  . . . . .. . . .  . . . . . . .. .. . .|",0   
          BYTE "| . . ||        ==============================================================|",0   
          BYTE "| . . ||                                                                       ",0   
          BYTE "| . . ||                                                                       ",0   
          BYTE "| .. .========================================================================|",0   
          BYTE "| .. . .   . . . . . . . . . . . . . ..  .. . .  . . .. .. . .  .. . . . . . .|",0      
          BYTE "| .. . . . . . . . . . . . . . . . . . . . . . . . . . .. . . . . . . . . . . |",0
          BYTE "-------------------------------------------------------------------------------",0


Walls2    BYTE "-------------------------------------------------------------------------------",0
          BYTE "&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&. . . |",0
          BYTE "                                                                       &&     |",0   
          BYTE "                                                                       &&     |",0   
          BYTE "&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&      &&     |",0   
          BYTE "| . . . . . . . . . .  . . ..  . . . . . . .  . . . .. . . . . &&      &&     |",0   
          BYTE "| . .&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&. . . &&      && . ..|",0   
          BYTE "| .  &&                                                 && . . &&      &&. . .|",0   
          BYTE "| .  &&                                                 &&. . .&&      &&. . .|",0   
          BYTE "| .  &&      &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&     && . . &&      &&. .  |",0   
          BYTE "| . .&&      && . . . . .   . . . ============ . &&     && . . &&      && . ..|",0   
          BYTE "| . .&&      && . . . . ..  . .. ||          ||. &&     &&.  ..&&      && . ..|",0   
          BYTE "| . .&&      && . . . . . . . . .||          ||. &&     &&     &&      && . . |",0   
          BYTE "| . .&&      && . . . .   . . . .||          ||. &&     && . . &&      && . ..|",0   
          BYTE "| . .&&      && . . . . . . . . . ============ . &&     && . . &&      && . ..|",0   
          BYTE "| . .&&      && . . . . . .  . . . . . . . .  .  (       ) . . &&      && . ..|",0   
          BYTE "| . .&&      &&. . .. . . .  . . . .  . . . .. .  (((.)))  . . &&      && . ..|",0   
          BYTE "| . .&&      && . . . . . .  . . .. . . . . .. . . . . . . .   &&      && . ..|",0   
          BYTE "| . .&&      && . . . . . .  . . .. . . . . .. .. . . .  . . . &&      && . . |",0   
          BYTE "| . .&&      &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&      && . ..|",0   
          BYTE "| . .&&                                                                && . ..|",0   
          BYTE "| . .&&                                                                && . ..|",0   
          BYTE "| . .&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&& . ..|",0   
          BYTE "| . . . . . . . . . . . . . . . . . . . . . .. . . . . . . . . . . . . . . .  |",0
          BYTE "-------------------------------------------------------------------------------",0

  Walls3  BYTE "-------------------------------------------------------------------------------",0
          BYTE "| .. . . . . . . .          {&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&. . . |",0
          BYTE "| . . . . . .  . .         {                                          &&. . . |",0   
          BYTE "| . . . . . .  . .         {                                          &&. . . |",0   
          BYTE "| . . . . . .  . .          {&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&   &&. . . |",0      
          BYTE "| . &&&&&&&&} , . . .. . . . . . . . . . . . . . . . . . . . . . &&   &&. . . |",0   
          BYTE "| .&&        }. . . . . . . .. . . .  . . . . . . . . . . . . . .&&   &&. . . |",0   
          BYTE "| .&&       }          . . . .  . . . . . . . . . . . . . . . . .&&   &&. . . |",0 
          BYTE "| .&&    &&}            . . . . . . . .  . . . . . . . . . . . . &&   &&. . . |",0 
          BYTE "| .&&    &&     . .. . . . .  . . . . .. .  . ..    . . . . . . .{_____}. . . |",0 
          BYTE "| .&&    &&           . . . . .============ . . . . . . . . . . . . . .. .  . |",0 
          BYTE "| .&&    &&. . .   . . . . . .||          ||. . . ..  . . ..  . . . . . . . . |",0 
          BYTE "| .&&    && . .     . . . . . ||          ||. . . . . . . . . . . . . . . . . |",0 
          BYTE "| .&&    && . . . . . . . .   ||          || . . . . . . . .  . .{-----}. . . |",0 
          BYTE "&&&&&    &&. . . . . . . . . . ============  .. . . . . . . . . .&&   &&. . . |",0 
          BYTE "         && . . . . .  . . .   . .. . .. .  . . . . . . . . . . .&&   &&. . . |",0 
          BYTE "         &&. .. . . . . .. . . . . .  . . . . . . . . . . . . . .&&   &&. . . |",0 
          BYTE "&&&&&&&&&&&. .. . . .  . . . . .  . . . . . . . . . . . . . . . .&&   &&. . . |",0 
          BYTE "| . . . . . . . . . . .  . . . . . .. . . . .  . . . .  . . . . .&&   &&. . . |",0 
          BYTE "| . .&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&      && . . .|",0   
          BYTE "| . .&&                                                               && . . .|",0   
          BYTE "| . .&&     &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&& . . .|",0   
          BYTE "| . .&&     &&. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . |",0   
          BYTE "| . .&&     &&. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . |",0
          BYTE "------       -----------------------------------------------------------------" , 0

    ; Player sprite
    player_right BYTE "   ", 0
                 BYTE " O-", 0
                 BYTE "   ", 0

    player_left BYTE "   ", 0
                BYTE "-O ", 0
                BYTE "   ", 0

    player_up BYTE " | ", 0
              BYTE " O ", 0
              BYTE "   ", 0

    player_down BYTE "   ", 0
                BYTE " O ", 0
                BYTE " | ", 0

    ; Player's starting position (center)
    xPos db 56      ; Column (X)
    yPos db 15      ; Row (Y)

    xDir db 0
    yDir db 0

    ; Default character (initial direction)
    inputChar db 0
    direction db "d"

    ; Colors for the emitter and player
    color_red db 4       ; Red
    color_green db 2     ; Green
    color_yellow db 14   ; Yellow (for fire symbol)

    current_color db 4   ; Default player color (red)

    emitter_color1 db 2  ; Green
    emitter_color2 db 4  ; Red

    fire_color db 14     ; Fire symbol color (Yellow)

    ; Emitter properties
    emitter_symbol db "#"
    emitter_row db 0    ; Two rows above player (fixed row for emitter)
    emitter_col db 1    ; Starting column of the emitter

    ; Fire symbol properties (fired from player)
    fire_symbol db "*", 0
    fire_row db 0        ; Fire will be fired from the player's position
    fire_col db 0        ; Initial fire column will be set in the update logic

    ; Interface variables
    levelInfo db 1  ; Current level
    score dd 0      ; Player's score
    lives db 3      ; Player's lives
    ; Counter variables for loops
    counter1 db 0
    counter2 db 0

    ;Balls storage string
    level1BallStorage db "112211221122112211221122              "
    level1Balls db 148 dup (" ")
    level1CurrentBalls dw 0

    level2BallStorage db "11221122533113322511332211              "
    level2Balls db 206 dup (" ")
    level2CurrentBalls dw 0

    level3BallStorage db "11226443362211332623311223311              "
    level3Balls db 138 dup (" ")
    level3CurrentBalls dw 0

    currentFire db "1"
    collisionIndex dd ?
    boolCollision db 0

    countforballsremove db 1
    PowerUpFlag db 0

    level1Speed dd 230
    level2Speed dd 190
    level3Speed dd 120
    
    powerUp1temp db 0
    powerUp2temp db 0
 
    fireBalltemp db 0
    isempty db 0
    CollisionKaTemp db 0

.code


comment @
;;;;;;;;;;MainMenu SOUND;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

PlayMenuSound PROC
    mov eax, SND_FILENAME
      or eax, SND_LOOP       ;; Play in a loop
    or eax, SND_ASYNC      ;; Play in the background

    invoke PlaySound, addr menuSoundFile, 0, eax
    ret
PlayMenuSound ENDP



PlayMenuSound2 PROC
    mov eax, SND_FILENAME
      or eax, SND_LOOP       ;; Play in a loop
    or eax, SND_ASYNC      ;; Play in the background

    invoke PlaySound, addr menuSoundFile2, 0, eax
    ret
PlayMenuSound2 ENDP



PlayMenuSound3 PROC
    mov eax, SND_FILENAME
      or eax, SND_LOOP       ;; Play in a loop
    or eax, SND_ASYNC      ;; Play in the background

    invoke PlaySound, addr menuSoundFile3, 0, eax
    ret
PlayMenuSound3 ENDP





PlayMenuSound4 PROC
    mov eax, SND_FILENAME
      or eax, SND_LOOP       ;; Play in a loop
    or eax, SND_ASYNC      ;; Play in the background

    invoke PlaySound, addr menuSoundFile4, 0, eax
    ret
PlayMenuSound4 ENDP
@

ChangeBackgroundColor PROC
    mov ecx,  3    ; Loop counter for 5 seconds

ColorLoop:
    mov eax, cyan + (white * 16)    
    call SetTextColor
    mov eax, 100                    
    call Delay
    call Clrscr                     

    mov eax, red + (red * 16)    
    call SetTextColor
    mov eax, 100                    
    call Delay
    call Clrscr                    

     mov eax, green + (black * 16) 
     call SetTextColor
     mov eax, 100                  
     call Delay
     call Clrscr                  

   mov eax, cyan + (white * 16)    
    call SetTextColor
    mov eax, 100                    
    call Delay
    call Clrscr  
    mov eax, red + (black * 16)    
    call SetTextColor
    mov eax, 100                    
    call Delay
    call Clrscr                     

    loop ColorLoop

    ret
ChangeBackgroundColor ENDP




PauseMenu PROC

       call clrscr
     mov eax, yellow  
     call SetTextColor
     mov edx, OFFSET pause1
    call WriteString           
   call crlf

     mov edx, OFFSET pause2
    call readint          
   call crlf

    cmp al,1
    je exit1

exit1:
call    clrscr
 call startgame
    ret
    

PauseMenu ENDp



WelcomeMessage PROC

   ;call PlayMenuSound
   mov eax, 1000
   call Delay
    mov eax, yellow    
    call SetTextColor
    mov edx, 10      
    mov ecx, 5        
    call Gotoxy       
    call ChangeBackgroundColor
    call Clrscr   
   ; call StopSound
   
   ;call PlayMenuSound2
    mov edx, OFFSET welcomeT1 
    call WriteString           
   call crlf

   mov edx, OFFSET welcomeT2 
    call WriteString           
    call crlf
   
   mov edx, OFFSET welcomeT3 
    call WriteString           
   call crlf
   
   mov edx, OFFSET welcomeT4 
    call WriteString           
   call crlf
  
  mov edx, OFFSET welcomeT5 
    call WriteString           
   call crlf
  
  mov edx, OFFSET welcomeT6 
    call WriteString           
   call crlf

   mov edx, OFFSET welcomeT
    call WriteString           
   call crlf


    mov eax, white    
    call SetTextColor
    mov edx, OFFSET welcomeText1 
    call WriteString  
   call crlf

      mov eax, red   
    call SetTextColor
   mov edx, OFFSET welcomeText2 
    call WriteString           
   call crlf

      mov eax, white     
    call SetTextColor
   mov edx, OFFSET welcomeText3 
    call WriteString           
   call crlf

      mov eax, red   
    call SetTextColor
   mov edx, OFFSET welcomeText4 
    call WriteString           
   call crlf
      mov eax, white   
    call SetTextColor
   mov edx, OFFSET welcomeText5 
    call WriteString           
   call crlf

      mov eax, red   
    call SetTextColor
   mov edx, OFFSET welcomeText6 
    call WriteString           
   call crlf

   mov eax, white   
    call SetTextColor
   mov edx, OFFSET welcomeText7 
    call WriteString           
   call crlf

   mov eax, red  
    call SetTextColor
   mov edx, OFFSET welcomeText8
    call WriteString           
   call crlf

   mov eax, white   
    call SetTextColor
   mov edx, OFFSET welcomeText9 
    call WriteString           
   call crlf
    
   mov eax, red  
    call SetTextColor
   mov edx, OFFSET welcomeText0
    call WriteString           
   call crlf


   mov eax, white  
    call SetTextColor
   mov edx, OFFSET welcomeText10
    call WriteString           
   call crlf

   mov eax, red  
    call SetTextColor
   mov edx, OFFSET welcomeText11
    call WriteString           
   call crlf

   
   mov eax, white  
    call SetTextColor
   mov edx, OFFSET welcomeText12
    call WriteString           
   call crlf

   mov eax, red  
    call SetTextColor
   mov edx, OFFSET welcomeText13
    call WriteString           
   call crlf

  
   mov eax, white 
    call SetTextColor
   mov edx, OFFSET welcomeText14
    call WriteString           
   call crlf


    mov eax, red 
    call SetTextColor
   mov edx, OFFSET welcomeText15
    call WriteString           
   call crlf

    
    mov eax, white 
    call SetTextColor
   mov edx, OFFSET welcomeText16
    call WriteString           
   call crlf


    mov eax, 2000               
    call Delay
    
    call Clrscr   
   ; call StopSound

   ;call  PlayMenuSound3



     mov dl,40
        mov dh,10
        call Gotoxy
    mov edx, OFFSET namePrompt
    call WriteString
    mov edx, OFFSET userNameBuffer
    mov ecx, 32 
    call ReadString

   mov esi, offset userNameBuffer
   mov edi, offset player_name
mov ecx, 10
L1:
 mov al, [esi]
 cmp al,10
 je itstermination
mov [edi], al
inc esi
inc edi
loop L1
jmp next
itstermination:
mov al,0
mov [edi],al
     next:
    call clrscr
    call MainMenu
       ; call StopSound
        
    ret
WelcomeMessage ENDP


MainMenu PROC
   
 mov eax, yellow    
    call SetTextColor
    mov edx, 10      
    mov ecx, 5        
    call Gotoxy       
  
   mov eax, red   
     call SetTextColor
    mov edx, OFFSET C1 
    call WriteString           
   call crlf

   mov edx, OFFSET C2 
    call WriteString           
    call crlf
   
   mov edx, OFFSET C3 
    call WriteString           
   call crlf
   
   mov edx, OFFSET C4 
    call WriteString           
   call crlf
  
  mov edx, OFFSET C5 
    call WriteString           
   call crlf
   mov eax, yellow  
     call SetTextColor
  mov edx, OFFSET C6 
    call WriteString           
   call crlf

   mov edx, OFFSET C7
    call WriteString           
   call crlf

     mov edx, OFFSET C0
    call WriteString           
   call crlf

     
    mov edx, OFFSET C8 
    call WriteString           
   call crlf

   mov edx, OFFSET C9
    call WriteString           
    call crlf
   
   mov edx, OFFSET Ca 
    call WriteString           
   call crlf
   
   mov edx, OFFSET Cb 
    call WriteString           
   call crlf
  
  mov edx, OFFSET Cc
    call WriteString           
   call crlf
  
  mov edx, OFFSET Cd 
    call WriteString           
   call crlf
    
    mov edx, OFFSET Center 
    call readint
    call crlf
    
    cmp al,1
    je L1
    cmp al,2
    je L2
    cmp al,3
    je L3
    cmp al,4
    je L4
    cmp al,5
    je L5
    cmp al,6
    je L6

    jmp MainMenu

L1:
	call clrscr
    call startgame
L2:
	call clrscr
    ;call resumegame
L3:
	call clrscr
    call LevelMenu
    jmp MainMenu
L4:
	call clrscr
    call InstructionMenu
    jmp MainMenu
L5:
	call clrscr
	call HighScoresMenu
	jmp MainMenu
L6:
	call clrscr
    call Exit2
  
 Exit2:
    ret

MainMenu ENDP


InstructionMenu PROC
    
    call clrscr
     mov eax, red  
     call SetTextColor
     mov edx, OFFSET Ce
    call WriteString           
   call crlf

    mov edx, OFFSET Cf 
    call WriteString           
   call crlf
     mov dl,5
     mov dh,5
     call gotoxy
   mov edx, OFFSET Cg
    call WriteString           
    call crlf
   mov dl,4
     mov dh,6
     call gotoxy
   mov edx, OFFSET Cy 
    call WriteString           
   call crlf
   
   mov dl,5
     mov dh,7
     call gotoxy
   mov edx, OFFSET Ci 
    call WriteString           
   call crlf
   mov dl,5
     mov dh,8
     call gotoxy
  mov edx, OFFSET Cj
    call WriteString           
   call crlf
  
  mov edx, OFFSET Ck 
    call WriteString           
   call crlf

    mov eax, Yellow 
     call SetTextColor
   mov edx, OFFSET Cz
    call WriteString           
   call crlf
     
    mov edx, OFFSET Cm
    call WriteString           
   call crlf

   mov edx, OFFSET Cn
    call WriteString           
    call crlf

   mov edx, OFFSET Cp 
    call WriteString           
   call crlf

   mov edx, OFFSET Co
    call WriteString           
   call crlf
  

    mov edx, OFFSET Chp 
    call readint           
   call crlf
   
    cmp al, 6
    je exit1

exit1:
    call clrscr
    ret
    


    ret
InstructionMenu ENDP

startgame PROC
    call InitialiseScreen
  call MovePlayer
    ret
startgame ENDP

LevelMenu PROC
     mov eax, red  
     call SetTextColor
    mov edx, OFFSET Cq
    call WriteString           
   call crlf

    mov edx, OFFSET Cr 
    call WriteString           
   call crlf

   mov edx, OFFSET Cw
    call WriteString           
    call crlf
   
   mov edx, OFFSET Ct 
    call WriteString           
   call crlf
   
   mov edx, OFFSET Cu 
    call WriteString           
   call crlf

  mov edx, OFFSET Cv
    call WriteString           
   call crlf
  
    mov eax, yellow
    call SetTextColor
  mov edx, OFFSET C11 
    call WriteString           
   call crlf

   mov edx, OFFSET C12
    call WriteString           
   call crlf
     
    mov edx, OFFSET C13
    call WriteString           
   call crlf

   mov edx, OFFSET C14
    call WriteString           
    call crlf
   
   mov edx, OFFSET C15 
    call WriteString           
   call crlf
   
   mov edx, OFFSET C16 
    call WriteString           
   call crlf
  
  mov edx, OFFSET C17
    call WriteString           
   call crlf
  
  mov edx, OFFSET C18
    call WriteString           
   call crlf

   mov edx, OFFSET C19
    call WriteString           
   call crlf

    mov edx, OFFSET C20
    call readint           
   call crlf

    
    cmp al,1
    je L1
    cmp al,2
    je L2
    cmp al,3
    je L3
    cmp al,6
je L6

    jmp levelMenu

L1:
	call clrscr
    mov levelinfo, 1
    jmp Exit1
L2:
	call clrscr
    mov levelinfo, 2
    jmp Exit1
L3:
	call clrscr
    mov levelinfo, 3
    jmp Exit1

L6:
	call clrscr
    call Exit1

   
Exit1:
    ret

LevelMenu ENDP




HighScoresMenu PROC
    call clrscr
     mov eax, red  
     call SetTextColor
     mov edx, OFFSET high1
    call WriteString           
    call crlf

   mov edx, OFFSET high2 
    call WriteString           
   call crlf
   
   mov edx, OFFSET high3 
    call WriteString           
   call crlf
  
  mov edx, OFFSET high4 
    call WriteString           
   call crlf
  
  mov edx, OFFSET high5 
    call WriteString           
   call crlf

    mov edx, OFFSET high6
    call WriteString           
    call crlf

    mov edx, OFFSET high7
    call WriteString  
   call crlf

      mov eax, yellow  
    call SetTextColor
   mov edx, OFFSET high8
    call WriteString           
   call crlf

      
mov ecx,10
    mov dh,12
    mov t,dh
    mov esi,offset filehandling_chain_ballsay
    loop6:
    push ecx
    call stats_chain_ballsay_maker
    pop ecx
    mov dh,t
    mov dl,40
    call gotoxy
    mov edx,OFFSET top5_stats_str
    call WriteString
    inc t
    add esi,15
    loop loop6


    mov eax, white    
    call SetTextColor
    mov edx, OFFSET high9
    call WriteString  
   call crlf

     mov edx, OFFSET high10
    call readint  
   call crlf

    cmp al,1
    je exit1
    call HighScoresMenu

exit1:
    call clrscr
    ret

HighScoresMenu ENDP   ;;;;;;;;;;;;;;;;;;;;;


DisplayGameOver PROC 
   call clrscr
 mov edx, OFFSET looseText1 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText2 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText3 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText4 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText5 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText6 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText7 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText8 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText9 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText0 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText10
    call WriteString           
    call crlf

    mov edx, OFFSET namePrompt
    call WriteString
    mov edx, OFFSET usernameBuffer
    call WriteString


    mov eax,score
    call Writedec
    mov eax,0 
    mov eax,score
    call Writedec

    mov eax, 5000
      call Delay
      exit


ret 
DisplayGameOver ENDP


DisplayYouWin PROC 
   call clrscr
 mov edx, OFFSET looseText11 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText12 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText13 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText14 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText15 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText16 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText17 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText18 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText19 
    call WriteString           
    call crlf
    mov edx, OFFSET looseText20
    call WriteString           
    call crlf
    mov edx, OFFSET looseText21 
    call WriteString           
    call crlf



        mov edx, OFFSET usernameBuffer
    call WriteString
     mov edx,OFFSET score
        call WriteString
    mov eax,0 
    mov eax,score
    call Writedec

    mov eax, 5000
      call Delay
      exit

ret 
DisplayYouWin ENDP








PowerUp2Effect PROC
	mov esi, [esp+8]
    mov ebx, [esp+20]
    cmp ebx, 3
	jle NoBackRemove
	mov ecx,2
    sub ebx,4
	L1:
    cmp ebx, 0
	jl NoBackRemove
	mov al, '9'
	mov [esi+ebx], al
	dec ebx
	loop L1

NoBackRemove:
    mov ebx, [esp+20]
    cmp bx, level3CurrentBalls
    jge retToBack
    mov ecx, 2
    L2:
    cmp bx, level3CurrentBalls
    jge retToBack
    mov al, '9'
	mov [esi+ebx], al
	inc ebx
	loop L2

retToBack:
	ret
PowerUp2Effect ENDP

Remove9FromString PROC
	mov esi, [esp+8]
    mov ecx, [esp+28]
    L1:
    mov al, [esi]
    cmp al, '9'
    je NextLoop
    inc esi
	loop L1
    jmp retToBack

NextLoop:
    push ecx
    dec ecx
	mov ebx, 1
    cmp ecx, 0
    je NextLoopEnd
    L2:
    mov al, [esi+ebx]
    mov [esi+ebx-1], al
    inc ebx
    loop L2
    NextLoopEnd:
    mov al, ' '
    mov [esi+ebx-1],al
    pop ecx
	mov edx, [esp+24]
    dec edx
    mov [esp+24],edx
    add score, 10
    loop L1
    jmp retToBack
    
retToBack:
	ret
Remove9FromString ENDP



CheckPowerUp2 PROC
mov esi, [esp+8]
mov ebx, [esp+20]
mov al, [esi+ebx]
cmp al, '6'
je itxPowerUp
cmp ebx, 3
jle retToBack
sub ebx,4
mov al, [esi+ebx]
cmp al, '6'
je itxPowerUp11
jmp retToBack

itxPowerUp11:
mov edx, [esp+24]
dec edx
mov [esp+24],edx
mov edx, [esp+20]
dec edx
mov [esp+20],edx
mov edx, [esp+28]
inc edx
mov [esp+28],edx

itxPowerUp:
    mov al, 1
    mov PowerUpFlag, al
    L2:
    mov eax, ebx
    inc eax
    cmp ax, level3CurrentBalls
    je outItxPowerUp
    mov al, [esi+ebx+1]
    mov [esi+ebx], al
    inc ebx
    jmp L2

outItxPowerUp:
    mov al,' '
    mov [esi+ebx], al
    dec level3CurrentBalls
    mov al, powerUp2temp
    add al, 10
	mov powerUp2temp, al
    mov ecx,[esp+28]
    dec ecx
	mov [esp+28],ecx
    jmp retToBack

retToBack:
	ret
CheckPowerUp2 ENDP

CheckPowerUp1 PROC
mov esi, [esp+8]
mov ebx, [esp+20]
mov al, [esi+ebx]
cmp al, '5'
je itxPowerUp
cmp ebx, 3
jle retToBack
sub ebx,4
mov al, [esi+ebx]
cmp al, '5'
je itxPowerUp11
jmp retToBack

itxPowerUp11:
mov edx, [esp+24]
dec edx
mov [esp+24],edx
mov edx, [esp+20]
dec edx
mov [esp+20],edx
mov edx, [esp+28]
inc edx
mov [esp+28],edx

itxPowerUp:
    L2:
    mov eax, ebx
    inc eax
    cmp ax, level2CurrentBalls
    je outItxPowerUp
    mov al, [esi+ebx+1]
    mov [esi+ebx], al
    inc ebx
    jmp L2

outItxPowerUp:
    mov al,' '
    mov [esi+ebx], al
    dec level2CurrentBalls
    mov eax, 300
	mov level2Speed, eax
    mov al, powerUp1temp
    add al, 10
	mov powerUp1temp, al
    mov ecx,[esp+28]
    dec ecx
	mov [esp+28],ecx
    jmp retToBack

retToBack:
	ret
CheckPowerUp1 ENDP

CheckBonusForFormingLongChain Proc
    cmp fireBalltemp, 1
    jne retToBack
	add score, 15

retToBack:
	ret
CheckBonusForFormingLongChain ENDP



RemoveBallLevel3 PROC
    mov edx,0
    movzx ecx,level3CurrentBalls
    mov ebx,1
    mov esi,offset level3Balls
    L1:
    mov al, [esi+ebx-1]
	cmp al," "
    je movToNext
    mov al,[esi+ebx]
    cmp al,[esi+ebx-1]
    jne checkCondition
    inc countforballsremove
    inc ebx
    loop L1
    checkCondition:
    cmp countforballsremove, 3
    jl copyArray
    pushad
    call CheckPowerUp2
    popad
    cmp PowerUpFlag, 1
	jne nextWork
    pushad
    call PowerUp2Effect
    popad
nextWork:
    mov al,0
	mov PowerUpFlag,al
    mov al,1
    mov countforballsremove,al
    inc ebx
    add score, 30
    loop L1
    jmp retToNext
    copyArray:
    push ecx
    movzx ecx, countforballsremove
    L2:
    mov al,[esi+ebx-1]
    mov [esi+edx],al
    inc edx
    loop L2
    mov al,1
    mov countforballsremove,al
    pop ecx
    inc ebx
    loop l1
    jmp retToNext

movToNext:
    inc ebx
    inc edx
	loop L1
    
retToNext:
    mov level3CurrentBalls,dx
    mov al," "
    mov ebx, lengthof level3Balls
    L3:
    cmp edx,ebx
    je retToBack
    mov [esi+edx],al
    inc edx
    jmp L3
    
retToBack:
    mov dx, level3CurrentBalls
    mov esi, offset level3Balls
    mov ecx, lengthof level3Balls
    pushad
	call Remove9FromString
	popad
    mov level3CurrentBalls,dx
	ret
RemoveBallLevel3 ENDP

RemoveBallLevel2 PROC
    mov edx,0
    movzx ecx,level2CurrentBalls
    mov ebx,1
    mov esi,offset level2Balls
    L1:
    mov al, [esi+ebx-1]
	cmp al," "
    je movToNext
    mov al,[esi+ebx]
    cmp al,[esi+ebx-1]
    jne checkCondition
    inc countforballsremove
    inc ebx
    loop L1
    checkCondition:
    cmp countforballsremove, 3
    jl copyArray
    pushad
    call CheckPowerUp1
    popad
    mov al,1
    mov countforballsremove,al
    inc ebx
    add score, 20
    loop L1
    jmp retToNext
    copyArray:
    push ecx
    movzx ecx, countforballsremove
    L2:
    mov al,[esi+ebx-1]
    mov [esi+edx],al
    inc edx
    loop L2
    mov al,1
    mov countforballsremove,al
    pop ecx
    inc ebx
    loop l1
    jmp retToNext

movToNext:
    inc ebx
    inc edx
	loop L1
    
retToNext:
    mov level2CurrentBalls,dx
    mov al," "
    mov ebx, lengthof level2Balls
    L3:
    cmp edx,ebx
    je retToBack
    mov [esi+edx],al
    inc edx
    jmp L3
    
retToBack:
	ret
RemoveBallLevel2 ENDP

RemoveBallLevel1 PROC
    mov edx,0
    movzx ecx,level1CurrentBalls
    mov ebx,1
    mov esi,offset level1Balls
    L1:
    mov al, [esi+ebx-1]
	cmp al," "
    je movToNext
    mov al,[esi+ebx]
    cmp al,[esi+ebx-1]
    jne checkCondition
    inc countforballsremove
    inc ebx
    loop L1
    checkCondition:
    cmp countforballsremove, 3
    jl copyArray
    mov al,1
    mov countforballsremove,al
    inc ebx
    add score, 10
    loop L1
    jmp retToNext
    copyArray:
    push ecx
    movzx ecx, countforballsremove
    L2:
    mov al,[esi+ebx-1]
    mov [esi+edx],al
    inc edx
    loop L2
    mov al,1
    mov countforballsremove,al
    pop ecx
    inc ebx
    loop l1
    jmp retToNext

movToNext:
    inc ebx
    inc edx
	loop L1
    
retToNext:
    mov level1CurrentBalls,dx
    mov al," "
    mov ebx, lengthof level1Balls
    L3:
    cmp edx,ebx
    je retToBack
    mov [esi+edx],al
    inc edx
    jmp L3
    
retToBack:
	ret
RemoveBallLevel1 ENDP


Level3BallsCollision PROC
    mov eax, collisionIndex
	mov esi, offset level3Balls
    mov ecx, lengthof level3Balls
    mov ebx,ecx 
    sub ecx,eax
    dec ecx  
    cmp CollisionKaTemp, 1
    je JugaduKaJugadu
    L1:
    mov al, [esi+ebx-2]
    mov [esi+ebx-1],al
    dec ebx
    loop L1
    JugaduKaJugadu:
    mov al,currentFire
    mov ebx,collisionIndex
    mov esi, offset level3Balls
    mov [esi+ebx],al     

    ret
Level3BallsCollision ENDP

Level2BallsCollision PROC
    mov eax, collisionIndex
	mov esi, offset level2Balls
    mov ecx, lengthof level2Balls
    mov ebx,ecx 
    sub ecx,eax
    dec ecx 
    cmp CollisionKaTemp, 1
    je JugaduKaJugadu
    L1:
    mov al, [esi+ebx-2]
    mov [esi+ebx-1],al
    dec ebx
    loop L1
JugaduKaJugadu:
    mov al,currentFire
    mov ebx,collisionIndex
    mov esi, offset level2Balls
    mov [esi+ebx],al     

    ret
Level2BallsCollision ENDP

Level1BallsCollision PROC
    mov eax, collisionIndex
	mov esi, offset level1Balls
    mov ecx, lengthof level1Balls
    mov ebx,ecx 
    sub ecx,eax
    dec ecx   
    cmp CollisionKaTemp, 1
    je JugaduKaJugadu
    L1:
    mov al, [esi+ebx-2]
    mov [esi+ebx-1],al
    dec ebx
    loop L1
    JugaduKaJugadu:
    mov al,currentFire
    mov ebx,collisionIndex
    mov esi, offset level1Balls
    mov [esi+ebx],al     

    ret
Level1BallsCollision ENDP

Level1BallsCollisionCheck PROC
	mov ebx, [esp+8]
    mov eax, [esp+12]
    cmp ebx, 9
    je CheckUpCollision
    cmp ebx,24
    je CheckDownCollision
    cmp eax,30
    je CheckLeftCollision
    jmp retToBack

CheckUpCollision:
    cmp eax, 57
    jne retToBack
    mov eax, 39
    mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckDownCollision:
	cmp eax, 57
	jne retToBack
    mov eax,108
	mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckLeftCollision:
	cmp ebx, 16
	jne retToBack
    mov eax, 73
	mov collisionIndex, eax
    jmp itsCollisionOrNot

itsCollisionOrNot:
    mov esi, collisionIndex
    mov al, level1Balls[esi]
    cmp al, " "
    jne itsCollision
    mov al, 1
    mov CollisionKaTemp, al
    mov al, level1Balls[esi+1]
	cmp al, " "
	jne itsCollision
	mov al, level1Balls[esi-1]
    cmp al, " "
	jne itsCollision
    jmp retToBack

itsCollision:
    call Level1BallsCollision
    inc level1CurrentBalls
    mov boolCollision, 1
    ;call Level1BallsPrint

retToBack:
	mov al, 0
	mov CollisionKaTemp, al
	ret
Level1BallsCollisionCheck ENDP

Level2BallsCollisionCheck PROC
	mov ebx, [esp+8]
    mov eax, [esp+12]
    cmp ebx, 7
    je CheckUpCollision1
    cmp ebx, 12
    je CheckUpCollision
    cmp ebx, 25
    je CheckDownCollision
    cmp eax,29
    je CheckLeftCollision
    cmp eax,72
    je CheckRightCollision
    jmp retToBack

CheckUpCollision1:
    cmp eax, 57
    jne retToBack
    mov eax, 38
    mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckUpCollision:
    cmp eax, 57
    jne retToBack
    mov eax, 183 
    mov collisionIndex, eax
    jmp itsCollisionOrNot


CheckDownCollision:
    cmp eax, 57
    jne retToBack
    mov eax, 114
    mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckLeftCollision:
	cmp ebx, 16
	jne retToBack
    mov eax, 151
	mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckRightCollision:
	cmp ebx, 16
	jne retToBack
    mov eax, 202
	mov collisionIndex, eax
    jmp itsCollisionOrNot

itsCollisionOrNot:
    mov esi, collisionIndex
    mov al, level2Balls[esi]
    cmp al, " "
    jne itsCollision
    mov al, 1
    mov CollisionKaTemp, al
    mov al, level2Balls[esi+1]
	cmp al, " "
	jne itsCollision
	mov al, level2Balls[esi-1]
    cmp al, " "
	jne itsCollision
    jmp retToBack

itsCollision:
    call Level2BallsCollision
    inc level2CurrentBalls
    mov boolCollision, 1
    ;call Level2BallsPrint

retToBack:
    mov al, 0
    mov CollisionKaTemp, al
	ret
Level2BallsCollisionCheck ENDP

Level3BallsCollisionCheck PROC
	mov ebx, [esp+8]
    mov eax, [esp+12]
    cmp ebx, 7
    je CheckUpCollision
    cmp ebx,24
    je CheckDownCollision
    cmp eax,25
    je CheckLeftCollision
    jmp retToBack

CheckUpCollision:
    cmp eax, 57
    jne retToBack
    mov eax, 114
    mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckDownCollision:
	cmp eax, 57
	jne retToBack
    mov eax,22
	mov collisionIndex, eax
    jmp itsCollisionOrNot

CheckLeftCollision:
	cmp ebx, 16
	jne retToBack
    mov eax, 127
	mov collisionIndex, eax
    jmp itsCollisionOrNot

itsCollisionOrNot:
    mov esi, collisionIndex
    mov al, level3Balls[esi]
    cmp al, " "
    jne itsCollision
    mov al, 1
    mov CollisionKaTemp, al
    mov al, level3Balls[esi+1]
	cmp al, " "
	jne itsCollision
	mov al, level3Balls[esi-1]
    cmp al, " "
	jne itsCollision
    jmp retToBack

itsCollision:
    call Level3BallsCollision
    inc level3CurrentBalls
    mov boolCollision, 1
    ;call Level3BallsPrint

retToBack:
    mov al, 0
    mov CollisionKaTemp, al
	ret
Level3BallsCollisionCheck ENDP



CheckForCollision PROC
	cmp levelInfo,1
	je Level1BallsCollision1
    
    cmp levelInfo,2
	je Level2BallsCollision1

	cmp levelInfo,3
	je Level3BallsCollision1

	jmp retToBack
   
Level1BallsCollision1:
	call Level1BallsCollisionCheck
    jmp retToBack

Level2BallsCollision1:
	call Level2BallsCollisionCheck
	jmp retToBack

Level3BallsCollision1:
	call Level3BallsCollisionCheck
	jmp retToBack


retToBack:
	ret
CheckForCollision ENDP

FireBall PROC
    ; Fire a projectile from the player's current face direction

    mov dl, xPos      ; Fire column starts at the player's X position
    mov dh, yPos      ; Fire row starts at the player's Y position

    mov fire_col, dl  ; Save the fire column position
    mov fire_row, dh  ; Save the fire row position

    mov al, direction
    cmp al, "w"
    je fire_up

    cmp al, "s"
    je fire_down

    cmp al, "a"
    je fire_left

    cmp al, "d"
    je fire_right

    jmp end_fire

fire_up:
    mov fire_row, 14         ; Move fire position upwards
    mov fire_col, 57         ; Center fire position
    mov xDir, 0
    mov yDir, -1
    jmp fire_loop

fire_down:
    mov fire_row, 18         ; Move fire position downwards
    mov fire_col, 57         ; Center fire position
    mov xDir, 0
    mov yDir, 1
    jmp fire_loop

fire_left:
    mov fire_col, 55         ; Move fire position leftwards
    mov fire_row, 16         ; Center fire position
    mov xDir, -1
    mov yDir, 0
    jmp fire_loop

fire_right:
    mov fire_col, 59         ; Move fire position rightwards
    mov fire_row, 16         ; Center fire position
    mov xDir, 1
    mov yDir, 0
    jmp fire_loop

fire_loop:
    ; Initialise fire position
    mov dl, fire_col
    mov dh, fire_row
    call GoToXY

    ; Loop to move the fireball in the current direction
    L1:
        movzx eax,dl
		movzx ebx,dh
		push eax
		push ebx
        call CheckForCollision
        pop ebx 
	    pop eax
        cmp boolCollision, 1
        je end_fire

        ; Ensure fire stays within the bounds of the emitter wall
        cmp dl, 20            ; Left wall boundary
        jle end_fire

        cmp dl, 96            ; Right wall boundary
        jge end_fire

        cmp dh, 5             ; Upper wall boundary
        jle end_fire

        cmp dh, 27            ; Lower wall boundary
        jge end_fire

        ; Print the fire symbol at the current position
        call CheckFireBallColor

        add dl, xDir
        add dh, yDir
        call Gotoxy

        mWrite "*"

        ; Continue moving fire in the current direction (recursive)
        mov eax, 50
        call Delay

        ; erase the fire before redrawing it
        call GoToXY
        mWrite " "
        

        jmp L1

    end_fire:
        mov boolCollision,0
        mov dx, 0
        call GoToXY

    ret
FireBall ENDP

decrement1life PROC
  dec lives
  call CheckForLives
  mov esi, offset level1Balls
  mov edi, offset level1BallStorage
  add esi,lengthof level1Balls
  dec esi

  L1:
     mov al, [esi]
     mov bl, " "
     mov [esi], bl
     mov [edi],al
     dec esi
     inc edi
     cmp [esi],bl
     jne L1
     mov level1CurrentBalls,0
     mov countforballsremove ,1
     call InitialiseScreen

ret
decrement1life ENDP

decrement2life PROC
  dec lives
  call CheckForLives
  mov esi, offset level2Balls
  mov edi, offset level2BallStorage
  add esi,lengthof level2Balls
  dec esi

  L1:
     mov al, [esi]
     mov bl, " "
     mov [esi], bl
     mov [edi],al
     dec esi
     inc edi
     cmp [esi],bl
     jne L1
     mov level2CurrentBalls,0
     mov countforballsremove ,1
     call InitialiseScreen

ret
decrement2life ENDP

decrement3life PROC
  dec lives
  call CheckForLives
  mov esi, offset level3Balls
  mov edi, offset level3BallStorage
  add esi,lengthof level3Balls
  dec esi

  L1:
     mov al, [esi]
     mov bl, " "
     mov [esi], bl
     mov [edi],al
     dec esi
     inc edi
     cmp [esi],bl
     jne L1
     mov level3CurrentBalls,0
     mov countforballsremove ,1
     call InitialiseScreen

ret
decrement3life ENDP

Level1BallsMovement PROC
	; Move the balls in the level 1 layout
    cmp level1CurrentBalls,148
	jge EndMovement

    mov esi, offset level1Balls
    movzx ecx, level1CurrentBalls
    cmp ecx,0
    je FillBall
    
    L2:
		mov al, [esi+ecx-1]
		mov [esi+ecx], al
		loop L2

    FillBall:
    mov eax, level1Speed
    call delay

    mov esi, offset level1BallStorage
    mov edi, offset level1Balls
    mov ecx, lengthof level1BallStorage
    dec ecx
    
    mov al, [esi]
	mov [edi], al
	
    L1:
    mov al, [esi+1]
	mov [esi], al
	inc esi
    loop L1

    mov al, " "
    mov [esi], al
    inc level1CurrentBalls
    
    call Level1BallsPrint
    call RemoveBallLevel1
    call UpdateScore

    jmp returnfromProc

    EndMovement:
       call decrement1life

returnfromProc:
	ret
Level1BallsMovement ENDP

Level2BallsMovement PROC
	; Move the balls in the level 2 layout
    cmp level2CurrentBalls, 207
	jge EndMovement

    mov esi, offset level2Balls
    movzx ecx, level2CurrentBalls
    cmp ecx,0
    je FillBall
    
    L2:
		mov al, [esi+ecx-1]
		mov [esi+ecx], al
		loop L2

    FillBall:
    cmp powerUp1temp, 0
    je PowerUp1Remove
    dec powerUp1temp
    jmp levelSpeedChange

	PowerUp1Remove:
    mov eax, 200
    mov level2Speed, eax

	levelSpeedChange:
    mov eax, level2Speed
    call delay

    mov esi, offset level2BallStorage
    mov edi, offset level2Balls
    mov ecx, lengthof level2BallStorage
    dec ecx
    
    mov al, [esi]
	mov [edi], al
	
    L1:
    mov al, [esi+1]
	mov [esi], al
	inc esi
    loop L1

    mov al, " "
    mov [esi], al
    inc level2CurrentBalls
    
    call Level2BallsPrint
    call RemoveBallLevel2
    call UpdateScore

    jmp returnfromProc

    EndMovement:
       call decrement2life

returnfromProc:
	ret
Level2BallsMovement ENDP

Level3BallsMovement PROC
	; Move the balls in the level 1 layout
    cmp level3CurrentBalls, 138
	jge EndMovement

    mov esi, offset level3Balls
    movzx ecx, level3CurrentBalls
    cmp ecx,0
    je FillBall
    
    L2:
		mov al, [esi+ecx-1]
		mov [esi+ecx], al
		loop L2

    FillBall:
    mov eax, level3Speed
    call delay

    mov esi, offset level3BallStorage
    mov edi, offset level3Balls
    mov ecx, lengthof level3BallStorage
    dec ecx
    
    mov al, [esi]
	mov [edi], al
	
    L1:
    mov al, [esi+1]
	mov [esi], al
	inc esi
    loop L1

    mov al, " "
    mov [esi], al
    inc level3CurrentBalls
    
    call Level3BallsPrint
    call RemoveBallLevel3
    call UpdateScore

    jmp returnfromProc

    EndMovement:
       call decrement3life

returnfromProc:
	ret
Level3BallsMovement ENDP


LevelsBallsMovement PROC
	cmp levelInfo,1
	je Level1BallsMovementCall
	cmp levelInfo,2
	je Level2BallsMovementCall
	cmp levelInfo,3
	je Level3BallsMovementCall
   
	jmp retToBack

Level1BallsMovementCall:
	call Level1BallsMovement
	jmp retToBack

Level2BallsMovementCall:
	call Level2BallsMovement
	jmp retToBack

Level3BallsMovementCall:
	call Level3BallsMovement
	jmp retToBack


retToBack:
	ret
LevelsBallsMovement ENDP


Level1BallsPrint PROC
	; Print the balls in the level 1 layout

	mov esi, offset level1Balls
    mov dh, 9
	mov dl, 96
	mov cx, 67
    cmp level1CurrentBalls, cx
    jge L1
    mov cx, level1CurrentBalls

    L1:
	call Gotoxy
	mov ebx, [esi]
    push ebx
	call BallColor
    pop ebx
	inc esi
	dec dl
	loop L1

	 mov esi, offset level1Balls
    mov dh, 10
	mov dl, 30
	mov cx, 15
    mov bx, level1CurrentBalls
    sub bx, 67
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L2
	mov cx, bx

	L2:
	call Gotoxy
	mov ebx, [esi+67]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dh
	loop L2

	 mov esi, offset level1Balls
    mov dh, 24
	mov dl, 31
	mov cx, 66
    mov bx, level1CurrentBalls
    sub bx, 82
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L3
	mov cx, bx

	L3:
	call Gotoxy
	mov ebx, [esi+82]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dl
	loop L3 

    
retToBack:	
	ret
Level1BallsPrint ENDP


Level2BallsPrint PROC
	; Print the balls in the level 2 layout

	mov esi, offset level2Balls
    mov dh, 7
	mov dl, 19
	mov cx, 68
    cmp level2CurrentBalls, cx
    jge L1
    mov cx, level2CurrentBalls

    L1:
	call Gotoxy
	mov ebx, [esi]
    push ebx
	call BallColor
    pop ebx
	inc esi
	inc dl
	loop L1

	

	 mov esi, offset level2Balls
    mov dh, 8
	mov dl, 86
	mov cx, 18
    mov bx, level2CurrentBalls
    sub bx, 68
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L2
	mov cx, bx

	L2:
	call Gotoxy
	mov ebx, [esi+68]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dh
	loop L2


	mov esi, offset level2Balls
    mov dh, 25
	mov dl, 85
	mov cx, 57
    mov bx, level2CurrentBalls
    sub bx, 86
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L3
	mov cx, bx

	L3:
	call Gotoxy
	mov ebx, [esi+86]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dl
	loop L3


	mov esi, offset level2Balls
    mov dh, 24
	mov dl, 29
	mov cx, 13
    mov bx, level2CurrentBalls
    sub bx, 143
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L4
	mov cx, bx

	L4:
	call Gotoxy
	mov ebx, [esi+143]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dh
	loop L4

	

	mov esi, offset level2Balls
    mov dh, 12
	mov dl, 30
	mov cx, 43
    mov bx, level2CurrentBalls
    sub bx, 156
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L5
	mov cx, bx

	L5:
	call Gotoxy
	mov ebx, [esi+156]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dl
	loop L5

	mov esi, offset level2Balls
    mov dh, 13
	mov dl, 72
	mov cx, 7
    mov bx, level2CurrentBalls
    sub bx, 199
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L6
	mov cx, bx

	L6:
	call Gotoxy
	mov ebx, [esi+199]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dh
	loop L6

	

	retToBack:
	ret
Level2BallsPrint ENDP


Level3BallsPrint PROC
	; Print the balls in the level 3 layout



	mov esi, offset level3Balls
    mov dh, 27
	mov dl, 28
	mov cx, 4
    cmp level3CurrentBalls, cx
    jge L1
    mov cx, level3CurrentBalls

    L1:
	call Gotoxy
	mov ebx, [esi]
    push ebx
	call BallColor
    pop ebx
	inc esi
	dec dh
	loop L1

   

	 mov esi, offset level3Balls
    mov dh, 24
	mov dl, 29
	mov cx, 59
    mov bx, level3CurrentBalls
    sub bx, 4
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L2
	mov cx, bx

	L2:
	call Gotoxy
	mov ebx, [esi+4]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dl
	loop L2

	
	 mov esi, offset level3Balls
    mov dh, 23
	mov dl, 87
	mov cx, 6
    mov bx, level3CurrentBalls
    sub bx, 63
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L3
	mov cx, bx

	L3:
	call Gotoxy
	mov ebx, [esi+63]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dh
	loop L3 

	mov esi, offset level3Balls
    mov dh, 12
	mov dl, 87
	mov cx, 6
    mov bx, level3CurrentBalls
    sub bx, 69
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L4
	mov cx, bx

	L4:
	call Gotoxy
	mov ebx, [esi+69]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dh
	loop L4

	mov esi, offset level3Balls
    mov dh, 7
	mov dl, 86
	mov cx, 40
    mov bx, level3CurrentBalls
    sub bx, 75
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L5
	mov cx, bx

	L5:
	call Gotoxy
	mov ebx, [esi+75]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dl
	loop L5

	mov esi, offset level3Balls
    mov dh, 10
	mov dl, 31
	mov cx, 7
    mov bx, level3CurrentBalls
    sub bx, 115
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L6
	mov cx, bx

	L6:
	call Gotoxy
	mov ebx, [esi+115]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dl
	loop L6

	mov esi, offset level3Balls
    mov dh, 11
	mov dl, 25
	mov cx, 9
    mov bx, level3CurrentBalls
    sub bx, 122
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L7
	mov cx, bx

	L7:
	call Gotoxy
	mov ebx, [esi+122]
	push ebx
	call BallColor
	pop ebx
	inc esi
	inc dh
	loop L7

	
	mov esi, offset level3Balls
    mov dh, 20
	mov dl, 25
	mov cx, 7
    mov bx, level3CurrentBalls
    sub bx, 131
	cmp bx, 0
	jle retToBack
	cmp bx, cx
	jge L8
	mov cx, bx

	L8:
	call Gotoxy
	mov ebx, [esi+131]
	push ebx
	call BallColor
	pop ebx
	inc esi
	dec dl
	loop L8


retToBack:	
	ret
Level3BallsPrint ENDP

BallColor PROC
	mov bl, [esp+4]
    cmp bl, "1"
	je blueColor
	cmp bl, "2"
	je greenColor
	cmp bl, "3"
	je redColor
	cmp bl, "4"
	je yellowColor
    cmp bl, "5"
    je magentaColor1
    cmp bl, "6"
	je magentaColor2
    mov al, " "
    jmp retToBack

blueColor:
	mov eax, Blue + (black * 16)
	call SetTextColor
    mov al, "*"
    jmp retToBack

greenColor:
	mov eax, Green + (black * 16)
	call SetTextColor
	mov al, "*"
	jmp retToBack

redColor:
	mov eax, Red + (black * 16)
	call SetTextColor
	mov al, "*"
	jmp retToBack

yellowColor:
	mov eax, Yellow + (black * 16)
	call SetTextColor
	mov al, "*"
	jmp retToBack

MagentaColor1:
	mov eax, Magenta + (black * 16)
	call SetTextColor
	mov al, "$"
	jmp retToBack

MagentaColor2:
	mov eax, Magenta + (black * 16)
	call SetTextColor
	mov al, "#"
	jmp retToBack

retToBack:
    call WriteChar
	ret
BallColor ENDP

UpdateScore PROC
	; Update the player's score
	mov eax, blue + (gray * 64)
	call SetTextColor
	mov dl,19
	mov dh,2
	call Gotoxy
	mWrite <"Score: ">
	mov eax, score
	call WriteDec
    ret
UpdateScore ENDP

DrawWall PROC
	call clrscr
	mov eax, blue + (gray * 64)
	call SetTextColor

    mov dl,19
	mov dh,2
	call Gotoxy
	mWrite <"Score: ">
	mov eax, score
	call WriteDec

	mov dl,90
	mov dh,2
	call Gotoxy
	mWrite <"Lives: ">
	mov al, lives
	call WriteDec

	mov dl,55
	mov dh,2
	call Gotoxy

	mWrite "LEVEL " 
	mov al, levelInfo
	call WriteDec

	mov dl, 19
	mov dh, 4
	call Gotoxy

	mov al, levelInfo
	cmp al,1
	je itsLevel1
     cmp al,2
	je itsLevel2
    cmp al,3
	je itsLevel3
	jmp retToBack

	itsLevel1:
	mov esi, offset walls1
	jmp start_draw
    itsLevel2:
	mov esi, offset walls2
    jmp start_draw
    itsLevel3:
	mov esi, offset walls3
    jmp start_draw


	start_draw:
	mov counter1, 50
	mov counter2, 80
	movzx ecx, counter1
	printcolumn:
		mov counter1, cl
		movzx ecx, counter2
		printrow:
			mov eax, [esi]
			call WriteChar
            
			inc esi
		loop printrow
		
        dec counter1
		movzx ecx, counter1

		mov dl, 19
		inc dh
		call Gotoxy
	loop printcolumn

retToBack:
	ret
DrawWall ENDP

PrintPlayer PROC
    mov eax, brown + (black * 16)
    call SetTextColor

    mov al, direction
    cmp al, "w"
    je print_up

    cmp al, "s"
    je print_down

    cmp al, "a"
    je print_left

    cmp al, "d"
    je print_right
    ret

    print_up:
        mov esi, offset player_up
        jmp print

    print_down:
        mov esi, offset player_down
        jmp print

    print_left:
        mov esi, offset player_left
        jmp print

    print_right:
        mov esi, offset player_right
        jmp print

    print:
    mov dl, xPos
    mov dh, yPos
    call GoToXY

    mov counter1, 3
	mov counter2, 4
	movzx ecx, counter1
	printcolumn:
		mov counter1, cl
		movzx ecx, counter2
		printrow:
			mov eax, [esi]
			call WriteChar
            
			inc esi
		loop printrow

		movzx ecx, counter1

		mov dl, xPos
		inc dh
		call Gotoxy
	loop printcolumn
    
ret
PrintPlayer ENDP

RandomFire Proc
    call Randomize
    cmp levelInfo,1
    je itsLevel1Shoot
    cmp levelInfo,2
    je itsLevel2Shoot
    cmp levelInfo,3
    jge itsLevel345Shoot

itsLevel1Shoot:
    mov eax, '2'
    jmp next
itsLevel2Shoot:
    mov eax, '3'
    jmp next
itsLevel345Shoot:
    mov eax, '4'
    jmp next

next:                    
    sub eax, '1'                    
    inc eax                       
    call RandomRange              
    add eax, '1' 
    mov esi, offset currentFire                 
    mov [esi], al            
	ret
RandomFire EndP

CheckFireBallColor proc
	mov bl, currentFire
    cmp bl, "1"
	je blueColor
	cmp bl, "2"
	je greenColor
	cmp bl, "3"
	je redColor
	cmp bl, "4"
	je yellowColor

blueColor:
	mov eax, Blue + (black * 16)
	call SetTextColor
    jmp retToBack

greenColor:
	mov eax, Green + (black * 16)
	call SetTextColor
	jmp retToBack

redColor:
	mov eax, Red + (black * 16)
	call SetTextColor
	jmp retToBack

yellowColor:
	mov eax, Yellow + (black * 16)
	call SetTextColor
	jmp retToBack

retToBack:
    ret
CheckFireBallColor endp

MovePlayer PROC
    mov dx, 0
    call GoToXY

    checkInput:
    call CheckForNextLevel
    call CheckFireBallColor
    mov dl, 58
    mov dh, 15
    call gotoxy
    mov al, "*"
    call writeChar

    call LevelsBallsMovement

    mov eax, 5
    call Delay

    ; Check for key press
    mov eax, 0
    call ReadKey
    mov inputChar, al

    cmp inputChar, VK_SPACE
    je shoot
	
	cmp inputChar, VK_ESCAPE
	je DisplayGameOverCall

   ; cmp inputChar, "p"
   ; je paused

    cmp inputChar, "w"
    je move

    cmp inputChar, "a"
    je move

    cmp inputChar, "s"
    je move

    cmp inputChar, "d"
    je move

    ; if character is invalid, check for a new keypress
    jmp checkInput

    move:
        mov al, inputChar
        mov direction, al
        jmp chosen

    paused:
       call PauseMenu
       jmp chosen
        
    shoot:
        call FireBall
        call RandomFire

    chosen:
        call PrintPlayer
        call MovePlayer

	DisplayGameOverCall:
		call DisplayGameOver

    ret
MovePlayer ENDP

CheckEmptyStorage PROC
    cmp  levelInfo , 1
      je CheckEmpty1
    cmp  levelInfo , 2
      je CheckEmpty2
    cmp  levelInfo , 3
	  je CheckEmpty3
	
       jmp retToBack

CheckEmpty1:
        mov esi, offset level1BallStorage
        mov ecx, lengthof level1BallStorage
        jmp Check
CheckEmpty2:
		mov esi,offset level2BallStorage
		mov ecx, lengthof level2BallStorage
		jmp Check
CheckEmpty3:
		mov esi, offset level3BallStorage
		mov ecx, lengthof level3BallStorage
		jmp Check

Check:
       L1:
       mov al,[esi]
       cmp al," "
       jne NotEmpty
       inc esi
	   loop L1
        mov isempty,1
        jmp retToBack
       
NotEmpty:
	   mov isempty,0
	   jmp retToBack

retToBack:
       ret
CheckEmptyStorage ENDP

CheckEmptyLevel PROC
    cmp  levelInfo , 1
      je CheckEmpty1
    cmp  levelInfo , 2
      je CheckEmpty2
    cmp  levelInfo , 3
	  je CheckEmpty3
	
       jmp retToBack

CheckEmpty1:
        mov esi, offset level1Balls
        mov ecx, lengthof level1Balls
        jmp Check
CheckEmpty2:
		mov esi,offset level2Balls
		mov ecx, lengthof level2Balls
		jmp Check
CheckEmpty3:
		mov esi,offset level3Balls
		mov ecx, lengthof level3Balls
		jmp Check

Check:
       L1:
       mov al,[esi]
       cmp al," "
       jne NotEmpty
       inc esi
	   loop L1

       call CheckEmptyStorage
       jmp retToBack
NotEmpty:
	   mov isempty,0
	   jmp retToBack
retToBack:
    ret 
CheckEmptylevel ENDP

CheckForNextLevel PROC
	call CheckEmptyLevel
	cmp isempty,1
	je NextLevel
	jmp retToBack

NextLevel:
	inc levelInfo
    cmp levelInfo, 4
    je DisplayYouWinCall
	call InitialiseScreen
	call MovePlayer
	jmp retToBack

DisplayYouWinCall:
	call DisplayYouWin
	jmp retToBack

retToBack:
	ret
CheckForNextLevel ENDP

CheckForLives Proc
	cmp lives, 0
	je EndGameCall
    jmp retToBack

EndGameCall:
	call EndGame

retToBack:
	ret
CheckForLives ENDP

EndGame PROC
	call DisplayGameOver
	ret
EndGame ENDP

InitialiseScreen PROC
    call DrawWall

    retToBack:
    call PrintPlayer
    
    ret
InitialiseScreen ENDP

main PROC
    mov eax, blue + (gray * 64)
	call SetTextColor
    mov eax, SND_FILENAME  ;; pszSound is a file name
    or eax, SND_LOOP       ;; Play in a loop
    or eax, SND_ASYNC      ;; Play in the background
    invoke PlaySound, addr file, 0, eax 
    
    call MakeHighScoreFile
    call ReadHighScoreFile
	 call WelcomeMessage

    exit
main ENDP

stats_chain_ballsay_maker PROC

        mov al, [esi]
        mov top5_stats_str[0], al
        mov al, [esi + 1]
        mov top5_stats_str[1], al
        mov al, [esi + 2]
        mov top5_stats_str[2], al
        mov al, [esi + 3]
        mov top5_stats_str[3], al
        mov al, [esi + 4]
        mov top5_stats_str[4], al
        mov al, [esi + 5]
        mov top5_stats_str[5], al
        mov al, [esi + 6]
        mov top5_stats_str[6], al
        mov al, [esi + 7]
        mov top5_stats_str[7], al
        mov al, [esi + 8]
        mov top5_stats_str[8], al
        mov al, [esi + 9]
        mov top5_stats_str[9], al
        mov al, ' '
        mov top5_stats_str[10], al
        mov al, [esi + 10]
        mov top5_stats_str[11], al
        mov al, [esi + 11]
        mov top5_stats_str[12], al
        mov al, [esi + 12]
        mov top5_stats_str[13], al
        mov al, [esi + 13]
        mov top5_stats_str[14], al
        mov al, ' '
        mov top5_stats_str[15], al
        mov al, [esi+14]
        mov top5_stats_str[16], al

        mov ecx,15
        mov ebp,0
    spacer_loop:
        cmp top5_stats_str[ebp],0
        jne spacer_loop_cont

        mov top5_stats_str[ebp],' '

        spacer_loop_cont:
        inc ebp
        LOOP spacer_loop

        mov top5_stats_str[17],0

ret
stats_chain_ballsay_maker ENDP

MakeHighScoreFile PROC

    mov ebx,GENERIC_READ
    OR ebx,GENERIC_WRITE
    invoke CreateFile ,offset highscores_file_name,ebx,0,NULL,OPEN_ALWAYS,FILE_ATTRIBUTE_NORMAL,highscores_file_handle
    mov highscores_file_handle,eax
    mov eax,highscores_file_handle
    call closefile

    mov edx,OFFSET highscores_file_name
    call OpenInputFile
    mov highscores_file_handle,eax

    call WriteWindowsMsg
ret
MakeHighScoreFile ENDP

ReadHighScoreFile PROC

    mov  eax,highscores_file_handle
    mov  edx,offset filehandling_chain_ballsay
    mov  ecx,lengthof filehandling_chain_ballsay
    call readfromfile

    mov eax,highscores_file_handle
    call closefile

ret
ReadHighScoreFile ENDP

WriteHighScoreFile PROC

      mov  edx,OFFSET highscores_file_name
      call CreateOutputFile
      mov  highscores_file_handle,eax

    mov esi,offset filehandling_chain_ballsay
    mov ecx,10
    mov t_index,0
    placer_loop:
        mov dl,'-'
        cmp [esi],dl
        je place_here

        mov t_filehandling_score,0
        movzx eax,byte ptr[esi+10]
        sub eax,48
        imul eax,1000
        add t_filehandling_score,eax
        movzx eax,byte ptr[esi+11]
        sub eax,48
        imul eax,100
        add t_filehandling_score,eax
        movzx eax,byte ptr[esi+12]
        sub eax,48
        imul eax,10
        add t_filehandling_score,eax
        movzx eax,byte ptr[esi+13]
        sub eax,48
        add t_filehandling_score,eax

        mov eax,score
        cmp t_filehandling_score,eax
        jbe place_here

        add esi,15
        inc t_index
    LOOP placer_loop

    
    mov eax,highscores_file_handle
    call closefile
    ret


    place_here:
        mov al,[esi]
        mov t_filehandling_chain_ballsay2[0],al
        mov al,[esi+1]
        mov t_filehandling_chain_ballsay2[1],al
        mov al,[esi+2]
        mov t_filehandling_chain_ballsay2[2],al
        mov al,[esi+3]
        mov t_filehandling_chain_ballsay2[3],al
        mov al,[esi+4]
        mov t_filehandling_chain_ballsay2[4],al
        mov al,[esi+5]
        mov t_filehandling_chain_ballsay2[5],al
        mov al,[esi+6]
        mov t_filehandling_chain_ballsay2[6],al
        mov al,[esi+7]
        mov t_filehandling_chain_ballsay2[7],al
        mov al,[esi+8]
        mov t_filehandling_chain_ballsay2[8],al
        mov al,[esi+9]
        mov t_filehandling_chain_ballsay2[9],al
        mov al,[esi+10]
        mov t_filehandling_chain_ballsay2[10],al
        mov al,[esi+11]
        mov t_filehandling_chain_ballsay2[11],al
        mov al,[esi+12]
        mov t_filehandling_chain_ballsay2[12],al
        mov al,[esi+13]
        mov t_filehandling_chain_ballsay2[13],al
        mov al,[esi+14]
        mov t_filehandling_chain_ballsay2[14],al


        mov al,player_name[0]
        mov byte ptr [esi],al
        mov al,player_name[1]
        mov byte ptr [esi+1],al
        mov al,player_name[2]
        mov byte ptr [esi+2],al
        mov al,player_name[3]
        mov byte ptr [esi+3],al
        mov al,player_name[4]
        mov byte ptr [esi+4],al
        mov al,player_name[5]
        mov byte ptr [esi+5],al
        mov al,player_name[6]
        mov byte ptr [esi+6],al
        mov al,player_name[7]
        mov byte ptr [esi+7],al
        mov al,player_name[8]
        mov byte ptr [esi+8],al
        mov al,player_name[9]
        mov byte ptr [esi+9],al
        mov eax,score
        mov cl,'0'
        mov edx,0
        mov ebx,0
        mov bl,10
        div ebx
        add cl,dl
        mov byte ptr [esi+13],cl
        mov cl,'0'
        mov edx,0
        mov ebx,0
        mov bl,10
        div ebx
        add cl,dl
        mov byte ptr [esi+12],cl
        mov cl,'0'
        mov edx,0
        mov ebx,0
        mov bl,10
        div ebx
        add cl,dl
        mov byte ptr [esi+11],cl
        mov cl,'0'
        add cl,al
        mov byte ptr [esi+10],cl
        mov cl,'0'
        add cl,levelInfo
        mov byte ptr [esi+14],cl

        add esi,15

        mov ecx,10
        sub ecx,t_index
        dec ecx
        swapper_loop:
            mov al,[esi]
            mov t_filehandling_chain_ballsay[0],al
            mov al,[esi+1]
            mov t_filehandling_chain_ballsay[1],al
            mov al,[esi+2]
            mov t_filehandling_chain_ballsay[2],al
            mov al,[esi+3]
            mov t_filehandling_chain_ballsay[3],al
            mov al,[esi+4]
            mov t_filehandling_chain_ballsay[4],al
            mov al,[esi+5]
            mov t_filehandling_chain_ballsay[5],al
            mov al,[esi+6]
            mov t_filehandling_chain_ballsay[6],al
            mov al,[esi+7]
            mov t_filehandling_chain_ballsay[7],al
            mov al,[esi+8]
            mov t_filehandling_chain_ballsay[8],al
            mov al,[esi+9]
            mov t_filehandling_chain_ballsay[9],al
            mov al,[esi+10]
            mov t_filehandling_chain_ballsay[10],al
            mov al,[esi+11]
            mov t_filehandling_chain_ballsay[11],al
            mov al,[esi+12]
            mov t_filehandling_chain_ballsay[12],al
            mov al,[esi+13]
            mov t_filehandling_chain_ballsay[13],al
            mov al,[esi+14]
            mov t_filehandling_chain_ballsay[14],al
            
            mov al, t_filehandling_chain_ballsay2[0]
            mov [esi], al
            mov al, t_filehandling_chain_ballsay2[1]
            mov [esi + 1], al
            mov al, t_filehandling_chain_ballsay2[2]
            mov [esi + 2], al
            mov al, t_filehandling_chain_ballsay2[3]
            mov [esi + 3], al
            mov al, t_filehandling_chain_ballsay2[4]
            mov [esi + 4], al
            mov al, t_filehandling_chain_ballsay2[5]
            mov [esi + 5], al
            mov al, t_filehandling_chain_ballsay2[6]
            mov [esi + 6], al
            mov al, t_filehandling_chain_ballsay2[7]
            mov [esi + 7], al
            mov al, t_filehandling_chain_ballsay2[8]
            mov [esi + 8], al
            mov al, t_filehandling_chain_ballsay2[9]
            mov [esi + 9], al
            mov al, t_filehandling_chain_ballsay2[10]
            mov [esi + 10], al
            mov al, t_filehandling_chain_ballsay2[11]
            mov [esi + 11], al
            mov al, t_filehandling_chain_ballsay2[12]
            mov [esi + 12], al
            mov al, t_filehandling_chain_ballsay2[13]
            mov [esi + 13], al
            mov al, t_filehandling_chain_ballsay2[14]
            mov [esi + 14], al

            mov al, t_filehandling_chain_ballsay[0]
            mov t_filehandling_chain_ballsay2[0], al

            mov al, t_filehandling_chain_ballsay[1]
            mov t_filehandling_chain_ballsay2[1], al

            mov al, t_filehandling_chain_ballsay[2]
            mov t_filehandling_chain_ballsay2[2], al

            mov al, t_filehandling_chain_ballsay[3]
            mov t_filehandling_chain_ballsay2[3], al

            mov al, t_filehandling_chain_ballsay[4]
            mov t_filehandling_chain_ballsay2[4], al

            mov al, t_filehandling_chain_ballsay[5]
            mov t_filehandling_chain_ballsay2[5], al

            mov al, t_filehandling_chain_ballsay[6]
            mov t_filehandling_chain_ballsay2[6], al

            mov al, t_filehandling_chain_ballsay[7]
            mov t_filehandling_chain_ballsay2[7], al

            mov al, t_filehandling_chain_ballsay[8]
            mov t_filehandling_chain_ballsay2[8], al

            mov al, t_filehandling_chain_ballsay[9]
            mov t_filehandling_chain_ballsay2[9], al

            mov al, t_filehandling_chain_ballsay[10]
            mov t_filehandling_chain_ballsay2[10], al

            mov al, t_filehandling_chain_ballsay[11]
            mov t_filehandling_chain_ballsay2[11], al

            mov al, t_filehandling_chain_ballsay[12]
            mov t_filehandling_chain_ballsay2[12], al

            mov al, t_filehandling_chain_ballsay[13]
            mov t_filehandling_chain_ballsay2[13], al

            mov al, t_filehandling_chain_ballsay[14]
            mov t_filehandling_chain_ballsay2[14], al

            add esi,15
        dec ecx
        cmp ecx,0
        jne swapper_loop
        

    mov  eax,highscores_file_handle
    mov  edx,offset filehandling_chain_ballsay
    mov  ecx,lengthof filehandling_chain_ballsay
    call writetoFile

    mov eax,highscores_file_handle
    call closefile

ret
WriteHighScoreFile ENDP

END main