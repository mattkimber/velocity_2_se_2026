DECLARE SUB UpdateSpeedometer ()
DECLARE FUNCTION Asm$ (opcode$)
DECLARE SUB Blit ()
DECLARE SUB LoadAsmRoutines ()
DECLARE FUNCTION LoadAsmRoutine$ (FileName$)
DECLARE SUB LoadTrackTiles ()
DECLARE SUB PrintMenuOptions ()
DECLARE SUB PrintMenuDetails ()
DECLARE SUB PrintNums2 (XOffset AS INTEGER, YOffset AS INTEGER, TempString2 AS STRING)
DECLARE FUNCTION Time2DP! ()
DECLARE SUB PrintNums (XOffset AS INTEGER, YOffset AS INTEGER, Number AS SINGLE, UsePercent AS INTEGER)
DECLARE SUB LoadFENums ()
DECLARE SUB Progress ()
DECLARE SUB RandomTrack ()
DECLARE SUB GetNoOfTracks ()
DECLARE SUB CreateMessages ()
DECLARE SUB LoadTrackSmall ()
DECLARE SUB Explosion ()
DECLARE SUB StartLights ()
DECLARE FUNCTION PCSpdMax ()
DECLARE FUNCTION PCSpdMaxDam ()
DECLARE SUB SmallReset ()
DECLARE SUB RecordTimes ()
DECLARE SUB GetFamilyName ()
DECLARE SUB MainMenu ()
DECLARE SUB MakeSkid ()
DECLARE SUB RunGame ()
DECLARE SUB LoadCar ()
DECLARE SUB CarMenu ()
DECLARE SUB CarData ()
DECLARE SUB TitleScreen ()
DECLARE SUB CT (Text$, Row!)
DECLARE SUB UseInput ()
DECLARE SUB PrintDash ()
DECLARE SUB DrawVehicle ()
DECLARE SUB CheckSurface ()
DECLARE SUB ReadTrackData ()
DECLARE SUB MovePlayer ()
DECLARE SUB GetKey ()
DECLARE SUB DrawTrack ()
DECLARE SUB DrawBorder ()
DECLARE SUB InitScreen ()
DECLARE SUB PauseMe (SecondsToPause AS DOUBLE)
DECLARE SUB ResetVariables ()


CLEAR

CONST ScaleFactor = 5
CONST BorderColour = 0
CONST SpeedLimit = 14
CONST Pi = 3.14159265358979#

DIM SHARED TileTranslationMap(58, 3, 3) AS INTEGER
DIM SHARED TileSize AS INTEGER

TileSize = ((15 * 15) \ 2) + 3

DIM SHARED paletteData(255, 2) AS INTEGER
DIM SHARED BackBuffer(0 TO 31999) AS INTEGER

DIM SHARED TrackRoutine AS STRING
DIM SHARED BlitRoutine AS STRING
DIM SHARED CarRoutine AS STRING
DIM SHARED ShadowRoutine AS STRING

DIM SHARED NoOfTracks AS LONG

DIM SHARED Weather AS INTEGER

DIM SHARED ExplodeLength
DIM SHARED CurrentSurface AS INTEGER

DIM SHARED cx AS INTEGER
DIM SHARED cy AS INTEGER
DIM SHARED cz AS INTEGER

DIM SHARED TfName$

DIM SHARED CarColour AS INTEGER

DIM SHARED a AS SINGLE
DIM SHARED B AS SINGLE
DIM SHARED c AS SINGLE
DIM SHARED e AS SINGLE

DIM SHARED SoundOn AS INTEGER

DIM SHARED JoystickOn AS INTEGER
DIM SHARED JoystickCentre(1) AS INTEGER
DIM SHARED JoystickPresent AS INTEGER

DIM SHARED Beginner AS INTEGER

DIM SHARED Time!
DIM SHARED i AS INTEGER
DIM SHARED j AS INTEGER

DIM CarSize AS INTEGER
CarSize = ((20 * 20) \ 2) + 2
DIM SHARED Car0(CarSize) AS INTEGER
DIM SHARED Car45(CarSize) AS INTEGER
DIM SHARED Car90(CarSize) AS INTEGER
DIM SHARED Car135(CarSize) AS INTEGER
DIM SHARED Car180(CarSize) AS INTEGER
DIM SHARED Car225(CarSize) AS INTEGER
DIM SHARED Car270(CarSize) AS INTEGER
DIM SHARED Car315(CarSize) AS INTEGER

REDIM SHARED Picture(1) AS INTEGER

DIM SHARED TrackFileName AS STRING

'Track Tiles
DIM SHARED Checkpoints(10, 2) AS INTEGER
DIM SHARED Start(1) AS INTEGER
DIM SHARED Finish(1) AS INTEGER

DIM SHARED tile(TileSize) AS INTEGER

DIM SHARED TileBlockA(TileSize, 250) AS INTEGER
DIM SHARED TileBlockB(TileSize, 417 - 250) AS INTEGER

'****************
DIM SHARED PlayersBackup AS INTEGER

DIM SHARED Map(80 * 80) AS INTEGER
DIM SHARED MapName AS STRING
DIM SHARED Fps AS SINGLE
DIM SHARED d AS INTEGER
DIM SHARED TimeTaken AS SINGLE
DIM SHARED StartTime AS SINGLE
DIM SHARED Damage AS SINGLE
DIM SHARED Temp AS INTEGER
DIM SHARED TempString$
DIM SHARED GetKeys$
DIM SHARED TC AS DOUBLE
DIM SHARED Track(80, 80) AS INTEGER
DIM SHARED x AS INTEGER
DIM SHARED y AS INTEGER
DIM SHARED X2 AS INTEGER
DIM SHARED Y2 AS INTEGER

DIM SHARED X3 AS INTEGER
DIM SHARED Y3 AS INTEGER

DIM SHARED XAccel AS INTEGER
DIM SHARED YAccel AS INTEGER

DIM SHARED Speed AS SINGLE
DIM SHARED OldSpeed AS SINGLE

DIM SHARED Angle AS INTEGER
DIM SHARED Crash AS INTEGER
DIM SHARED Car AS INTEGER
DIM SHARED Invincible AS INTEGER
DIM SHARED TurnDecay AS SINGLE
DIM SHARED PreviousAngle AS INTEGER
DIM SHARED InSkid AS INTEGER
DIM SHARED SkidCheck AS DOUBLE
DIM SHARED SkidX AS SINGLE
DIM SHARED SkidY AS SINGLE
DIM SHARED CarName AS STRING
DIM SHARED Bounce AS INTEGER
DIM SHARED StoredX AS INTEGER
DIM SHARED StoredY AS INTEGER

DIM SHARED Message AS STRING

DIM SHARED TempX AS INTEGER
DIM SHARED TempY AS INTEGER

