DECLARE FUNCTION GetKey% ()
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
DECLARE SUB UseInput (KeyAction AS INTEGER)
DECLARE SUB PrintDash ()
DECLARE SUB DrawVehicle ()
DECLARE SUB CheckSurface ()
DECLARE SUB ReadTrackData ()
DECLARE SUB MovePlayer ()
DECLARE SUB DrawTrack ()
DECLARE SUB DrawBorder ()
DECLARE SUB InitScreen ()
DECLARE SUB PauseMe (SecondsToPause AS DOUBLE)
DECLARE SUB ResetVariables ()


CLEAR

CONST ScaleFactor = 5
CONST BorderColour = 0
CONST Pi = 3.14159265358979#

CONST KeyActionQuit% = 1
CONST KeyActionUp% = 2
CONST KeyActionDown% = 3
CONST KeyActionLeft% = 4
CONST KeyActionRight% = 5


DIM SHARED NoOfTracks AS LONG

DIM SHARED ExplodeLength

DIM SHARED cx AS INTEGER
DIM SHARED cy AS INTEGER
DIM SHARED cz AS INTEGER

DIM SHARED TfName$

DIM SHARED NumTime(704 / 2) AS INTEGER
DIM SHARED NumSeconds(1206 / 2) AS INTEGER

DIM SHARED CompassN(704 / 2) AS INTEGER
DIM SHARED CompassNW(704 / 2) AS INTEGER
DIM SHARED CompassNE(704 / 2) AS INTEGER
DIM SHARED CompassE(704 / 2) AS INTEGER
DIM SHARED CompassW(704 / 2) AS INTEGER
DIM SHARED CompassS(704 / 2) AS INTEGER
DIM SHARED CompassSW(704 / 2) AS INTEGER
DIM SHARED CompassSE(704 / 2) AS INTEGER

DIM SHARED Num1(406 / 2) AS INTEGER
DIM SHARED Num2(406 / 2) AS INTEGER
DIM SHARED Num3(406 / 2) AS INTEGER
DIM SHARED Num4(406 / 2) AS INTEGER
DIM SHARED Num5(406 / 2) AS INTEGER
DIM SHARED Num6(406 / 2) AS INTEGER
DIM SHARED Num7(406 / 2) AS INTEGER
DIM SHARED Num8(406 / 2) AS INTEGER
DIM SHARED Num9(406 / 2) AS INTEGER
DIM SHARED Num0(406 / 2) AS INTEGER
DIM SHARED NumPC(406 / 2) AS INTEGER
DIM SHARED NumFS(406 / 2) AS INTEGER

DIM SHARED NumSpeed(1206 / 2) AS INTEGER
DIM SHARED NumDamage(1206 / 2) AS INTEGER

DIM SHARED CarColour AS INTEGER

DIM SHARED A AS SINGLE
DIM SHARED b AS SINGLE
DIM SHARED c AS SINGLE
DIM SHARED e AS SINGLE

DIM SHARED i AS INTEGER

DIM SHARED Car0(406 / 2) AS INTEGER
DIM SHARED Car45(406 / 2) AS INTEGER
DIM SHARED Car90(406 / 2) AS INTEGER
DIM SHARED Car135(406 / 2) AS INTEGER
DIM SHARED Car180(406 / 2) AS INTEGER
DIM SHARED Car225(406 / 2) AS INTEGER
DIM SHARED Car270(406 / 2) AS INTEGER
DIM SHARED Car315(406 / 2) AS INTEGER

REDIM SHARED Picture(1) AS INTEGER

DIM SHARED Mask0(406 / 2) AS INTEGER
DIM SHARED Mask45(406 / 2) AS INTEGER
DIM SHARED Mask90(406 / 2) AS INTEGER
DIM SHARED Mask135(406 / 2) AS INTEGER
DIM SHARED Mask180(406 / 2) AS INTEGER
DIM SHARED Mask225(406 / 2) AS INTEGER
DIM SHARED Mask270(406 / 2) AS INTEGER
DIM SHARED Mask315(406 / 2) AS INTEGER

DIM SHARED TrackFileName AS STRING

'Track Tiles
DIM SHARED Checkpoints(10, 2) AS INTEGER
DIM SHARED Start(1) AS INTEGER
DIM SHARED Finish(1) AS INTEGER


DIM SHARED TileBlockA(960 + 16, 30) AS INTEGER
DIM SHARED TileBlockB(960 + 16, 29) AS INTEGER

'****************
DIM SHARED Fps AS SINGLE
DIM SHARED TimeTaken AS SINGLE
DIM SHARED StartTime AS SINGLE
DIM SHARED Damage AS SINGLE
DIM SHARED Temp AS INTEGER
DIM SHARED TempString$
DIM SHARED TC AS DOUBLE
DIM SHARED Track(80, 80) AS INTEGER
DIM SHARED X AS INTEGER
DIM SHARED Y AS INTEGER
DIM SHARED X2 AS INTEGER
DIM SHARED Y2 AS INTEGER
DIM SHARED XAccel AS INTEGER
DIM SHARED YAccel AS INTEGER
DIM SHARED Speed AS SINGLE
DIM SHARED Angle AS INTEGER
DIM SHARED Crash AS INTEGER
DIM SHARED Car AS INTEGER
DIM SHARED Invincible AS INTEGER
DIM SHARED TurnDecay AS SINGLE
DIM SHARED PreviousAngle AS INTEGER
DIM SHARED SkidCheck AS DOUBLE
DIM SHARED SkidX AS SINGLE
DIM SHARED SkidY AS SINGLE
DIM SHARED CarName AS STRING
DIM SHARED Bounce AS INTEGER
DIM SHARED StoredX AS INTEGER
DIM SHARED StoredY AS INTEGER



DIM SHARED SkidThreshold AS SINGLE
DIM SHARED SkidSize AS INTEGER
DIM SHARED SkidDecay AS SINGLE
DIM SHARED MaxSpeed AS INTEGER
DIM SHARED GrassSpeed AS INTEGER
DIM SHARED GrassDamage AS SINGLE
DIM SHARED FloodDamage AS SINGLE
DIM SHARED BuildingDamage AS SINGLE
DIM SHARED MudDamage AS SINGLE
DIM SHARED RepairSpeed AS SINGLE
DIM SHARED Acceleration AS SINGLE
DIM SHARED Braking AS SINGLE
DIM SHARED CarFile AS STRING

DIM SHARED Family AS INTEGER
DIM SHARED Model AS INTEGER
DIM SHARED FamilyName AS STRING
DIM SHARED PlayerName AS STRING

REDIM SHARED Points(1) AS INTEGER
REDIM SHARED PlayerTime(0) AS SINGLE
REDIM SHARED PlayerCar(0) AS INTEGER


DIM SHARED Who$
DIM SHARED TheirCarFamily$
DIM SHARED TheirCar$
DIM SHARED TheirTime$
DIM SHARED Beaten AS INTEGER
DIM SHARED Skip AS INTEGER

DIM SHARED OnRoad AS INTEGER
DIM SHARED SafeSpeed AS INTEGER

DIM SHARED SpriteJump AS INTEGER
DIM SHARED JumpDecay AS INTEGER

DIM SHARED IsSuccessfulFinish AS INTEGER

RANDOMIZE TIMER

SCREEN 9
CLS

CT "Please wait... initialising program", 12
LoadTrackTiles

GetNoOfTracks

TimeTaken = 999.99

PlayerName = "Player 1"
TrackFileName = "Track1"

Car = 11
Family = 1
Model = 1
CarData

FamilyName = "Sports car"
SpriteJump = 0


LoadFENums


MainMenu



END

SUB CarData
CarColour = 5
SELECT CASE Car
CASE 11
CarName = "M5"
MaxSpeed = 30
GrassSpeed = 15
GrassDamage = .15
FloodDamage = .3
MudDamage = .01
BuildingDamage = 15
RepairSpeed = .5
Acceleration = 2
Braking = 2.5
SkidThreshold = 13
SkidSize = 3
SkidDecay = 2
CarFile = "Sal"
CarColour = 4

CASE 12
CarName = "Virage"
MaxSpeed = 33
GrassSpeed = 12
GrassDamage = .19
FloodDamage = .39
MudDamage = .02
BuildingDamage = 19
RepairSpeed = .3
Acceleration = 3
Braking = 3.4
SkidThreshold = 17
SkidSize = 2.5
SkidDecay = 2
CarFile = "Sal"
CarColour = 7

CASE 13
CarName = "Capri 3.0S"
MaxSpeed = 26
GrassSpeed = 22
GrassDamage = .11
FloodDamage = .2
MudDamage = .01
BuildingDamage = 13
RepairSpeed = 2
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
GrassDamage = .2
FloodDamage = .5
MudDamage = .04
BuildingDamage = 23
RepairSpeed = .3
Acceleration = 1.8
Braking = 1.6
SkidThreshold = 22
SkidSize = 1
SkidDecay = 2.7
CarFile = "Sal"
CarColour = 1

CASE 15
CarName = "Charger SE"
MaxSpeed = 34
GrassSpeed = 24
GrassDamage = .11
FloodDamage = .2
MudDamage = .01
BuildingDamage = 13
RepairSpeed = .4
Acceleration = 4
Braking = 1.6
SkidThreshold = 10
SkidSize = 4
SkidDecay = 1.6
CarFile = "Sal"
CarColour = 6

CASE 16
CarName = "Cosworth"
MaxSpeed = 29
GrassSpeed = 27
GrassDamage = .09
FloodDamage = .19
MudDamage = .01
BuildingDamage = 14
RepairSpeed = .6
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
GrassDamage = .35
FloodDamage = .8
MudDamage = .05
BuildingDamage = 35
RepairSpeed = .2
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
GrassDamage = .55
FloodDamage = 1.9
MudDamage = .09
BuildingDamage = 29
RepairSpeed = .1
Acceleration = 4.2
Braking = 5

SkidThreshold = 28
SkidSize = 3
SkidDecay = 5
CarFile = "Sup"
CarColour = 1

CASE 23
CarName = "959"
MaxSpeed = 39
GrassSpeed = 28
GrassDamage = .23
FloodDamage = .7
MudDamage = .03
BuildingDamage = 35
RepairSpeed = .05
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
GrassDamage = .06
FloodDamage = .2
MudDamage = .01
BuildingDamage = 28
RepairSpeed = .4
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
GrassDamage = .55
FloodDamage = 1.3
MudDamage = .09
BuildingDamage = 45
RepairSpeed = .1
Acceleration = 4.2
Braking = 5

SkidThreshold = 32
SkidSize = 2
SkidDecay = 8
CarFile = "Sup"
CarColour = 7

CASE 26
CarName = "512TR"
MaxSpeed = 38
GrassSpeed = 10
GrassDamage = .65
FloodDamage = 1.9
MudDamage = .1
BuildingDamage = 55
RepairSpeed = .2
Acceleration = 5
Braking = 3

SkidThreshold = 30
SkidSize = 1.5
SkidDecay = 7
CarFile = "Sup"
CarColour = 4