DIM SHARED SkidThreshold AS SINGLE
DIM SHARED SkidSize AS INTEGER
DIM SHARED SkidDecay AS SINGLE
DIM SHARED MaxSpeed AS INTEGER
DIM SHARED GrassSpeed AS INTEGER
DIM SHARED Acceleration AS SINGLE
DIM SHARED Braking AS SINGLE
DIM SHARED SpeedometerColour AS INTEGER
DIM SHARED CarFile AS STRING

DIM SHARED family AS INTEGER
DIM SHARED Model AS INTEGER
DIM SHARED FamilyName AS STRING
DIM SHARED PlayerName AS STRING

REDIM SHARED Points(1) AS INTEGER
REDIM SHARED PlayerTime(0) AS SINGLE
REDIM SHARED PlayerCar(0) AS INTEGER
DIM SHARED Players AS INTEGER
DIM SHARED GameModeName AS STRING
DIM SHARED GameMode AS INTEGER
DIM SHARED Played AS INTEGER
DIM SHARED InProgress AS INTEGER

DIM SHARED EditFile AS STRING
DIM SHARED TargetTime AS INTEGER

DIM SHARED Who$
DIM SHARED TheirCarFamily$
DIM SHARED TheirCar$
DIM SHARED TheirTime$
DIM SHARED Beaten AS INTEGER
DIM SHARED Skip AS INTEGER

DIM SHARED SlowName AS STRING
DIM SHARED OnRoad AS INTEGER

DIM SHARED SpriteJump AS INTEGER
DIM SHARED JumpDecay AS INTEGER

RANDOMIZE TIMER

SCREEN 9
CLS

CT "Please wait... initialising program", 12

LoadAsmRoutines
LoadTrackTiles


tOffs% = VARPTR(TileTranslationMap(0, 0, 0))
tbAOffs% = VARPTR(TileBlockA(0, 0))
tbBOffs% = VARPTR(TileBlockB(0, 0))
bbOffs% = VARPTR(BackBuffer(0))

IF (tOffs% AND 1) THEN PRINT "Tile tx map is not aligned!": SLEEP
IF (tbAOffs% AND 1) THEN PRINT "Tile block A is not aligned!": SLEEP
IF (tbBOffs% AND 1) THEN PRINT "Tile block B is not aligned!": SLEEP
IF (bbOffs% AND 3) THEN PRINT "Back buffer is not aligned!": SLEEP


GetNoOfTracks
Traffic = 0
GameModeName = "Practice"
GameMode = 1
TargetTime = 999
TimeTaken = 999.99
PlayerName = "Player 1"
TrackFileName = "Track1"
CarName = "M5"
Car = 11
family = 1
Model = 1
FamilyName = "Sports car"
MapDiff = 0
MapName = "Map and position marker"
Players = 1
SpriteJump = 0
Weather = 1


LoadFENums
MainMenu



END

FUNCTION Asm$ (opcode$)
    out$ = ""
    FOR i = 1 TO LEN(opcode$) STEP 2
        out$ = out$ + CHR$(VAL("&H" + MID$(opcode$, i, 2)))
    NEXT i

    Asm$ = out$

END FUNCTION

SUB Blit
    bbOffs% = VARPTR(BackBuffer(0))
    bbSegm% = VARSEG(BackBuffer(0))

    DEF SEG = VARSEG(BlitRoutine)
               
    CALL ABSOLUTE(BYVAL bbSegm%, BYVAL bbOffs%, SADD(BlitRoutine))

END SUB

SUB CarData
CarColour = 5
' Default
SpeedometerColour = 24


SELECT CASE Car
CASE 11
CarName = "M5"
MaxSpeed = 30
GrassSpeed = 15
Acceleration = 2
Braking = 2.5
SkidThreshold = 13
SkidSize = 3
SkidDecay = 2
CarFile = "Sal"
CarColour = 4
SpeedometerColour = 40

CASE 12
CarName = "Virage"
MaxSpeed = 33
GrassSpeed = 12
Acceleration = 3
Braking = 3.4
SkidThreshold = 17
SkidSize = 2.5
SkidDecay = 2
CarFile = "Sal"
CarColour = 7
SpeedometerColour = 110


CASE 13
CarName = "Capri 3.0S"
MaxSpeed = 26
GrassSpeed = 22
Acceleration = 1.6
Braking = 1.1
SkidThreshold = 11
SkidSize = 3.6
SkidDecay = 1.7
CarFile = "Sal"
CarColour = 2

CASE 14
CarName = "XJS"
MaxSpeed = 29
GrassSpeed = 13
Acceleration = 1.8
Braking = 1.6
SkidThreshold = 22
SkidSize = 1
SkidDecay = 2.7
CarFile = "Sal"
CarColour = 1
SpeedometerColour = 104


CASE 15
CarName = "Charger SE"
MaxSpeed = 34
GrassSpeed = 24
Acceleration = 4
Braking = 1.6
SkidThreshold = 10
SkidSize = 4
SkidDecay = 1.6
CarFile = "Sal"
CarColour = 6
SpeedometerColour = 135


CASE 16
CarName = "Cosworth"
MaxSpeed = 29
GrassSpeed = 27
Acceleration = 5
Braking = 1.7
SkidThreshold = 12
SkidSize = 5
SkidDecay = 2
CarFile = "Sal"
CarColour = 7

CASE 21
CarName = "Diablo"
MaxSpeed = 41
GrassSpeed = 13
Acceleration = 3
Braking = 4

SkidThreshold = 22
SkidSize = 2
SkidDecay = 4
CarFile = "Sup"
CarColour = 6

CASE 22
CarName = "F1"
MaxSpeed = 46
GrassSpeed = 10
Acceleration = 4.2
Braking = 5

SkidThreshold = 28
SkidSize = 3
SkidDecay = 5
CarFile = "Sup"
CarColour = 1
SpeedometerColour = 120

CASE 23
CarName = "959"
MaxSpeed = 39
GrassSpeed = 28
Acceleration = 2.9
Braking = 3.8

SkidThreshold = 34
SkidSize = 1
SkidDecay = 6
CarFile = "Sup"
CarColour = 7

CASE 24
CarName = "911 Turbo"
MaxSpeed = 35
GrassSpeed = 34
Acceleration = 2.5
Braking = 3

SkidThreshold = 19
SkidSize = 3
SkidDecay = 3
CarFile = "Sup"
CarColour = 4

CASE 25
CarName = "XJ220"
MaxSpeed = 43
GrassSpeed = 11
Acceleration = 4.2
Braking = 5

SkidThreshold = 32
SkidSize = 2
SkidDecay = 8
CarFile = "Sup"
CarColour = 7
SpeedometerColour = 108


CASE 26
CarName = "512TR"
MaxSpeed = 38
GrassSpeed = 10
Acceleration = 5
Braking = 3

SkidThreshold = 30
SkidSize = 1.5
SkidDecay = 7
CarFile = "Sup"
CarColour = 4
SpeedometerColour = 72


CASE 31
CarName = "Senator"
MaxSpeed = 27
GrassSpeed = 17
Acceleration = 1.3
Braking = 1.6

SkidThreshold = 15
SkidSize = 4
SkidDecay = 1.5
CarFile = "Sal"
CarColour = 1
SpeedometerColour = 63


CASE 32
CarName = "Granada"
MaxSpeed = 25
GrassSpeed = 24
Acceleration = 1.4
Braking = .9

SkidThreshold = 13
SkidSize = 5
SkidDecay = 1.54
CarFile = "Sal"
CarColour = 2

CASE 33
CarName = "Belvedere GTX440"
MaxSpeed = 29
GrassSpeed = 18
Acceleration = 2
Braking = .7

SkidThreshold = 11
SkidSize = 6
SkidDecay = 1.6
CarFile = "Sal"
CarColour = 7

CASE 34
CarName = "Silver Ghost"
MaxSpeed = 24
GrassSpeed = 22
Acceleration = 1.2
Braking = 1.6

SkidThreshold = 14
SkidSize = 4
SkidDecay = 1.2
CarFile = "Sal"
CarColour = 4

CASE 35
CarName = "Omega"
MaxSpeed = 26
GrassSpeed = 16
Acceleration = 1.4
Braking = 2.2

SkidThreshold = 16
SkidSize = 3
SkidDecay = 1.6
CarFile = "Sal"
CarColour = 6

CASE 36
CarName = "XJ6"
MaxSpeed = 28
GrassSpeed = 15
Acceleration = 1.3
Braking = 1.8

SkidThreshold = 18
SkidSize = 2
SkidDecay = 1.3
CarFile = "Sal"
CarColour = 1

CASE 41
CarName = "Cargo"
MaxSpeed = 19
GrassSpeed = 16
Acceleration = .7
Braking = .8

SkidThreshold = 6
SkidSize = 2
SkidDecay = 1.2
CarFile = "Trk"
CarColour = 7

CASE 42
CarName = "D.A.F"
MaxSpeed = 18
GrassSpeed = 17
Acceleration = .65
Braking = .7

SkidThreshold = 6
SkidSize = 2
SkidDecay = 1.3
CarFile = "Trk"
CarColour = 4

CASE 43
CarName = "M.A.N"
MaxSpeed = 21
GrassSpeed = 17
Acceleration = .9
Braking = .9

SkidThreshold = 8
SkidSize = 2
SkidDecay = 1.5
CarFile = "Trk"
CarColour = 5

CASE 44
CarName = "Renault"
MaxSpeed = 20
GrassSpeed = 12
Acceleration = 1
Braking = 1.1

SkidThreshold = 10
SkidSize = 3
SkidDecay = 1.7
CarFile = "Trk"
CarColour = 1

CASE 45
CarName = "Foden"
MaxSpeed = 18
GrassSpeed = 18
Acceleration = .5
Braking = .1

SkidThreshold = 6
SkidSize = 2
SkidDecay = 1.1
CarFile = "Trk"
CarColour = 6

CASE 46
CarName = "AEC"
MaxSpeed = 19
GrassSpeed = 19
Acceleration = .8
Braking = .2

SkidThreshold = 6
SkidSize = 1.9
SkidDecay = 1.15
CarFile = "Trk"
CarColour = 1

CASE 51
CarName = "Kenworth"
MaxSpeed = 17
GrassSpeed = 16
Acceleration = .4
Braking = .5

SkidThreshold = 5
SkidSize = 1
SkidDecay = 1.1
CarFile = "Trk"
CarColour = 7

CASE 52
CarName = "Peterbilt"
MaxSpeed = 19
GrassSpeed = 17
Acceleration = .8
Braking = .6

SkidThreshold = 6
SkidSize = 1
SkidDecay = 1.2
CarFile = "Trk"
CarColour = 1

CASE 53
CarName = "GMC"
MaxSpeed = 17
GrassSpeed = 15
Acceleration = .8
Braking = .3

SkidThreshold = 4
SkidSize = 1.3
SkidDecay = 1.2
CarFile = "Trk"
CarColour = 6

CASE 54
CarName = "Volvo"
MaxSpeed = 18
GrassSpeed = 14
Acceleration = .3
Braking = .2

SkidThreshold = 3
SkidSize = 1.4
SkidDecay = 1.13
CarFile = "Trk"
CarColour = 4

CASE 55
CarName = "Scania"
MaxSpeed = 20
GrassSpeed = 15
Acceleration = .7
Braking = .14

SkidThreshold = 6
SkidSize = 1
SkidDecay = 1.16
CarFile = "Trk"
CarColour = 7

CASE 56
CarName = "Ford"
MaxSpeed = 21
GrassSpeed = 14
Acceleration = .9
Braking = .11

SkidThreshold = 7
SkidSize = 1.1
SkidDecay = 1.18
CarFile = "Trk"
CarColour = 1

CASE 61
CarName = "Silverado"
MaxSpeed = 24
GrassSpeed = 22
Acceleration = 1.2
Braking = 1.8

SkidThreshold = 10
SkidSize = 3
SkidDecay = 1.4
CarColour = 7

CarFile = "Pup"

CASE 62
CarName = "Hilux"
MaxSpeed = 23
GrassSpeed = 21
Acceleration = 1
Braking = 2.1

SkidThreshold = 12
SkidSize = 3
SkidDecay = 1.7
CarColour = 6

CarFile = "Pup"

CASE 63
CarName = "Grand Cherokee"
MaxSpeed = 25
GrassSpeed = 24
Acceleration = 1.4
Braking = 2.1

SkidThreshold = 11
SkidSize = 3
SkidDecay = 1.6
CarFile = "Pup"
CarColour = 1

CASE 64
CarName = "B2000"
MaxSpeed = 21
GrassSpeed = 21
Acceleration = 1.6
Braking = 2.4

SkidThreshold = 13
SkidSize = 2.6
SkidDecay = 1.6
CarFile = "Pup"
CarColour = 2

CASE 65
CarName = "'Flareside Chevy'"
MaxSpeed = 25
GrassSpeed = 21
Acceleration = 2
Braking = 1.6

SkidThreshold = 13
SkidSize = 4
SkidDecay = 2
CarFile = "Pup"
CarColour = 4

CASE 66
CarName = "P100"
MaxSpeed = 25
GrassSpeed = 25
Acceleration = 1.9
Braking = .9

SkidThreshold = 15
SkidSize = 3
SkidDecay = 2
CarFile = "Pup"
CarColour = 5

END SELECT
END SUB

SUB CheckSurface

DIM IsGrass AS INTEGER

IF CurrentSurface = 2 OR (CurrentSurface >= 80 AND CurrentSurface < 112) THEN IsGrass = 1

OnRoad = 0

JumpDecay = JumpDecay - 1
IF SpriteJump > 500 THEN SpriteJump = 500
IF SpriteJump = 0 AND JumpDecay < 0 THEN JumpDecay = 0
SpriteJump = SpriteJump + JumpDecay
IF SpriteJump <= 0 THEN Invincible = 0: SpriteJump = 0