CASE 31
CarName = "Senator"
MaxSpeed = 27
GrassSpeed = 17
GrassDamage = .12
FloodDamage = .25
MudDamage = .01
BuildingDamage = 14
RepairSpeed = 1
Acceleration = 1.3
Braking = 1.6

SkidThreshold = 15
SkidSize = 4
SkidDecay = 1.5
CarFile = "Sal"
CarColour = 1

CASE 32
CarName = "Granada"
MaxSpeed = 25
GrassSpeed = 24
GrassDamage = .06
FloodDamage = .18
MudDamage = .005
BuildingDamage = 11
RepairSpeed = 2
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
GrassDamage = .11
FloodDamage = .21
MudDamage = .01
BuildingDamage = 12
RepairSpeed = .6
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
GrassDamage = .09
FloodDamage = .17
MudDamage = .01
BuildingDamage = 9
RepairSpeed = .5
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
GrassDamage = .14
FloodDamage = .27
MudDamage = .011
BuildingDamage = 13
RepairSpeed = .9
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
GrassDamage = .19
FloodDamage = .3
MudDamage = .025
BuildingDamage = 19
RepairSpeed = .7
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
GrassDamage = .05
FloodDamage = .14
MudDamage = .001
BuildingDamage = 9
RepairSpeed = .2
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
GrassDamage = .04
FloodDamage = .13
MudDamage = .001
BuildingDamage = 8
RepairSpeed = .23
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
GrassDamage = .07
FloodDamage = .18
MudDamage = .003
BuildingDamage = 10
RepairSpeed = .19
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
GrassDamage = .1
FloodDamage = .19
MudDamage = .004
BuildingDamage = 15
RepairSpeed = .1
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
GrassDamage = .02
FloodDamage = .11
MudDamage = .001
BuildingDamage = 6
RepairSpeed = .6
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
GrassDamage = .03
FloodDamage = .14
MudDamage = .002
BuildingDamage = 7
RepairSpeed = .7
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 7
RepairSpeed = .05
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 8
RepairSpeed = .08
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 5
RepairSpeed = .07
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 3
RepairSpeed = .11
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 9
RepairSpeed = .03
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
GrassDamage = 0
FloodDamage = 0
MudDamage = 0
BuildingDamage = 11
RepairSpeed = .04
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
GrassDamage = 0
FloodDamage = .08
MudDamage = 0
BuildingDamage = 16
RepairSpeed = .3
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
GrassDamage = 0
FloodDamage = .09
MudDamage = 0
BuildingDamage = 18
RepairSpeed = .4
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
GrassDamage = 0
FloodDamage = .09
MudDamage = 0
BuildingDamage = 19
RepairSpeed = .4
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
GrassDamage = 0
FloodDamage = .12
MudDamage = 0
BuildingDamage = 21
RepairSpeed = 1.5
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
GrassDamage = 0
FloodDamage = .13
MudDamage = 0
BuildingDamage = 26
RepairSpeed = .25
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
GrassDamage = 0
FloodDamage = .18
MudDamage = 0
BuildingDamage = 19
RepairSpeed = 1.4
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

OnRoad = 0
JumpDecay = JumpDecay - 1
IF SpriteJump > 100 THEN SpriteJump = 100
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

TrackTile = Track(X + 5, Y + 3)

IF Invincible = 0 THEN

    IF POINT(320, 175) = 2 THEN
        Damage = Damage + GrassDamage
        IF Speed > GrassSpeed THEN Speed = GrassSpeed
    ELSEIF TrackTile >= 13 AND TrackTile < 17 THEN
        JumpDecay = (7 + (Speed / 11))
        Invincible = -1
    ELSEIF TrackTile >= 23 AND TrackTile < 29 OR TrackTile >= 60 AND TrackTile < 64 THEN
        LOCATE 2, 5
        PRINT "You crashed on the cliffs!                               "
        YAccel = 0
        XAccel = 0
        Crash = -1
        Damage = 100
        Speed = 0
    ELSEIF TrackTile >= 29 AND TrackTile < 33 THEN
        Damage = Damage + BuildingDamage
        IF Bounce > 5 THEN
            Bounce = 1
            StoredX = -XAccel
            StoredY = -YAccel
        END IF
    ELSEIF TrackTile >= 34 AND TrackTile < 44 THEN
        LOCATE 2, 5
        PRINT "Splash!  You drove into the water."
        YAccel = 0
        XAccel = 0
        Crash = -1
        Damage = 100
        Speed = 0
    ELSEIF TrackTile >= 44 AND TrackTile < 54 THEN
        Damage = Damage + MudDamage
        YAccel = YAccel + INT(RND * 4 - 2.2)
        XAccel = XAccel + INT(RND * 4 - 2.2)
    ELSEIF TrackTile >= 57 AND TrackTile < 60 THEN
        IF Speed > 0 THEN Damage = Damage - RepairSpeed
        IF Speed = 0 THEN Damage = Damage - (RepairSpeed * 5)
        IF Damage < 0 THEN Damage = 0
    ELSEIF TrackTile >= 64 THEN
        Damage = Damage + BuildingDamage
        IF Bounce > 5 THEN
            Bounce = 1
            StoredX = -XAccel
            StoredY = -YAccel
        END IF
    END IF


    IF Damage > 100 THEN
        LOCATE 2, 5
        PRINT "Your car is wrecked!                                              "
        YAccel = 0
        XAccel = 0
        Crash = -1
        Damage = 100
        Speed = 0
        PrintNums 480, 100, 100, -1
        LINE (20, 100)-(100, 120), 0, BF
        PrintNums 20, 100, 0, 0
    END IF

END IF

FOR i = 0 TO 10
    IF X + 5 = Checkpoints(i, 0) AND Y + 3 = Checkpoints(i, 1) THEN Checkpoints(i, 2) = -1