IF Bounce <= 5 THEN
XAccel = StoredX / Bounce
YAccel = StoredY / Bounce
Speed = 0
Bounce = Bounce + 1
END IF


TimeTaken = TIMER - StartTime

IF Invincible = 0 THEN


IF Track(x + 3, y + 2) > 0 AND Track(x + 3, y + 2) < 13 THEN
END IF

IF Track(x + 3, y + 2) > 16 AND Track(x + 3, y + 2) < 23 THEN
END IF

IF Track(x + 3, y + 2) > 33 AND Track(x + 3, y + 2) < 44 THEN
IF IsGrass <> 1 THEN
LOCATE 1, 3
PRINT "Splash!  You drove into the water."
TimeTaken = 999.99
YAccel = 0
XAccel = 0
Crash = -1
Damage = 100
Speed = 0
END IF
END IF

IF IsGrass = 1 THEN
IF Speed > GrassSpeed THEN Speed = GrassSpeed
END IF

IF Track(x + 3, y + 2) > 64 THEN
IF IsGrass <> 1 THEN
IF Bounce > 5 THEN
Bounce = 1
StoredX = -XAccel
StoredY = -YAccel
END IF
END IF
END IF

IF Track(x + 3, y + 2) > 28 AND Track(x + 3, y + 2) < 33 THEN
IF IsGrass <> 1 THEN
IF Bounce > 5 THEN
Bounce = 1
StoredX = -XAccel
StoredY = -YAccel
END IF
END IF
END IF


IF Track(x + 3, y + 2) > 43 AND Track(x + 3, y + 2) < 54 THEN
IF IsGrass <> 1 THEN
YAccel = YAccel + INT(RND * 4 - 2.2)
XAccel = XAccel + INT(RND * 4 - 2.2)
END IF
END IF

IF Track(x + 3, y + 2) > 59 AND Track(x + 3, y + 2) < 65 THEN
IF IsGrass <> 1 THEN
LOCATE 1, 3
PRINT "You crashed on the cliffs!"
TimeTaken = 999.99
YAccel = 0
XAccel = 0
Crash = -1
Damage = 100
Speed = 0
END IF
END IF


IF Track(x + 3, y + 2) > 22 AND Track(x + 3, y + 2) < 29 THEN
IF IsGrass <> 1 THEN
LOCATE 1, 3
PRINT "You crashed on the cliffs!"
TimeTaken = 999.99
YAccel = 0
XAccel = 0
Crash = -1
Damage = 100
Speed = 0
END IF
END IF

IF Damage >= 100 THEN
IF Damage > 100 THEN
LOCATE 1, 3
PRINT "Your car is wrecked!"
END IF
TimeTaken = 999.99
YAccel = 0
XAccel = 0
Crash = -1
Damage = 100
Speed = 0
'PrintNums 480, 100, 100, -1
'LINE (20, 100)-(100, 120), 0, BF
'PrintNums 20, 100, 0, 0

END IF


IF Track(x + 3, y + 2) > 12 AND Track(x + 3, y + 2) < 17 THEN
IF IsGrass <> 1 THEN
JumpDecay = (7 + (Speed / 11)) * 3
Invincible = -1
END IF
END IF
END IF
FOR i = 0 TO 10
IF x + 3 = Checkpoints(i, 0) AND y + 2 = Checkpoints(i, 1) THEN Checkpoints(i, 2) = -1
NEXT i

IF x + 3 = Finish(0) AND y + 2 = Finish(1) THEN
Temp = -1
FOR i = 0 TO 10
IF Checkpoints(i, 2) = 0 THEN Temp = 0
NEXT i
IF Temp <> 0 THEN
LOCATE 1, 3
COLOR 15
PRINT "Brilliant!  You reached the finish!"
YAccel = 0
XAccel = 0
Crash = -1
Damage = 0
Speed = 0
END IF
END IF
END SUB

SUB CT (Text$, Row)
LOCATE Row, 40 - (LEN(Text$) / 2)
PRINT Text$
END SUB

SUB DrawBorder

    LINE (15, 15)-(304, 185), 15, B
   
    LINE (304, 147)-(304, 185), 0
    LINE (265, 185)-(304, 185), 0

    CIRCLE (305, 180), 40, 20, 1.4, 3.5

    digitScale! = MaxSpeed * ScaleFactor
    col% = SpeedometerColour
    idx% = 0

    FOR i = 0 TO MaxSpeed * ScaleFactor STEP 10
        iSingle! = i

        radians! = 1.2 + (2.1 * (iSingle! / digitScale!))
        xStep! = SIN(radians!)
        yStep! = (-COS(radians!)) * .8

        ir% = 35
        IF idx% MOD 2 = 1 THEN ir% = 38
        ox = 305 - (ir% * xStep!)
        oy = 180 - (ir% * yStep!)

        dx = 305 - (38 * xStep!)
        dy = 180 - (38 * yStep!)

        LINE (ox, oy)-(dx, dy), col% - (idx% \ 2)
        idx% = idx% + 1

    NEXT i


END SUB

SUB DrawTrack

DIM TileNumber AS INTEGER
DIM XOffs AS INTEGER
DIM YOffs AS INTEGER

tOffs% = VARPTR(TileTranslationMap(0, 0, 0))
tSegm% = VARSEG(TileTranslationMap(0, 0, 0))

tbAOffs% = VARPTR(TileBlockA(0, 0))
tbASegm% = VARSEG(TileBlockA(0, 0))

tbBOffs% = VARPTR(TileBlockB(0, 0))
tbBSegm% = VARSEG(TileBlockB(0, 0))

bbOffs% = VARPTR(BackBuffer(0))
bbSegm% = VARSEG(BackBuffer(0))


DEF SEG = VARSEG(TrackRoutine)

FOR B = 0 TO 4
    YOffs = (B * 60) - Y2 - 20

        FOR a = 0 TO 6
            XOffs = (a * 60) - X2 - 20
                TileNumber = Track(a + x, B + y)

                CALL ABSOLUTE(BYVAL bbSegm%, BYVAL bbOffs%, BYVAL tbASegm%, BYVAL tbAOffs%, BYVAL tbBSegm%, BYVAL tbBOffs%, BYVAL tSegm%, BYVAL tOffs%, BYVAL TileNumber, BYVAL XOffs, BYVAL YOffs, SADD(TrackRoutine))
      
        NEXT a
NEXT B

CurrentSurface = BackBuffer(16080) AND 255

DrawVehicle

END SUB

SUB DrawVehicle

    bbOffs% = VARPTR(BackBuffer(0))
    bbSegm% = VARSEG(BackBuffer(0))

    cOffs% = 0
    cSegm% = 0

    cx% = 150 - (SpriteJump / 5)
    cy% = 90 - (SpriteJump / 5)

    IF Angle = 0 THEN
        cOffs% = VARPTR(Car0(0))
        cSegm% = VARSEG(Car0(0))
    END IF

    IF Angle = 45 THEN
        cOffs% = VARPTR(Car45(0))
        cSegm% = VARSEG(Car45(0))
    END IF

    IF Angle = 90 THEN
        cOffs% = VARPTR(Car90(0))
        cSegm% = VARSEG(Car90(0))
    END IF

    IF Angle = 135 THEN
        cOffs% = VARPTR(Car135(0))
        cSegm% = VARSEG(Car135(0))
    END IF

    IF Angle = 180 THEN
        cOffs% = VARPTR(Car180(0))
        cSegm% = VARSEG(Car180(0))
    END IF

    IF Angle = 225 THEN
        cOffs% = VARPTR(Car225(0))
        cSegm% = VARSEG(Car225(0))
    END IF

    IF Angle = 270 THEN
        cOffs% = VARPTR(Car270(0))
        cSegm% = VARSEG(Car270(0))
    END IF

    IF Angle = 315 THEN
        cOffs% = VARPTR(Car315(0))
        cSegm% = VARSEG(Car315(0))
    END IF

    DEF SEG = VARSEG(ShadowRoutine)
    CALL ABSOLUTE(BYVAL bbSegm%, BYVAL bbOffs%, BYVAL cSegm%, BYVAL cOffs%, SADD(ShadowRoutine))

    DEF SEG = VARSEG(CarRoutine)
    CALL ABSOLUTE(BYVAL bbSegm%, BYVAL bbOffs%, BYVAL cSegm%, BYVAL cOffs%, BYVAL cx%, BYVAL cy%, SADD(CarRoutine))

END SUB

SUB Explosion
END SUB

SUB GetFamilyName
SELECT CASE family
        CASE 1
        FamilyName = "Sports car"
        CASE 2
        FamilyName = "Super car"
        CASE 3
        FamilyName = "Saloon car"
        CASE 4
        FamilyName = "Small truck"
        CASE 5
        FamilyName = "Large truck"
        CASE 6
        FamilyName = "Jeep/Pickup"
END SELECT

END SUB

SUB GetKey
GetKeys$ = ""
k$ = UCASE$(INKEY$)
IF Crash <> 0 AND k$ <> "" THEN GetKeys$ = "Quit"

IF k$ = "Q" THEN GetKeys$ = "Quit"
IF k$ = CHR$(27) THEN GetKeys$ = "Quit"

IF k$ = CHR$(0) + "H" THEN GetKeys$ = "Up"
IF k$ = CHR$(0) + "P" THEN GetKeys$ = "Down"
IF k$ = CHR$(0) + "K" THEN GetKeys$ = "Left"
IF k$ = CHR$(0) + "M" THEN GetKeys$ = "Right"

END SUB

SUB GetNoOfTracks
NoOfTracks = 0
OPEN "TRACKS/Tracks.txt" FOR INPUT AS #1
DO WHILE EOF(1) = 0
LINE INPUT #1, filenam$
IF NOT LEFT$(filenam$, 1) = " " OR filenam$ = "" THEN NoOfTracks = NoOfTracks + 1
LOOP
CLOSE #1

END SUB

FUNCTION LoadAsmRoutine$ (FileName$)
    OPEN FileName$ FOR BINARY AS #1
    fileLen& = LOF(1)

    routine$ = SPACE$(fileLen&)
    GET #1, 1, routine$

    CLOSE #1

    LoadAsmRoutine$ = routine$

END FUNCTION

SUB LoadAsmRoutines
        TrackRoutine = LoadAsmRoutine$("asm\track6.ovl")
        BlitRoutine = LoadAsmRoutine$("asm\blit2.ovl")
        CarRoutine = LoadAsmRoutine$("asm\car.ovl")
        ShadowRoutine = LoadAsmRoutine$("asm\shadow.ovl")
END SUB

SUB LoadCar
SCREEN 13
CLS
Offset = VARPTR(Car0(0))
Segment = VARSEG(Car0(0))
DEF SEG = Segment
BLOAD "CARSVGA/" + CarFile + "_0.CAR", Offset

Offset = VARPTR(Car45(0))
Segment = VARSEG(Car45(0))
DEF SEG = Segment
BLOAD "CARSVGA/" + CarFile + "_45.CAR", Offset

LOCATE 15, 15
PRINT "Loading..."

FOR i = 0 TO 1

    ox = 60 + (i * 100)
    oy = 70

    IF i = 0 THEN PUT (ox, oy), Car0, PSET
    IF i = 1 THEN PUT (ox, oy), Car45, PSET

    FOR cx = 0 TO 19
            FOR cy = 0 TO 19
            cz = POINT(cx + ox, oy + 19 - cy)
            PSET (cx + ox + 25, oy + cy), cz

            NEXT cy
    NEXT cx

    FOR cx = 0 TO 19
            FOR cy = 0 TO 19
            cz = POINT(cx + ox, cy + oy)
            PSET (cy + ox + 50, cx + oy), cz

            NEXT cy
    NEXT cx

    IF i = 0 THEN
    FOR cx = 0 TO 19
            FOR cy = 0 TO 19
            cz = POINT(cx + ox, oy + 19 - cy)
            PSET (ox + cy + 75, oy + cx), cz

            NEXT cy
    NEXT cx
    END IF
   
    IF i = 1 THEN
    FOR cx = 0 TO 19
            FOR cy = 0 TO 19
            cz = POINT(ox + 19 - cx, oy + cy)
            PSET (ox + cx + 75, oy + cy), cz

            NEXT cy
    NEXT cx
    END IF
  
NEXT i

FOR i = 0 TO 1
   
    ox = 60 + (i * 100)
    oy = 70
   
    FOR cx = 0 TO 96
        FOR cy = 0 TO 19
        cz = POINT(ox + cx, oy + cy)
        IF cz = 5 THEN PSET (ox + cx, oy + cy), CarColour
        IF cz = 13 THEN PSET (ox + cx, oy + cy), CarColour + 8
        NEXT cy
    NEXT cx

    IF i = 0 THEN GET (ox + 0, oy + 0)-(ox + 19, oy + 19), Car0
    IF i = 1 THEN GET (ox + 0, oy + 0)-(ox + 19, oy + 19), Car45
    IF i = 0 THEN GET (ox + 25, oy + 0)-(ox + 44, oy + 19), Car180
    IF i = 1 THEN GET (ox + 25, oy + 0)-(ox + 44, oy + 19), Car135
    IF i = 0 THEN GET (ox + 50, oy + 0)-(ox + 69, oy + 19), Car270
    IF i = 1 THEN GET (ox + 50, oy + 0)-(ox + 69, oy + 19), Car225
    IF i = 0 THEN GET (ox + 75, oy + 0)-(ox + 94, oy + 19), Car90
    IF i = 1 THEN GET (ox + 75, oy + 0)-(ox + 94, oy + 19), Car315