NEXT i

IF X + 5 = Finish(0) AND Y + 3 = Finish(1) THEN
    Temp = -1
    FOR i = 0 TO 10
        IF Checkpoints(i, 2) = 0 THEN Temp = 0
    NEXT i

    IF Temp <> 0 THEN
        LOCATE 2, 5
        COLOR 15
        PRINT "Brilliant!  You reached the finish!"
        YAccel = 0
        XAccel = 0
        Crash = -1
        Damage = 0
        IsSuccessfulFinish = 1
        Speed = 0
    END IF
END IF

END SUB

SUB CT (Text$, Row)
LOCATE Row, 40 - (LEN(Text$) / 2)
PRINT Text$
END SUB

SUB DrawBorder
LINE (0, 0)-(590, 60), BorderColour, BF
LINE (0, 0)-(120, 290), BorderColour, BF
LINE (460, 60)-(590, 290), BorderColour, BF
LINE (0, 290)-(590, 350), BorderColour, BF
LINE (120, 60)-(460, 290), 15, B

LINE (39, 139)-(61, 241), 15, B
LINE (69, 139)-(91, 241), 15, B

LINE (499, 139)-(531, 241), 15, B

END SUB

SUB DrawTrack

DIM TileNumber AS INTEGER
DIM XOffs AS INTEGER
DIM YOffs AS INTEGER

FOR A = 1 TO 8

        XOffs = (A * 60) - X2 + 20
        IF XOffs >= 0 AND XOffs < 580 THEN

            FOR b = 1 TO 5
                    YOffs = (b * 60) - Y2
                    TileNumber = Track(A + X, b + Y)

                    IF YOffs >= 0 AND YOffs < 290 THEN
                   
                        IF TileNumber = 0 THEN
                            LINE (XOffs, YOffs)-(XOffs + 60, YOffs + 60), 2, BF
                        ELSE
                            IF TileNumber < 30 THEN
                                PUT (XOffs, YOffs), TileBlockA(0, TileNumber), PSET
                            ELSE
                                PUT (XOffs, YOffs), TileBlockB(0, TileNumber - 30), PSET
                            END IF
                        END IF
                    END IF
                   
            NEXT b
        END IF
NEXT A
END SUB

SUB DrawVehicle

IF Angle = 0 THEN
PUT (310, 165), Mask0, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask0, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car0, XOR
END IF

IF Angle = 45 THEN
PUT (310, 165), Mask45, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask45, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car45, XOR
END IF

IF Angle = 90 THEN
PUT (310, 165), Mask90, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask90, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car90, XOR
END IF

IF Angle = 135 THEN
PUT (310, 165), Mask135, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask135, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car135, XOR
END IF

IF Angle = 180 THEN
PUT (310, 165), Mask180, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask180, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car180, XOR
END IF

IF Angle = 225 THEN
PUT (310, 165), Mask225, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask225, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car225, XOR
END IF

IF Angle = 270 THEN
PUT (310, 165), Mask270, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask270, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car270, XOR
END IF

IF Angle = 315 THEN
PUT (310, 165), Mask315, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Mask315, AND
PUT (310 - SpriteJump, 165 - SpriteJump), Car315, XOR
END IF

IF Damage > 55 THEN
FOR A = 1 TO (Damage * 2) - 110
        PSET ((320 - (Damage / 2)) + INT(RND * Damage), (175 - (Damage / 2)) + INT(RND * (Damage))), 7 + INT(RND * 1)
NEXT A
END IF

IF Damage > 75 THEN
FOR A = 1 TO Damage - 70
        PSET (305 + INT(RND * 30), 160 + INT(RND * 30)), 12
NEXT A
END IF

IF Damage > 85 THEN
FOR A = 1 TO Damage - 60
        PSET (305 + INT(RND * 30), 160 + INT(RND * 30)), 14
NEXT A
END IF
END SUB

SUB Explosion
ExplodeLength = ExplodeLength + 1
IF ExplodeLength > 125 THEN ExplodeLength = 125
FOR c = 0 TO 360 STEP 5
DRAW "M320, 175"
IF ExplodeLength <= 65 THEN
DRAW "C12"
DRAW "TA" + STR$(c) + "NU" + STR$(ExplodeLength)
DRAW "TA" + STR$(360 - c)
END IF

IF ExplodeLength - 35 > 0 AND ExplodeLength - 35 < 65 THEN
DRAW "C14"
DRAW "TA" + STR$(c) + "NU" + STR$(INT(ExplodeLength - 35))
DRAW "TA" + STR$(360 - c)
END IF
IF ExplodeLength - 60 > 0 THEN
DRAW "C15"
DRAW "TA" + STR$(c) + "NU" + STR$(INT(ExplodeLength - 60))
DRAW "TA" + STR$(360 - c)
END IF

NEXT c
COLOR 7
END SUB

SUB GetFamilyName
SELECT CASE Family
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

FUNCTION GetKey%

    k$ = UCASE$(INKEY$)
    IF Crash <> 0 AND k$ <> "" THEN GetKey% = KeyActionQuit%: EXIT FUNCTION

    SELECT CASE k$
        CASE "Q":
            GetKey% = KeyActionQuit%
        CASE CHR$(27):
            GetKey% = KeyActionQuit%
        CASE CHR$(0) + "H":
            GetKey% = KeyActionUp%
        CASE CHR$(0) + "P":
            GetKey% = KeyActionDown%
        CASE CHR$(0) + "K":
            GetKey% = KeyActionLeft%
        CASE CHR$(0) + "M":
            GetKey% = KeyActionRight%
    END SELECT