NEXT i


DEF SEG

END SUB

SUB LoadFENums


END SUB

SUB LoadTrackSmall

X1 = 315
Y1 = 200

OPEN "TRACKS/" + TrackFileName + ".NFO" FOR INPUT AS #1
LINE INPUT #1, TfName$
FOR i = 0 TO 10
INPUT #1, Checkpoints(i, 0), Checkpoints(i, 1)
NEXT i
INPUT #1, Start(0), Start(1)
INPUT #1, Finish(0), Finish(1)
CLOSE #1

OPEN "TRACKS/" + TrackFileName + ".MAP" FOR BINARY AS #1
c = 1
        LINE (X1, Y1)-(X1 + 80, Y1 + 80), 2, BF
FOR a = 0 TO 80
        FOR B = 0 TO 80
        GET #1, c, Track(a, B)
        IF Track(a, B) > 0 AND Track(a, B) < 13 THEN PSET (a + X1, B + Y1), 0
        IF Track(a, B) > 16 AND Track(a, B) < 22 THEN PSET (a + X1, B + Y1), 0

        IF Track(a, B) > 12 AND Track(a, B) < 17 THEN PSET (a + X1, B + Y1), 10
        IF Track(a, B) > 22 AND Track(a, B) < 29 THEN PSET (a + X1, B + Y1), 7
        IF Track(a, B) > 28 AND Track(a, B) < 33 THEN PSET (a + X1, B + Y1), 4
        IF Track(a, B) > 33 AND Track(a, B) < 44 THEN PSET (a + X1, B + Y1), 1
        IF Track(a, B) > 43 AND Track(a, B) < 54 THEN PSET (a + X1, B + Y1), 6
        IF Track(a, B) > 53 AND Track(a, B) < 58 THEN PSET (a + X1, B + Y1), 0
        IF Track(a, B) > 57 AND Track(a, B) < 60 THEN PSET (a + X1, B + Y1), 5
        c = c + 2
        NEXT B
NEXT a
PSET (Start(0) + X1, Start(1) + Y1), 11
PSET (Finish(0) + X1, Finish(1) + Y1), 15
FOR a = 0 TO 10
IF Checkpoints(a, 0) > 0 AND Checkpoints(a, 1) > 0 THEN PSET (Checkpoints(a, 0) + X1, Checkpoints(a, 1) + Y1), 3
NEXT a
CLOSE #1
END SUB

SUB LoadTrackTiles

DIM Offset AS INTEGER
DIM Segment AS INTEGER

' Load the palette
Offset = VARPTR(paletteData(0, 0))
Segment = VARSEG(paletteData(0, 0))
DEF SEG = Segment
BLOAD "TILES6\PALETTE.DAT", Offset

LOCATE 16, 10

    FOR i = 1 TO 416
        IF i MOD 8 = 0 THEN PRINT ".";

        IF i < 250 THEN
            Offset = VARPTR(TileBlockA(0, i))
            Segment = VARSEG(TileBlockA(0, i))
        ELSE
            Offset = VARPTR(TileBlockB(0, i - 250))
            Segment = VARSEG(TileBlockB(0, i - 250))
        END IF

        DEF SEG = Segment
        BLOAD "TILES6\TRK_" + LTRIM$(RTRIM$(STR$(i))) + ".TL", Offset

    NEXT i


    Offset = VARPTR(TileTranslationMap(0, 0, 0))
    Segment = VARSEG(TileTranslationMap(0, 0, 0))

    DEF SEG = Segment
    BLOAD "TILES6\TILES.MAP", Offset
    DEF SEG

END SUB

SUB MainMenu
FOR a = 0 TO 20
k$ = INKEY$
NEXT a
TimeTaken = 999.99
TC = TIMER
InProgress = 0
IF family < 6 THEN CarData
Menu:
CLS

PrintMenuOptions

PrintMenuDetails
LoadTrackSmall
PrintMenuDetails

DO


k$ = UCASE$(INKEY$)

IF k$ <> "" THEN TC = TIMER

SELECT CASE k$

CASE "T"
    RandomTrack
    TfName$ = "..."
    PrintMenuDetails
    LoadTrackSmall
    PrintMenuDetails

CASE "N"
    COLOR 7
    LOCATE 4, 1
    PRINT STRING$(39, " ")
    LOCATE 4, 1
    INPUT "What is your name"; PlayerName
    LOCATE 4, 1
    PRINT STRING$(39, " ")
    PrintMenuOptions
    PrintMenuDetails

CASE "F"
    family = family + 1
    IF family > 6 THEN family = 1
    GetFamilyName
    Model = 1
    TempString$ = LTRIM$(RTRIM$(STR$(family))) + LTRIM$(RTRIM$(STR$(Model)))
    Car = VAL(TempString$)
    CarData
    PrintMenuDetails

CASE "C"
    Model = Model + 1
    IF Model > 6 THEN Model = 1
    TempString$ = LTRIM$(RTRIM$(STR$(family))) + LTRIM$(RTRIM$(STR$(Model)))
    Car = VAL(TempString$)
    CarData
    PrintMenuDetails

CASE "G"
    ResetVariables

END SELECT

COLOR 15

LOOP UNTIL k$ = "Q" OR k$ = CHR$(27)
END SUB

SUB MakeSkid
IF Speed > SkidThreshold THEN
TempVal = Speed - SkidThreshold

TurnDecay = TempVal * SkidSize
END IF

END SUB

SUB MovePlayer
      
        Y3 = Y3 + (YAccel * 2)
        IF Y3 < 0 THEN y = y - 1: Y3 = Y3 + 599
        IF Y3 > 599 THEN y = y + 1: Y3 = Y3 - 599

        X3 = X3 + (XAccel * 2)

        IF X3 < 0 THEN x = x - 1: X3 = X3 + 599
        IF X3 > 599 THEN x = x + 1: X3 = X3 - 599

        IF x > 74 THEN x = 74: X3 = 599
        IF x < 0 THEN x = 0: X3 = 0
        IF y > 74 THEN y = 74: Y3 = 599
        IF y < 0 THEN y = 0: Y3 = 0

        X2 = X3 / 10
        Y2 = Y3 / 10

END SUB

SUB PauseMe (SecondsToPause AS DOUBLE)
TC = TIMER
DO
LOOP UNTIL TIMER - TC > SecondsToPause
END SUB

FUNCTION PCSpdMax
PCSpdMax = ((Speed / MaxSpeed) * 100) + .2
END FUNCTION

FUNCTION PCSpdMaxDam
PCSpdMaxDam = (Speed / (MaxSpeed - (Damage / 6))) * 100 + .2

END FUNCTION

SUB PrintMenuDetails
    COLOR 15
    LOCATE 4, 40
    PRINT "Car Details"

    LOCATE 6, 40
    COLOR 10
    PRINT FamilyName;
    COLOR 7
    PRINT " / ";
    COLOR 14
    PRINT CarName;
    PRINT SPACE$(20 - LEN(CarName))

    COLOR 7
    LOCATE 7, 40
    PRINT "Maximum Speed:"; MaxSpeed * ScaleFactor; "     "
    LOCATE 8, 40
    PRINT "Acceleration:"; Acceleration; "     "

    COLOR 15
    LOCATE 12, 40
    PRINT "Track Details"
    LOCATE 13, 40
    COLOR 9
    PRINT TfName$; SPACE$(39 - LEN(TfName$))

END SUB

SUB PrintMenuOptions
    LOCATE 1, 1
    COLOR 15
    PRINT "VELOCITY   Special Edition"
    LOCATE 1, 10
    COLOR 14
    PRINT "2"
    LOCATE 2, 1
    COLOR 7
    PRINT "=========================="
    PRINT
    COLOR 11
    PRINT "N. ";
    COLOR 15
    PRINT "Player name ("; PlayerName; ")       "
    COLOR 11
    PRINT "F. ";
    COLOR 15
    PRINT "Car family"
    COLOR 11
    PRINT "C. ";
    COLOR 15
    PRINT "Car type"
    COLOR 11
    PRINT "T. ";
    COLOR 15
    PRINT "Change Track"
    PRINT ""
    COLOR 11
    PRINT "G. ";
    COLOR 15
    PRINT "Go!"
    PRINT ""
    COLOR 11
    PRINT "Q. ";
    COLOR 15
    PRINT "Quit"

END SUB

SUB RandomTrack
Temp = INT(RND * (NoOfTracks - 1)) + 1
OPEN "TRACKS/Tracks.txt" FOR INPUT AS #1
FOR a = 1 TO Temp
LINE INPUT #1, TempString$
NEXT a
LINE INPUT #1, TempString$
IF NOT LEFT$(TempString$, 1) = " " OR TempString$ = "" THEN
TempString$ = LEFT$(TempString$, 8)
TrackFileName = RTRIM$(TempString$)
ELSE
TrackFileName = "Track1"
END IF
CLOSE #1
END SUB

SUB ReadTrackData
OPEN "TRACKS/" + TrackFileName + ".NFO" FOR INPUT AS #1
LINE INPUT #1, TfName$
FOR i = 0 TO 10
INPUT #1, Checkpoints(i, 0), Checkpoints(i, 1)
NEXT i
INPUT #1, Start(0), Start(1)
INPUT #1, Finish(0), Finish(1)
CLOSE #1

OPEN "TRACKS/" + TrackFileName + ".MAP" FOR BINARY AS #1
c = 1
FOR a = 0 TO 80
        FOR B = 0 TO 80
        GET #1, c, Track(a, B)
        c = c + 2
        NEXT B

        LINE (0, (a * 5) \ 3)-(320, ((a + 1) * 5) \ 3), 15 + (a / 5), BF
NEXT a
CLOSE #1
FOR i = 0 TO 10
IF Checkpoints(i, 0) = 0 OR Checkpoints(i, 1) = 0 THEN Checkpoints(i, 2) = -1 ELSE Checkpoints(i, 2) = 0
NEXT i

END SUB

SUB RecordTimes

CLS
PauseMe .4
COLOR 15
CT "Record times for this track", 1
PRINT
REDIM PlayerTime(0) AS SINGLE
PlayerTime(0) = TimeTaken
OPEN "TRACKS/" + TrackFileName + ".hsc" FOR INPUT AS #1
OPEN "High.tmp" FOR OUTPUT AS #2
Beaten = 0
FOR B = 1 TO 12
        IF Skip = 0 THEN INPUT #1, Who$, TheirCarFamily$, TheirCar$, TheirTime$
        Skip = 0
        IF PlayerTime(0) < VAL(LEFT$(TheirTime$, 6)) AND Beaten = 0 THEN
        PRINT #2, PlayerName
        PRINT #2, FamilyName
        PRINT #2, CarName
        PRINT #2, USING "###.##"; PlayerTime(0)
        COLOR 12
        PRINT LTRIM$(RTRIM$(STR$(B))) + ".";
        PRINT PlayerName; TAB(30); LTRIM$(LEFT$(STR$(PlayerTime(0)), 6));
        COLOR 7
        PRINT " (";
        COLOR 14
        PRINT FamilyName; " / "; CarName;
        COLOR 7
        PRINT ")"
        Beaten = 1
        Skip = 1
END IF
COLOR 15
IF Skip = 0 THEN PRINT LTRIM$(RTRIM$(STR$(B))) + "."; Who$; TAB(30); TheirTime$;
COLOR 7
IF Skip = 0 THEN PRINT " (";
COLOR 14
IF Skip = 0 THEN PRINT TheirCarFamily$; " / "; TheirCar$;
COLOR 7
IF Skip = 0 THEN PRINT ")"

IF Skip = 0 THEN PRINT #2, Who$
IF Skip = 0 THEN PRINT #2, TheirCarFamily$
IF Skip = 0 THEN PRINT #2, TheirCar$
IF Skip = 0 THEN PRINT #2, TheirTime$
NEXT B
CLOSE #1
CLOSE #2
KILL "TRACKS/" + TrackFileName + ".hsc"
NAME "high.tmp" AS "TRACKS/" + TrackFileName + ".hsc"
PRINT
COLOR 15
PRINT "Press a key"
DO
LOOP WHILE INKEY$ = ""
END SUB

SUB ResetVariables
CLS

ExplodeLength = 0
Bounce = 6
Invincible = 0

RANDOMIZE TIMER

X2 = 30
X3 = 300
Y2 = 30
Y3 = 300
Crash = 0
Speed = 0
Angle = 0
Damage = 0
SkidX = 0
SkidY = 0
TurnDecay = 0
LoadCar
ReadTrackData

x = Start(0) - 3
y = Start(1) - 2

SkidCheck = TIMER

RunGame

END SUB

SUB RunGame
      
    DIM RiverFrame AS INTEGER
    DIM GrassFrame AS INTEGER

        Fps = 0

        ' Set the palette
        FOR p% = 0 TO 255
            OUT &H3C8, p%
            OUT &H3C9, paletteData(p%, 0)
            OUT &H3C9, paletteData(p%, 1)
            OUT &H3C9, paletteData(p%, 2)
        NEXT p%


        DrawTrack
        DrawBorder
        UpdateSpeedometer
        DrawVehicle
        Blit

        StartLights
        StartTime = TIMER

        DIM Frames AS LONG
        DIM TStart AS SINGLE
        TStart = TIMER