END FUNCTION

SUB GetNoOfTracks
NoOfTracks = 0
OPEN "TRACKS/Tracks.txt" FOR INPUT AS #1
DO WHILE EOF(1) = 0
LINE INPUT #1, filenam$
IF NOT LEFT$(filenam$, 1) = " " OR filenam$ = "" THEN NoOfTracks = NoOfTracks + 1
LOOP
CLOSE #1

END SUB

SUB InitScreen
CLS
COLOR 7, 0
END SUB

SUB LoadCar
SCREEN 9, 0, 1, 0
CLS
OffSet = VARPTR(Car0(0))
Segment = VARSEG(Car0(0))
DEF SEG = Segment
BLOAD "CARSPRT/" + CarFile + "_0.CAR", OffSet

OffSet = VARPTR(Car45(0))
Segment = VARSEG(Car45(0))
DEF SEG = Segment
BLOAD "CARSPRT/" + CarFile + "_45.CAR", OffSet

FOR i = 0 TO 1
IF i = 0 THEN PUT (0, 0), Car0, PSET
IF i = 1 THEN PUT (0, 0), Car45, PSET

FOR cx = 0 TO 20
        FOR cy = 0 TO 20
        cz = POINT(cx, 20 - cy)
        PSET (cx + 25, cy), cz

        NEXT cy
NEXT cx

FOR cx = 0 TO 20
        FOR cy = 0 TO 20
        cz = POINT(cx, cy)
        PSET (cy + 50, cx), cz

        NEXT cy
NEXT cx

IF i = 0 THEN
FOR cx = 0 TO 20
        FOR cy = 0 TO 20
        cz = POINT(cx, 20 - cy)
        PSET (cy + 75, cx), cz

        NEXT cy
NEXT cx
END IF
IF i = 1 THEN
FOR cx = 0 TO 20
        FOR cy = 0 TO 20
        cz = POINT(20 - cx, cy)
        PSET (cx + 75, cy), cz

        NEXT cy
NEXT cx
END IF
FOR cx = 0 TO 96
        FOR cy = 0 TO 20
        cz = POINT(cx, cy)
        IF cz = 5 THEN PSET (cx, cy), CarColour
        IF cz = 13 THEN PSET (cx, cy), CarColour + 8
        NEXT cy
NEXT cx
IF i = 0 THEN GET (0, 0)-(20, 20), Car0
IF i = 1 THEN GET (0, 0)-(20, 20), Car45
IF i = 0 THEN GET (25, 0)-(45, 20), Car180
IF i = 1 THEN GET (25, 0)-(45, 20), Car135
IF i = 0 THEN GET (50, 0)-(70, 20), Car270
IF i = 1 THEN GET (50, 0)-(70, 20), Car225
IF i = 0 THEN GET (75, 0)-(95, 20), Car90
IF i = 1 THEN GET (75, 0)-(95, 20), Car315
NEXT i
DEF SEG
SCREEN 9, 0, 1, 0
CLS
PUT (0, 0), Car0, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask0

PUT (0, 0), Car45, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask45

PUT (0, 0), Car90, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask90

PUT (0, 0), Car135, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask135

PUT (0, 0), Car180, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask180

PUT (0, 0), Car225, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask225

PUT (0, 0), Car270, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15
        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask270

PUT (0, 0), Car315, PSET
FOR A = 0 TO 20
        FOR b = 0 TO 20
                IF POINT(A, b) = 0 THEN PSET (A, b), 11
                IF POINT(A, b) <> 0 AND POINT(A, b) <> 11 THEN PSET (A, b), 0
                IF POINT(A, b) = 11 THEN PSET (A, b), 15

        NEXT b
NEXT A
GET (0, 0)-(20, 20), Mask315

END SUB

SUB LoadFENums

OffSet = VARPTR(NumTime(0))
Segment = VARSEG(NumTime(0))
DEF SEG = Segment
BLOAD "FRONTEND/TIME.FE", OffSet

OffSet = VARPTR(NumSeconds(0))
Segment = VARSEG(NumSeconds(0))
DEF SEG = Segment
BLOAD "FRONTEND/SECONDS.FE", OffSet