DO
        Frames = Frames + 1
       
        IF Frames MOD 12 = 0 THEN
            RiverFrame = (RiverFrame + 1) MOD 5
             
              FOR p% = 0 TO 4 STEP 1
                
                t% = 241 + ((5 + p% - RiverFrame) MOD 5)
                OUT &H3C8, p% + 240
                OUT &H3C9, paletteData(t%, 0)
                OUT &H3C9, paletteData(t%, 1)
                OUT &H3C9, paletteData(t%, 2)


              NEXT p%
        END IF
       
        IF Frames MOD 30 = 0 THEN
            GrassFrame = (GrassFrame + 1) MOD 4
           
            FOR p% = 0 TO 4 STEP 1
                t% = 65 + ((4 + p% - GrassFrame) MOD 4)
                OUT &H3C8, p% + 64
                OUT &H3C9, paletteData(t%, 0)
                OUT &H3C9, paletteData(t%, 1)
                OUT &H3C9, paletteData(t%, 2)

            NEXT p%

            Fps = Frames / (TIMER - TStart)
      
            TStart = TIMER
            Frames = 0

            IF Crash = 0 THEN
                LOCATE 25, 3
                COLOR 12
                PRINT "FPS: ";
                PRINT USING "##.#"; Fps;
            END IF
        END IF


        IF Crash = 0 THEN
            DrawTrack
           
            WAIT &H3DA, 8
            Blit
        END IF
   
        GetKey
        UseInput
       
        IF Crash = 0 THEN CheckSurface
        IF Damage = 100 THEN Explosion
       
        IF Crash <> 0 THEN Speed = 0
        IF Crash <> 0 THEN Angle = 0
        MovePlayer

        IF OldSpeed <> Speed THEN
            UpdateSpeedometer
            OldSpeed = Speed
        END IF


LOOP UNTIL GetKeys$ = "Quit"

IF Crash = 0 THEN TimeTaken = 9999.99

SCREEN 9, 0, 0, 0

RecordTimes

MainMenu
END SUB

SUB StartLights

LINE (79, 24)-(241, 76), 7, B

FOR B = 0 TO 4
LINE (80, 25)-(240, 75), 0, BF
FOR a = 0 TO (120 - (B * 30)) STEP 30
LINE (90 + a, 30)-(110 + a, 70), 12, BF
NEXT a
'PCOPY 0, 1
PauseMe .2
NEXT B

FOR B = 0 TO 4
LINE (80, 25)-(240, 75), 0, BF
FOR a = 0 TO (0 + (B * 30)) STEP 30
LINE (90 + a, 30)-(110 + a, 70), 14, BF
NEXT a
'PCOPY 0, 1
PauseMe .2
NEXT B

PauseMe .3

FOR a = 0 TO 120 STEP 30
LINE (90 + a, 30)-(110 + a, 70), 10, BF
NEXT a
'PCOPY 0, 1
PauseMe .1
END SUB

FUNCTION Time2DP

TempString$ = LTRIM$(RTRIM$(STR$(TimeTaken)))
IF VAL(TempString$) = INT(VAL(TempString$)) THEN TempString$ = TempString$ + ".0000"
TempString$ = LEFT$(TempString$, 5)
'PrintNums2 170, 170, TempString$

END FUNCTION

SUB UpdateSpeedometer

    digitScale! = MaxSpeed

    ' Erase old line
    radians! = 1.2 + (2.1 * (OldSpeed / digitScale!))
    xStep! = SIN(radians!)
    yStep! = (-COS(radians!)) * .8

    dx = 305 - (32 * xStep!)
    dy = 180 - (32 * yStep!)

    LINE (305, 180)-(dx, dy), 0

    ' Draw new
    radians! = 1.2 + (2.1 * (Speed / digitScale!))
    xStep! = SIN(radians!)
    yStep! = (-COS(radians!)) * .8

    dx = 305 - (32 * xStep!)
    dy = 180 - (32 * yStep!)

    LINE (305, 180)-(dx, dy), 18

END SUB

SUB UseInput
SafeSpeed = 0
IF SpriteJump = 0 THEN
IF Bounce > 5 THEN
IF PCSpdMaxDam <> 100 THEN SafeSpeed = -1
IF GetKeys$ = "Up" THEN Speed = Speed + Acceleration: IF Speed > (MaxSpeed - (Damage / 6)) AND SafeSpeed = 0 THEN Speed = (MaxSpeed - (Damage / 6)): Damage = Damage + .35
IF GetKeys$ = "Down" THEN Speed = Speed - Braking: IF Speed < 0 THEN Speed = 0
IF GetKeys$ = "Equal" THEN
IF OnRoad <> 0 AND ABS(SpeedLimit - Speed) <= Acceleration THEN
Speed = SpeedLimit
END IF
END IF
END IF

IF Speed > (MaxSpeed - (Damage / 6)) THEN Speed = (MaxSpeed - (Damage / 6))

IF GetKeys$ = "Right" THEN
        IF TIMER - SkidCheck > .15 THEN
        PreviousAngle = Angle
        SkidCheck = TIMER
        END IF
Angle = Angle + 45
IF Angle > 315 THEN Angle = 0
MakeSkid
END IF
IF GetKeys$ = "Left" THEN
        IF TIMER - SkidCheck > .15 THEN
        PreviousAngle = Angle
        SkidCheck = TIMER
        END IF
Angle = Angle - 45
IF Angle < 0 THEN Angle = 315
MakeSkid
END IF
END IF

IF Angle = 0 THEN YAccel = -Speed: XAccel = 0
IF Angle = 45 THEN YAccel = -Speed / 2: XAccel = Speed / 2
IF Angle = 90 THEN YAccel = 0: XAccel = Speed
IF Angle = 135 THEN YAccel = Speed / 2: XAccel = Speed / 2
IF Angle = 180 THEN YAccel = Speed: XAccel = 0
IF Angle = 225 THEN YAccel = Speed / 2: XAccel = -Speed / 2
IF Angle = 270 THEN YAccel = 0: XAccel = -Speed
IF Angle = 315 THEN YAccel = -Speed / 2: XAccel = -Speed / 2

IF INT(TurnDecay) > 0 THEN
IF PreviousAngle = 0 THEN SkidY = -TurnDecay: SkidX = 0
IF PreviousAngle = 45 THEN SkidY = -TurnDecay / 2: SkidX = TurnDecay / 2
IF PreviousAngle = 90 THEN SkidY = 0: SkidX = TurnDecay
IF PreviousAngle = 135 THEN SkidY = TurnDecay / 2: SkidX = TurnDecay / 2
IF PreviousAngle = 180 THEN SkidY = TurnDecay: SkidX = 0
IF PreviousAngle = 225 THEN SkidY = TurnDecay / 2: SkidX = -TurnDecay / 2
IF PreviousAngle = 270 THEN SkidY = 0: SkidX = -TurnDecay
IF PreviousAngle = 315 THEN SkidY = -TurnDecay / 2: SkidX = -TurnDecay / 2
TurnDecay = TurnDecay / SkidDecay
END IF
IF INT(TurnDecay) <= 0 THEN TurnDecay = 0: SkidX = 0: SkidY = 0
IF Speed > (SkidThreshold / 2) THEN
XAccel = XAccel + SkidX
YAccel = YAccel + SkidY
END IF
END SUB