OffSet = VARPTR(Num1(0))
Segment = VARSEG(Num1(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_1.FE", OffSet

OffSet = VARPTR(Num2(0))
Segment = VARSEG(Num2(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_2.FE", OffSet

OffSet = VARPTR(Num3(0))
Segment = VARSEG(Num3(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_3.FE", OffSet

OffSet = VARPTR(Num4(0))
Segment = VARSEG(Num4(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_4.FE", OffSet

OffSet = VARPTR(Num5(0))
Segment = VARSEG(Num5(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_5.FE", OffSet

OffSet = VARPTR(Num6(0))
Segment = VARSEG(Num6(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_6.FE", OffSet

OffSet = VARPTR(Num7(0))
Segment = VARSEG(Num7(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_7.FE", OffSet

OffSet = VARPTR(Num8(0))
Segment = VARSEG(Num8(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_8.FE", OffSet

OffSet = VARPTR(Num9(0))
Segment = VARSEG(Num9(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_9.FE", OffSet

OffSet = VARPTR(Num0(0))
Segment = VARSEG(Num0(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_0.FE", OffSet

OffSet = VARPTR(NumFS(0))
Segment = VARSEG(NumFS(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_FS.FE", OffSet

OffSet = VARPTR(NumPC(0))
Segment = VARSEG(NumPC(0))
DEF SEG = Segment
BLOAD "FRONTEND/NUM_PC.FE", OffSet

OffSet = VARPTR(NumSpeed(0))
Segment = VARSEG(NumSpeed(0))
DEF SEG = Segment
BLOAD "FRONTEND/SPEED.FE", OffSet

OffSet = VARPTR(NumDamage(0))
Segment = VARSEG(NumDamage(0))
DEF SEG = Segment
BLOAD "FRONTEND/DAMAGE.FE", OffSet

OffSet = VARPTR(CompassN(0))
Segment = VARSEG(CompassN(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_N.FE", OffSet

OffSet = VARPTR(CompassS(0))
Segment = VARSEG(CompassS(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_S.FE", OffSet

OffSet = VARPTR(CompassE(0))
Segment = VARSEG(CompassE(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_E.FE", OffSet

OffSet = VARPTR(CompassW(0))
Segment = VARSEG(CompassW(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_W.FE", OffSet

OffSet = VARPTR(CompassNE(0))
Segment = VARSEG(CompassNE(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_NE.FE", OffSet

OffSet = VARPTR(CompassSE(0))
Segment = VARSEG(CompassSE(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_SE.FE", OffSet

OffSet = VARPTR(CompassNW(0))
Segment = VARSEG(CompassNW(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_NW.FE", OffSet

OffSet = VARPTR(CompassSW(0))
Segment = VARSEG(CompassSW(0))
DEF SEG = Segment
BLOAD "FRONTEND/COMP_SW.FE", OffSet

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
FOR A = 0 TO 80
        FOR b = 0 TO 80
        GET #1, c, Track(A, b)
        IF Track(A, b) > 0 AND Track(A, b) < 13 THEN PSET (A + X1, b + Y1), 0
        IF Track(A, b) > 16 AND Track(A, b) < 22 THEN PSET (A + X1, b + Y1), 0

        IF Track(A, b) > 12 AND Track(A, b) < 17 THEN PSET (A + X1, b + Y1), 10
        IF Track(A, b) > 22 AND Track(A, b) < 29 THEN PSET (A + X1, b + Y1), 7
        IF Track(A, b) > 28 AND Track(A, b) < 33 THEN PSET (A + X1, b + Y1), 4
        IF Track(A, b) > 33 AND Track(A, b) < 44 THEN PSET (A + X1, b + Y1), 1
        IF Track(A, b) > 43 AND Track(A, b) < 54 THEN PSET (A + X1, b + Y1), 6
        IF Track(A, b) > 53 AND Track(A, b) < 58 THEN PSET (A + X1, b + Y1), 0
        IF Track(A, b) > 57 AND Track(A, b) < 60 THEN PSET (A + X1, b + Y1), 5
        c = c + 2
        NEXT b
NEXT A
PSET (Start(0) + X1, Start(1) + Y1), 11
PSET (Finish(0) + X1, Finish(1) + Y1), 15
FOR A = 0 TO 10
IF Checkpoints(A, 0) > 0 AND Checkpoints(A, 1) > 0 THEN PSET (Checkpoints(A, 0) + X1, Checkpoints(A, 1) + Y1), 3
NEXT A
CLOSE #1
END SUB

SUB LoadTrackTiles

DIM OffSet AS INTEGER
DIM Segment AS INTEGER

LOCATE 16, 10

    FOR i = 1 TO 59
        PRINT ".";

        IF i < 30 THEN
            OffSet = VARPTR(TileBlockA(0, i))
            Segment = VARSEG(TileBlockA(0, i))
        ELSE
            OffSet = VARPTR(TileBlockB(0, i - 30))
            Segment = VARSEG(TileBlockB(0, i - 30))
        END IF

        DEF SEG = Segment
        BLOAD "TILES2/Track_" + LTRIM$(RTRIM$(STR$(i))) + ".TL", OffSet

    NEXT i

END SUB

SUB MainMenu

FOR A = 0 TO 20
    k$ = INKEY$
NEXT A

IF Family < 6 THEN CarData

Menu:
CLS

PrintMenuOptions

PrintMenuDetails
LoadTrackSmall
PrintMenuDetails

DO

    k$ = UCASE$(INKEY$)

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
            Family = Family + 1
            IF Family > 6 THEN Family = 1
            GetFamilyName
            Model = 1
            TempString$ = LTRIM$(RTRIM$(STR$(Family))) + LTRIM$(RTRIM$(STR$(Model)))
            Car = VAL(TempString$)
            CarData
            PrintMenuDetails

        CASE "C"
            Model = Model + 1
            IF Model > 6 THEN Model = 1
            TempString$ = LTRIM$(RTRIM$(STR$(Family))) + LTRIM$(RTRIM$(STR$(Model)))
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
      
        Y2 = Y2 + YAccel
        IF Y2 < 0 THEN Y = Y - 1: Y2 = Y2 + 59
        IF Y2 > 59 THEN Y = Y + 1: Y2 = Y2 - 59

        X2 = X2 + XAccel
        IF X2 < 0 THEN X = X - 1: X2 = X2 + 59
        IF X2 > 59 THEN X = X + 1: X2 = X2 - 59

        IF X > 74 THEN X = 74: X2 = 59
        IF X < 0 THEN X = 0: X2 = 0
        IF Y > 74 THEN Y = 74: Y2 = 59
        IF Y < 0 THEN Y = 0: Y2 = 0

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

SUB PrintDash
        IF Crash = 0 THEN
            PUT (20, 80), NumSpeed, PSET
            PrintNums 20, 100, INT(Speed * ScaleFactor), 0
        END IF
       
        LINE (40, 240 - PCSpdMax)-(60, 240 - PCSpdMax), 9
        LINE (70, 240 - PCSpdMaxDam)-(90, 240 - PCSpdMaxDam), 11

        SELECT CASE Angle
        CASE 0
            PUT (120, 300), CompassN, PSET
        CASE 45
            PUT (120, 300), CompassNE, PSET
        CASE 90
            PUT (120, 300), CompassE, PSET
        CASE 135
            PUT (120, 300), CompassSE, PSET
        CASE 180
            PUT (120, 300), CompassS, PSET
        CASE 225
            PUT (120, 300), CompassSW, PSET
        CASE 270
            PUT (120, 300), CompassW, PSET
        CASE 315
            PUT (120, 300), CompassNW, PSET
        END SELECT

        IF Crash = 0 THEN
            PUT (480, 80), NumDamage, PSET
            PrintNums 480, 100, INT(Damage), -1
        END IF
       
        LINE (500, 240 - Damage)-(530, 240 - Damage), 4
'210   310
       
        PUT (170, 310), NumTime, PSET
        TempVal = Time2DP
        PUT (315, 310), NumSeconds, PSET
      
      


END SUB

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
    LOCATE 9, 40
    PRINT "Average damage: ";
    PRINT USING "#.##"; (GrassDamage + FloodDamage + MudDamage + BuildingDamage) / 4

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

SUB PrintNums (XOffset AS INTEGER, YOffset AS INTEGER, Number AS SINGLE, UsePercent AS INTEGER)
TempString2$ = LTRIM$(RTRIM$(STR$(Number)))
FOR e = 1 TO LEN(TempString2$)
IF MID$(TempString2$, e, 1) = "1" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num1, PSET
IF MID$(TempString2$, e, 1) = "2" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num2, PSET
IF MID$(TempString2$, e, 1) = "3" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num3, PSET
IF MID$(TempString2$, e, 1) = "4" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num4, PSET
IF MID$(TempString2$, e, 1) = "5" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num5, PSET
IF MID$(TempString2$, e, 1) = "6" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num6, PSET
IF MID$(TempString2$, e, 1) = "7" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num7, PSET
IF MID$(TempString2$, e, 1) = "8" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num8, PSET
IF MID$(TempString2$, e, 1) = "9" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num9, PSET
IF MID$(TempString2$, e, 1) = "0" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num0, PSET
IF MID$(TempString2$, e, 1) = "." THEN PUT (XOffset + ((e - 1) * 20), YOffset), NumFS, PSET
NEXT e
IF UsePercent <> 0 THEN PUT (XOffset + (e * 20), YOffset), NumPC, PSET
END SUB

SUB PrintNums2 (XOffset AS INTEGER, YOffset AS INTEGER, TempString2 AS STRING)

FOR e = 1 TO LEN(TempString2)
IF MID$(TempString2, e, 1) = "1" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num1, PSET
IF MID$(TempString2, e, 1) = "2" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num2, PSET
IF MID$(TempString2, e, 1) = "3" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num3, PSET
IF MID$(TempString2, e, 1) = "4" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num4, PSET
IF MID$(TempString2, e, 1) = "5" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num5, PSET
IF MID$(TempString2, e, 1) = "6" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num6, PSET
IF MID$(TempString2, e, 1) = "7" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num7, PSET
IF MID$(TempString2, e, 1) = "8" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num8, PSET
IF MID$(TempString2, e, 1) = "9" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num9, PSET
IF MID$(TempString2, e, 1) = "0" THEN PUT (XOffset + ((e - 1) * 20), YOffset), Num0, PSET
IF MID$(TempString2, e, 1) = "." THEN PUT (XOffset + ((e - 1) * 20), YOffset), NumFS, PSET
NEXT e

END SUB

SUB RandomTrack
Temp = INT(RND * (NoOfTracks - 1)) + 1
OPEN "TRACKS/Tracks.txt" FOR INPUT AS #1
FOR A = 1 TO Temp
LINE INPUT #1, TempString$
NEXT A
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
SCREEN 9, 0, 0, 0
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
FOR A = 0 TO 80
        FOR b = 0 TO 80
        GET #1, c, Track(A, b)
        c = c + 2
        NEXT b
NEXT A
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
FOR b = 1 TO 12
        IF Skip = 0 THEN INPUT #1, Who$, TheirCarFamily$, TheirCar$, TheirTime$
        Skip = 0
        IF PlayerTime(0) < VAL(LEFT$(TheirTime$, 6)) AND Beaten = 0 THEN
        PRINT #2, PlayerName
        PRINT #2, FamilyName
        PRINT #2, CarName
        PRINT #2, USING "###.##"; PlayerTime(0)
        COLOR 12
        PRINT LTRIM$(RTRIM$(STR$(b))) + ".";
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
IF Skip = 0 THEN PRINT LTRIM$(RTRIM$(STR$(b))) + "."; Who$; TAB(30); TheirTime$;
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
NEXT b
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
Y2 = 30
Crash = 0
Speed = 0
Angle = 0
Damage = 0
SkidX = 0
SkidY = 0
TurnDecay = 0
LoadCar
ReadTrackData

X = Start(0) - 5
Y = Start(1) - 3

IsSuccessfulFinish = 0

SkidCheck = TIMER

InitScreen
RunGame

END SUB

SUB RunGame

        DIM KeyAction AS INTEGER

        SCREEN 9, 0, 0, 1

        DrawTrack
        DrawBorder
        DrawVehicle
        PCOPY 0, 1

        StartLights
        StartTime = TIMER

        DIM Frames AS LONG
        DIM TStart AS SINGLE
        TStart = TIMER

DO
        Frames = Frames + 1
        IF Frames MOD 30 = 0 THEN
            Fps = Frames / (TIMER - TStart)
       
            LOCATE 1, 76
            COLOR 12
            PRINT "FPS:";
            LOCATE 2, 75
            PRINT USING "##.#"; Fps

            TStart = TIMER
            Frames = 0

        END IF

        IF Crash = 0 THEN
            DrawTrack
            DrawBorder
        END IF
       
        PrintDash
        KeyAction = GetKey
        UseInput KeyAction
       
        IF Crash = 0 THEN CheckSurface: DrawVehicle
        IF Damage = 100 THEN Explosion
       
        PCOPY 0, 1
        IF Crash <> 0 THEN Speed = 0
        IF Crash <> 0 THEN Angle = 0
        MovePlayer

LOOP UNTIL KeyAction = KeyActionQuit%

IF IsSuccessfulFinish = 0 THEN TimeTaken = 9999.99

SCREEN 9, 0, 0, 0


RecordTimes

MainMenu
END SUB

SUB SmallReset
WIDTH 80, 25
Bounce = 6
Invincible = 0
RANDOMIZE TIMER
X2 = 30
Y2 = 30
Crash = 0
Speed = 0
Angle = 0
Damage = 0
SkidX = 0
SkidY = 0
TurnDecay = 0
LoadCar
ReadTrackData
ExplodeLength = 0
X = Start(0) - 5
Y = Start(1) - 3
SkidCheck = TIMER
InitScreen
RunGame

END SUB

SUB StartLights
FOR b = 0 TO 4
LINE (10, 5)-(180, 55), 0, BF
FOR A = 0 TO (120 - (b * 30)) STEP 30
LINE (20 + A, 10)-(40 + A, 50), 12, BF
NEXT A
PCOPY 0, 1
PauseMe .2
NEXT b

FOR b = 0 TO 4
LINE (10, 5)-(180, 55), 0, BF
FOR A = 0 TO (0 + (b * 30)) STEP 30
LINE (20 + A, 10)-(40 + A, 50), 14, BF
NEXT A
PCOPY 0, 1
PauseMe .2
NEXT b

PauseMe .3

FOR A = 0 TO 120 STEP 30
LINE (20 + A, 10)-(40 + A, 50), 10, BF
NEXT A
PCOPY 0, 1
PauseMe .1
END SUB

FUNCTION Time2DP

TempString$ = LTRIM$(RTRIM$(STR$(TimeTaken)))
IF VAL(TempString$) = INT(VAL(TempString$)) THEN TempString$ = TempString$ + ".0000"
TempString$ = LEFT$(TempString$, 5)
PrintNums2 210, 310, TempString$

END FUNCTION

SUB UseInput (KeyAction AS INTEGER)
SafeSpeed = 0
IF SpriteJump = 0 THEN
    IF Bounce > 5 THEN
        IF PCSpdMaxDam <> 100 THEN SafeSpeed = -1
        IF KeyAction = KeyActionUp% THEN Speed = Speed + Acceleration: IF Speed > (MaxSpeed - (Damage / 6)) AND SafeSpeed = 0 THEN Speed = (MaxSpeed - (Damage / 6)): Damage = Damage + .35
        IF KeyAction = KeyActionDown% THEN Speed = Speed - Braking: IF Speed < 0 THEN Speed = 0
    END IF

    IF Speed > (MaxSpeed - (Damage / 6)) THEN Speed = (MaxSpeed - (Damage / 6))

    IF KeyAction = KeyActionRight% THEN
        IF TIMER - SkidCheck > .15 THEN
            PreviousAngle = Angle
            SkidCheck = TIMER
        END IF

        Angle = Angle + 45
        IF Angle > 315 THEN Angle = 0
        MakeSkid
    END IF

    IF KeyAction = KeyActionLeft% THEN
        IF TIMER - SkidCheck > .15 THEN
            PreviousAngle = Angle
            SkidCheck = TIMER
        END IF

        Angle = Angle - 45
        IF Angle < 0 THEN Angle = 315
        MakeSkid
    END IF
END IF

SELECT CASE Angle
    CASE 0:
        YAccel = -Speed
        XAccel = 0
    CASE 45:
        YAccel = -Speed / 2
        XAccel = Speed / 2
    CASE 90:
        YAccel = 0
        XAccel = Speed
    CASE 135:
        YAccel = Speed / 2
        XAccel = Speed / 2
    CASE 180:
        YAccel = Speed
        XAccel = 0
    CASE 225:
        YAccel = Speed / 2
        XAccel = -Speed / 2
    CASE 270:
        YAccel = 0
        XAccel = -Speed
    CASE 315:
        YAccel = -Speed / 2
        XAccel = -Speed / 2
END SELECT

IF INT(TurnDecay) > 0 THEN
    SELECT CASE PreviousAngle
    CASE 0:
        SkidY = -TurnDecay: SkidX = 0
    CASE 45:
        SkidY = -TurnDecay / 2: SkidX = TurnDecay / 2
    CASE 90:
        SkidY = 0: SkidX = TurnDecay
    CASE 135:
        SkidY = TurnDecay / 2: SkidX = TurnDecay / 2
    CASE 180:
        SkidY = TurnDecay: SkidX = 0
    CASE 225:
        SkidY = TurnDecay / 2: SkidX = -TurnDecay / 2
    CASE 270:
        SkidY = 0: SkidX = -TurnDecay
    CASE 315:
        SkidY = -TurnDecay / 2: SkidX = -TurnDecay / 2
    END SELECT
    TurnDecay = TurnDecay / SkidDecay
END IF

IF INT(TurnDecay) <= 0 THEN TurnDecay = 0: SkidX = 0: SkidY = 0

IF Speed > (SkidThreshold / 2) THEN
    XAccel = XAccel + SkidX
    YAccel = YAccel + SkidY
END IF
END SUB

