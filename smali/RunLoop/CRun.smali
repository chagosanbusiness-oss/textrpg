.class public LRunLoop/CRun;
.super Ljava/lang/Object;
.source "CRun.java"


# static fields
.field public static final BASEIDENTIFIER:I = 0x42324547

.field public static final BORDER_ALL:S = 0xfs

.field public static final BORDER_BOTTOM:S = 0x8s

.field public static final BORDER_LEFT:S = 0x1s

.field public static final BORDER_RIGHT:S = 0x2s

.field public static final BORDER_TOP:S = 0x4s

.field public static final COF_CREATEDATSTART:S = 0x8s

.field public static final COF_FIRSTTEXT:S = 0x4s

.field public static final COF_HIDDEN:S = 0x2s

.field public static final COF_NOMOVEMENT:S = 0x1s

.field public static final COLMASK_XMARGIN:S = 0x40s

.field public static final COLMASK_YMARGIN:S = 0x10s

.field public static final DLF_COLMASKCLIPPED:S = 0x20s

.field public static final DLF_DONTUPDATE:S = 0x2s

.field public static final DLF_DONTUPDATECOLMASK:S = 0x10s

.field public static final DLF_DRAWOBJECTS:S = 0x4s

.field public static final DLF_REDRAWLAYER:S = 0x80s

.field public static final DLF_RESTARTLEVEL:S = 0x8s

.field public static final DLF_SKIPLAYER0:S = 0x40s

.field public static final DLF_STARTLEVEL:S = 0x100s

.field public static final FANIDENTIFIER:I = 0x42324641

.field public static final GAMEFLAGS_FIRSTLOOPFADEIN:S = 0x10s

.field public static final GAMEFLAGS_INITIALISING:S = 0x200s

.field public static final GAMEFLAGS_LIMITEDSCROLL:S = 0x4s

.field public static final GAMEFLAGS_LOADONCALL:S = 0x20s

.field public static final GAMEFLAGS_PLAY:S = 0x80s

.field public static final GAMEFLAGS_REALGAME:S = 0x40s

.field public static final GAMEFLAGS_VBLINDEP:S = 0x2s

.field public static final GAME_XBORDER:S = 0x1e0s

.field public static final GAME_YBORDER:S = 0x12cs

.field public static final JOINTIDENTIFIER:I = 0x423296ef

.field public static final LOOPEXIT_APPLETPAUSE:S = 0x66s

.field public static final LOOPEXIT_ENDGAME:S = -0x2s

.field public static final LOOPEXIT_GOTOLEVEL:S = 0x3s

.field public static final LOOPEXIT_NEWGAME:S = 0x4s

.field public static final LOOPEXIT_NEXTLEVEL:S = 0x1s

.field public static final LOOPEXIT_PAUSEGAME:S = 0x5s

.field public static final LOOPEXIT_PREVLEVEL:S = 0x2s

.field public static final LOOPEXIT_QUIT:S = 0x64s

.field public static final LOOPEXIT_RESTART:S = 0x65s

.field public static final MAGNETIDENTIFIER:I = 0x42369856

.field public static final MAX_FRAMERATE:S = 0xas

.field public static final MAX_INTERMEDIATERESULTS:I = 0x80

.field public static final OBJZONE_HEIGHT:I = 0x200

.field public static final OBJZONE_WIDTH:I = 0x200

.field public static final OBSTACLE_LADDER:I = 0x3

.field public static final OBSTACLE_NONE:I = 0x0

.field public static final OBSTACLE_PLATFORM:I = 0x2

.field public static final OBSTACLE_SOLID:I = 0x1

.field public static final OBSTACLE_TRANSPARENT:I = 0x4

.field public static final PARTICULESIDENTIFIER:I = 0x42326af3

.field public static final RH3SCROLLING_REDRAWALL:I = 0x4

.field public static final RH3SCROLLING_REDRAWLAYERS:I = 0x2

.field public static final RH3SCROLLING_REDRAWTOTALCOLMASK:I = 0x8

.field public static final RH3SCROLLING_SCROLL:I = 0x1

.field public static final ROPEANDCHAINIDENTIFIER:I = 0x4232effa

.field public static final TREADMILLIDENTIFIER:I = 0x4232544d

.field public static final WRAP_X:I = 0x1

.field public static final WRAP_XY:I = 0x4

.field public static final WRAP_Y:I = 0x2

.field public static final plMasks:[[B


# instance fields
.field Table_InOut:[S

.field public bOperande:Z

.field public bPaused:Z

.field public bodiesCreated:Ljava/lang/Boolean;

.field private eoglList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LExtensions/CRunExtension;",
            ">;"
        }
    .end annotation
.end field

.field public modalSubapp:LObjects/CCCA;

.field public pauseEOLCount:I

.field public random:Ljava/util/Random;

.field public returnPausedEvent:I

.field public rh2CreationCount:S

.field public rh2Free:S

.field public rh2Free2:S

.field public rh2InputMask:[B

.field public rh2MouseKeys:B

.field public rh2MouseSaveX:I

.field public rh2MouseSaveY:I

.field public rh2NewPlayer:[B

.field public rh2OldPlayer:[B

.field public rh2PauseCompteur:I

.field public rh2PauseTimer:J

.field public rh2PauseVbl:I

.field public rh3CollisionCount:S

.field public rh3DisplayX:I

.field public rh3DisplayY:I

.field public rh3Graine:I

.field public rh3Panic:I

.field public rh3PanicBase:I

.field public rh3PanicPile:I

.field public rh3Scrolling:C

.field public rh3WindowSx:I

.field public rh3WindowSy:I

.field public rh3XMaximum:I

.field public rh3XMaximumKill:I

.field public rh3XMinimum:I

.field public rh3XMinimumKill:I

.field public rh3YMaximum:I

.field public rh3YMaximumKill:I

.field public rh3YMinimum:I

.field public rh3YMinimumKill:I

.field public rh4BackDrawRoutines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LRunLoop/CBackDraw;",
            ">;"
        }
    .end annotation
.end field

.field public rh4Box2DBase:LRunLoop/CRunBaseParent;

.field public rh4Box2DObject:Ljava/lang/Boolean;

.field public rh4Box2DSearched:Ljava/lang/Boolean;

.field public rh4CurToken:I

.field public rh4CurrentFastLoop:Ljava/lang/String;

.field public rh4CurrentForEach:LEvents/CForEach;

.field public rh4CurrentForEach2:LEvents/CForEach;

.field public rh4DemoMode:S

.field public rh4DoUpdate:C

.field public rh4EndOfPause:I

.field public rh4EventCount:I

.field public rh4ExpValue1:LExpressions/CValue;

.field public rh4ExpValue2:LExpressions/CValue;

.field public rh4FakeKey:S

.field public rh4FastLoops:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "LActions/CLoop;",
            ">;"
        }
    .end annotation
.end field

.field public rh4ForEachs:LEvents/CForEach;

.field public rh4FrameRateArray:[I

.field public rh4FrameRatePos:I

.field public rh4FrameRatePrevious:I

.field public rh4KpxReturn:I

.field public rh4LoadCount:I

.field public rh4LoopTheoric:I

.field public rh4MenuEaten:Z

.field public rh4MouseXCenter:I

.field public rh4MouseYCenter:I

.field public rh4MusicFlags:I

.field public rh4MusicHandle:I

.field public rh4MusicLoops:I

.field public rh4MvtTimerCoef:D

.field public rh4ObjectAddCreate:I

.field public rh4ObjectCurCreate:I

.field public rh4OnCloseCount:I

.field public rh4OpeNull:LExpressions/CExp;

.field public rh4Operators:[LExpressions/CExp;

.field public rh4PSaveFilename:Ljava/lang/String;

.field public rh4PauseKey:I

.field public rh4PosOnLoop:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LEvents/CPosOnLoop;",
            ">;"
        }
    .end annotation
.end field

.field public rh4PosPile:I

.field public rh4Results:[LExpressions/CValue;

.field public rh4SaveFrame:I

.field public rh4SaveFrameCount:I

.field public rh4SaveVersion:I

.field public rh4ScrMode:S

.field public rh4TabCounter:I

.field public rh4TimeOut:I

.field public rh4TimerEvents:LRunLoop/TimerEvents;

.field public rh4Tokens:[LExpressions/CExp;

.field public rh4VBLDelta:I

.field public rh4WindowDeltaX:I

.field public rh4WindowDeltaY:I

.field public rhApp:LApplication/CRunApp;

.field public rhDestroyList:[I

.field public rhDestroyPos:S

.field public rhEvFlag:B

.field public rhEvtProg:LEvents/CEventProgram;

.field public rhFrame:LApplication/CRunFrame;

.field public rhFree:S

.field public rhFree4:S

.field public rhGameFlags:S

.field public rhJoystickMask:I

.field public rhLevelSx:I

.field public rhLevelSy:I

.field public rhLoopCount:I

.field public rhMT_MoveStep:I

.field public rhMT_VBLCount:S

.field public rhMT_VBLStep:S

.field public rhMaxOI:I

.field public rhMaxObjects:I

.field public rhMouseUsed:B

.field public rhNObjects:I

.field public rhNPlayers:I

.field public rhObListNext:S

.field public rhObjectList:[LObjects/CObject;

.field public rhOiList:[LRunLoop/CObjInfo;

.field public rhOiListPtr:I

.field public rhPlayer:[B

.field public rhQuit:S

.field public rhQuitBis:S

.field public rhQuitParam:I

.field public rhReturn:I

.field public rhStopFlag:B

.field private rhTempSprColList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LSprites/CSprite;",
            ">;"
        }
    .end annotation
.end field

.field public rhTimer:J

.field public rhTimerDelta:I

.field public rhTimerOld:J

.field public rhVBLDeltaOld:I

.field public rhVBLObjet:I

.field public rhVBLOld:I

.field public rhWindowX:I

.field public rhWindowY:I

.field public spriteGen:LSprites/CSpriteGen;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x5

    new-array v0, v0, [[B

    const/4 v1, 0x4

    new-array v2, v1, [B

    .line 124
    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_4

    aput-object v2, v0, v1

    sput-object v0, LRunLoop/CRun;->plMasks:[[B

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        -0x1t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        -0x1t
        -0x1t
        0x0t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        0x0t
    .end array-data

    :array_4
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    .line 391
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [S

    .line 194
    fill-array-data v0, :array_0

    iput-object v0, p0, LRunLoop/CRun;->Table_InOut:[S

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 223
    iput-object v1, p0, LRunLoop/CRun;->rhPlayer:[B

    const/4 v1, 0x0

    .line 231
    iput-object v1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    new-array v2, v0, [B

    .line 251
    iput-object v2, p0, LRunLoop/CRun;->rh2OldPlayer:[B

    new-array v2, v0, [B

    .line 252
    iput-object v2, p0, LRunLoop/CRun;->rh2NewPlayer:[B

    new-array v0, v0, [B

    .line 253
    iput-object v0, p0, LRunLoop/CRun;->rh2InputMask:[B

    .line 313
    iput-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    const/4 v0, 0x0

    .line 322
    iput-boolean v0, p0, LRunLoop/CRun;->rh4MenuEaten:Z

    .line 328
    iput-object v1, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    const/16 v2, 0xa

    new-array v2, v2, [I

    .line 342
    iput-object v2, p0, LRunLoop/CRun;->rh4FrameRateArray:[I

    .line 349
    iput-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 352
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    .line 357
    iput-object v1, p0, LRunLoop/CRun;->modalSubapp:LObjects/CCCA;

    .line 360
    iput-object v1, p0, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    .line 362
    iput-object v1, p0, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    .line 365
    iput-boolean v0, p0, LRunLoop/CRun;->bPaused:Z

    .line 371
    iput-object v1, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    return-void

    :array_0
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
        0x4s
        0x5s
        0x6s
        0x0s
        0x8s
        0x9s
        0xas
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data
.end method

.method public constructor <init>(LApplication/CRunApp;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [S

    .line 194
    fill-array-data v0, :array_0

    iput-object v0, p0, LRunLoop/CRun;->Table_InOut:[S

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 223
    iput-object v1, p0, LRunLoop/CRun;->rhPlayer:[B

    const/4 v1, 0x0

    .line 231
    iput-object v1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    new-array v2, v0, [B

    .line 251
    iput-object v2, p0, LRunLoop/CRun;->rh2OldPlayer:[B

    new-array v2, v0, [B

    .line 252
    iput-object v2, p0, LRunLoop/CRun;->rh2NewPlayer:[B

    new-array v0, v0, [B

    .line 253
    iput-object v0, p0, LRunLoop/CRun;->rh2InputMask:[B

    .line 313
    iput-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    const/4 v0, 0x0

    .line 322
    iput-boolean v0, p0, LRunLoop/CRun;->rh4MenuEaten:Z

    .line 328
    iput-object v1, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    const/16 v2, 0xa

    new-array v2, v2, [I

    .line 342
    iput-object v2, p0, LRunLoop/CRun;->rh4FrameRateArray:[I

    .line 349
    iput-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 352
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    .line 357
    iput-object v1, p0, LRunLoop/CRun;->modalSubapp:LObjects/CCCA;

    .line 360
    iput-object v1, p0, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    .line 362
    iput-object v1, p0, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    .line 365
    iput-boolean v0, p0, LRunLoop/CRun;->bPaused:Z

    .line 371
    iput-object v1, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    .line 396
    iput-object p1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    .line 397
    iget-object p1, p1, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iput-object p1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    const/16 p1, 0x80

    new-array v1, p1, [LExpressions/CValue;

    .line 400
    iput-object v1, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    new-array v1, p1, [LExpressions/CExp;

    .line 401
    iput-object v1, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 405
    iget-object v2, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    new-instance v3, LExpressions/CValue;

    invoke-direct {v3}, LExpressions/CValue;-><init>()V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 408
    :cond_0
    new-instance p1, LExpressions/EXP_END;

    invoke-direct {p1}, LExpressions/EXP_END;-><init>()V

    iput-object p1, p0, LRunLoop/CRun;->rh4OpeNull:LExpressions/CExp;

    .line 409
    iput v0, p1, LExpressions/CExp;->code:I

    return-void

    :array_0
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
        0x4s
        0x5s
        0x6s
        0x0s
        0x8s
        0x9s
        0xas
        0x0s
        0x0s
        0x0s
        0x0s
        0x0s
    .end array-data
.end method

.method public static compareIntTo(ILExpressions/CValue;S)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "value",
            "pValue2",
            "comp"
        }
    .end annotation

    if-eqz p2, :cond_5

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    const/4 v0, 0x5

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 6489
    :cond_0
    invoke-virtual {p1, p0}, LExpressions/CValue;->lowerThan(I)Z

    move-result p0

    return p0

    .line 6487
    :cond_1
    invoke-virtual {p1, p0}, LExpressions/CValue;->lower(I)Z

    move-result p0

    return p0

    .line 6485
    :cond_2
    invoke-virtual {p1, p0}, LExpressions/CValue;->greaterThan(I)Z

    move-result p0

    return p0

    .line 6483
    :cond_3
    invoke-virtual {p1, p0}, LExpressions/CValue;->greater(I)Z

    move-result p0

    return p0

    .line 6481
    :cond_4
    invoke-virtual {p1, p0}, LExpressions/CValue;->notEqual(I)Z

    move-result p0

    return p0

    .line 6479
    :cond_5
    invoke-virtual {p1, p0}, LExpressions/CValue;->equal(I)Z

    move-result p0

    return p0
.end method

.method public static compareStringToString(Ljava/lang/String;Ljava/lang/String;S)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "str1",
            "str2",
            "comp"
        }
    .end annotation

    .line 6537
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p2, :cond_a

    if-eq p2, v0, :cond_8

    const/4 v1, 0x2

    if-eq p2, v1, :cond_6

    const/4 v1, 0x3

    if-eq p2, v1, :cond_4

    const/4 v1, 0x4

    if-eq p2, v1, :cond_2

    const/4 v1, 0x5

    if-eq p2, v1, :cond_0

    return p1

    :cond_0
    if-lez p0, :cond_1

    const/4 p1, 0x1

    :cond_1
    return p1

    :cond_2
    if-ltz p0, :cond_3

    const/4 p1, 0x1

    :cond_3
    return p1

    :cond_4
    if-gez p0, :cond_5

    const/4 p1, 0x1

    :cond_5
    return p1

    :cond_6
    if-gtz p0, :cond_7

    const/4 p1, 0x1

    :cond_7
    return p1

    :cond_8
    if-eqz p0, :cond_9

    const/4 p1, 0x1

    :cond_9
    return p1

    :cond_a
    if-nez p0, :cond_b

    const/4 p1, 0x1

    :cond_b
    return p1
.end method

.method public static compareTer(IIS)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "value1",
            "value2",
            "comparaison"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_a

    if-eq p2, v1, :cond_8

    const/4 v2, 0x2

    if-eq p2, v2, :cond_6

    const/4 v2, 0x3

    if-eq p2, v2, :cond_4

    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    const/4 v2, 0x5

    if-eq p2, v2, :cond_0

    return v0

    :cond_0
    if-le p0, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :cond_2
    if-lt p0, p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    if-ge p0, p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0

    :cond_6
    if-gt p0, p1, :cond_7

    const/4 v0, 0x1

    :cond_7
    return v0

    :cond_8
    if-eq p0, p1, :cond_9

    const/4 v0, 0x1

    :cond_9
    return v0

    :cond_a
    if-ne p0, p1, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method public static compareTerFloat(FFS)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "value1",
            "value2",
            "comparaison"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_a

    if-eq p2, v1, :cond_8

    const/4 v2, 0x2

    if-eq p2, v2, :cond_6

    const/4 v2, 0x3

    if-eq p2, v2, :cond_4

    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    const/4 v2, 0x5

    if-eq p2, v2, :cond_0

    return v0

    :cond_0
    cmpl-float p0, p0, p1

    if-lez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :cond_2
    cmpl-float p0, p0, p1

    if-ltz p0, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    cmpg-float p0, p0, p1

    if-gez p0, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0

    :cond_6
    cmpg-float p0, p0, p1

    if-gtz p0, :cond_7

    const/4 v0, 0x1

    :cond_7
    return v0

    :cond_8
    cmpl-float p0, p0, p1

    if-eqz p0, :cond_9

    const/4 v0, 0x1

    :cond_9
    return v0

    :cond_a
    cmpl-float p0, p0, p1

    if-nez p0, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method public static compareTo(LExpressions/CValue;LExpressions/CValue;S)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pValue1",
            "pValue2",
            "comp"
        }
    .end annotation

    if-eqz p2, :cond_5

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    const/4 v0, 0x5

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 6427
    :cond_0
    invoke-virtual {p0, p1}, LExpressions/CValue;->greaterThan(LExpressions/CValue;)Z

    move-result p0

    return p0

    .line 6425
    :cond_1
    invoke-virtual {p0, p1}, LExpressions/CValue;->greater(LExpressions/CValue;)Z

    move-result p0

    return p0

    .line 6423
    :cond_2
    invoke-virtual {p0, p1}, LExpressions/CValue;->lowerThan(LExpressions/CValue;)Z

    move-result p0

    return p0

    .line 6421
    :cond_3
    invoke-virtual {p0, p1}, LExpressions/CValue;->lower(LExpressions/CValue;)Z

    move-result p0

    return p0

    .line 6419
    :cond_4
    invoke-virtual {p0, p1}, LExpressions/CValue;->notEqual(LExpressions/CValue;)Z

    move-result p0

    return p0

    .line 6417
    :cond_5
    invoke-virtual {p0, p1}, LExpressions/CValue;->equal(LExpressions/CValue;)Z

    move-result p0

    return p0
.end method

.method public static compareToDouble(LExpressions/CValue;DS)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pValue1",
            "value2",
            "comp"
        }
    .end annotation

    if-eqz p3, :cond_5

    const/4 v0, 0x1

    if-eq p3, v0, :cond_4

    const/4 v0, 0x2

    if-eq p3, v0, :cond_3

    const/4 v0, 0x3

    if-eq p3, v0, :cond_2

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    const/4 v0, 0x5

    if-eq p3, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 6529
    :cond_0
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->greaterThan(D)Z

    move-result p0

    return p0

    .line 6527
    :cond_1
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->greater(D)Z

    move-result p0

    return p0

    .line 6525
    :cond_2
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->lowerThan(D)Z

    move-result p0

    return p0

    .line 6523
    :cond_3
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->lower(D)Z

    move-result p0

    return p0

    .line 6521
    :cond_4
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->notEqual(D)Z

    move-result p0

    return p0

    .line 6519
    :cond_5
    invoke-virtual {p0, p1, p2}, LExpressions/CValue;->equal(D)Z

    move-result p0

    return p0
.end method

.method public static compareToInt(LExpressions/CValue;IS)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pValue1",
            "value2",
            "comp"
        }
    .end annotation

    if-eqz p2, :cond_5

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    const/4 v0, 0x5

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 6509
    :cond_0
    invoke-virtual {p0, p1}, LExpressions/CValue;->greaterThan(I)Z

    move-result p0

    return p0

    .line 6507
    :cond_1
    invoke-virtual {p0, p1}, LExpressions/CValue;->greater(I)Z

    move-result p0

    return p0

    .line 6505
    :cond_2
    invoke-virtual {p0, p1}, LExpressions/CValue;->lowerThan(I)Z

    move-result p0

    return p0

    .line 6503
    :cond_3
    invoke-virtual {p0, p1}, LExpressions/CValue;->lower(I)Z

    move-result p0

    return p0

    .line 6501
    :cond_4
    invoke-virtual {p0, p1}, LExpressions/CValue;->notEqual(I)Z

    move-result p0

    return p0

    .line 6499
    :cond_5
    invoke-virtual {p0, p1}, LExpressions/CValue;->equal(I)Z

    move-result p0

    return p0
.end method

.method public static getObjectFont(LObjects/CObject;)LServices/CFontInfo;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 6814
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 6816
    check-cast p0, LObjects/CExtension;

    .line 6817
    iget-object p0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {p0}, LExtensions/CRunExtension;->getRunObjectFont()LServices/CFontInfo;

    move-result-object p0

    goto :goto_0

    .line 6821
    :cond_0
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 6836
    :cond_1
    check-cast p0, LObjects/CCounter;

    .line 6837
    invoke-virtual {p0}, LObjects/CCounter;->getFont()LServices/CFontInfo;

    move-result-object p0

    goto :goto_0

    .line 6832
    :cond_2
    check-cast p0, LObjects/CLives;

    .line 6833
    invoke-virtual {p0}, LObjects/CLives;->getFont()LServices/CFontInfo;

    move-result-object p0

    goto :goto_0

    .line 6828
    :cond_3
    check-cast p0, LObjects/CScore;

    .line 6829
    invoke-virtual {p0}, LObjects/CScore;->getFont()LServices/CFontInfo;

    move-result-object p0

    goto :goto_0

    .line 6824
    :cond_4
    check-cast p0, LObjects/CText;

    .line 6825
    invoke-virtual {p0}, LObjects/CText;->getFont()LServices/CFontInfo;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_5

    .line 6843
    new-instance p0, LServices/CFontInfo;

    invoke-direct {p0}, LServices/CFontInfo;-><init>()V

    :cond_5
    return-object p0
.end method

.method public static getObjectTextColor(LObjects/CObject;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 6881
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 6883
    check-cast p0, LObjects/CExtension;

    .line 6884
    iget-object p0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {p0}, LExtensions/CRunExtension;->getRunObjectTextColor()I

    move-result p0

    return p0

    .line 6886
    :cond_0
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 6898
    :cond_1
    check-cast p0, LObjects/CCounter;

    .line 6899
    invoke-virtual {p0}, LObjects/CCounter;->getFontColor()I

    move-result p0

    return p0

    .line 6895
    :cond_2
    check-cast p0, LObjects/CLives;

    .line 6896
    invoke-virtual {p0}, LObjects/CLives;->getFontColor()I

    move-result p0

    return p0

    .line 6892
    :cond_3
    check-cast p0, LObjects/CScore;

    .line 6893
    invoke-virtual {p0}, LObjects/CScore;->getFontColor()I

    move-result p0

    return p0

    .line 6889
    :cond_4
    check-cast p0, LObjects/CText;

    .line 6890
    invoke-virtual {p0}, LObjects/CText;->getFontColor()I

    move-result p0

    return p0
.end method

.method public static get_DirFromPente(II)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    const/16 v0, 0x8

    if-nez p0, :cond_1

    if-ltz p1, :cond_0

    const/16 p0, 0x18

    return p0

    :cond_0
    return v0

    :cond_1
    const/4 v1, 0x0

    if-nez p1, :cond_3

    if-ltz p0, :cond_2

    return v1

    :cond_2
    const/16 p0, 0x10

    return p0

    :cond_3
    const/4 v2, 0x1

    if-gez p0, :cond_4

    neg-int p0, p0

    const/4 v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    if-gez p1, :cond_5

    neg-int p1, p1

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    :goto_1
    mul-int/lit16 p0, p0, 0x100

    .line 7011
    div-int/2addr p0, p1

    .line 7015
    :goto_2
    sget-object p1, LMovements/CMove;->CosSurSin32:[I

    aget p1, p1, v1

    if-lt p0, p1, :cond_8

    .line 7020
    sget-object p0, LMovements/CMove;->CosSurSin32:[I

    add-int/2addr v1, v2

    aget p0, p0, v1

    if-eqz v4, :cond_6

    neg-int p0, p0

    add-int/lit8 p0, p0, 0x20

    and-int/lit8 p0, p0, 0x1f

    :cond_6
    if-eqz v3, :cond_7

    add-int/lit8 p0, p0, -0x8

    and-int/lit8 p0, p0, 0x1f

    neg-int p0, p0

    and-int/lit8 p0, p0, 0x1f

    add-int/2addr p0, v0

    and-int/lit8 p0, p0, 0x1f

    :cond_7
    return p0

    :cond_8
    add-int/lit8 v1, v1, 0x2

    goto :goto_2
.end method

.method public static objectHide(LObjects/CObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 7133
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v0, :cond_0

    .line 7135
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obHide()V

    .line 7136
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v1, v0, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v1, v1, -0x21

    int-to-short v1, v1

    iput-short v1, v0, LSprites/CRSpr;->rsFlags:S

    .line 7137
    iget-object p0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    const/4 v0, 0x0

    iput v0, p0, LSprites/CRSpr;->rsFlash:I

    :cond_0
    return-void
.end method

.method public static objectShow(LObjects/CObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 7143
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v0, :cond_0

    .line 7145
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obShow()V

    .line 7146
    iget-object v0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v1, v0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 v1, v1, 0x20

    int-to-short v1, v1

    iput-short v1, v0, LSprites/CRSpr;->rsFlags:S

    .line 7147
    iget-object p0, p0, LObjects/CObject;->ros:LSprites/CRSpr;

    const/4 v0, 0x0

    iput v0, p0, LSprites/CRSpr;->rsFlash:I

    :cond_0
    return-void
.end method

.method public static setObjectFont(LObjects/CObject;LServices/CFontInfo;LServices/CRect;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "pLf",
            "pNewSize"
        }
    .end annotation

    .line 6850
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 6852
    check-cast p0, LObjects/CExtension;

    .line 6853
    iget-object p0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {p0, p1, p2}, LExtensions/CRunExtension;->setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V

    goto :goto_0

    .line 6857
    :cond_0
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 6872
    :cond_1
    check-cast p0, LObjects/CCounter;

    .line 6873
    invoke-virtual {p0, p1, p2}, LObjects/CCounter;->setFont(LServices/CFontInfo;LServices/CRect;)V

    goto :goto_0

    .line 6868
    :cond_2
    check-cast p0, LObjects/CLives;

    .line 6869
    invoke-virtual {p0, p1, p2}, LObjects/CLives;->setFont(LServices/CFontInfo;LServices/CRect;)V

    goto :goto_0

    .line 6864
    :cond_3
    check-cast p0, LObjects/CScore;

    .line 6865
    invoke-virtual {p0, p1, p2}, LObjects/CScore;->setFont(LServices/CFontInfo;LServices/CRect;)V

    goto :goto_0

    .line 6860
    :cond_4
    check-cast p0, LObjects/CText;

    .line 6861
    invoke-virtual {p0, p1, p2}, LObjects/CText;->setFont(LServices/CFontInfo;LServices/CRect;)V

    :goto_0
    return-void
.end method

.method public static setObjectTextColor(LObjects/CObject;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "rgb"
        }
    .end annotation

    .line 6906
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 6908
    check-cast p0, LObjects/CExtension;

    .line 6909
    iget-object p0, p0, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {p0, p1}, LExtensions/CRunExtension;->setRunObjectTextColor(I)V

    goto :goto_0

    .line 6913
    :cond_0
    iget-short v0, p0, LObjects/CObject;->hoType:S

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 6928
    :cond_1
    check-cast p0, LObjects/CCounter;

    .line 6929
    invoke-virtual {p0, p1}, LObjects/CCounter;->setFontColor(I)V

    goto :goto_0

    .line 6924
    :cond_2
    check-cast p0, LObjects/CLives;

    .line 6925
    invoke-virtual {p0, p1}, LObjects/CLives;->setFontColor(I)V

    goto :goto_0

    .line 6920
    :cond_3
    check-cast p0, LObjects/CScore;

    .line 6921
    invoke-virtual {p0, p1}, LObjects/CScore;->setFontColor(I)V

    goto :goto_0

    .line 6916
    :cond_4
    check-cast p0, LObjects/CText;

    .line 6917
    invoke-virtual {p0, p1}, LObjects/CText;->setFontColor(I)V

    :goto_0
    return-void
.end method

.method public static setXPosition(LObjects/CObject;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "x"
        }
    .end annotation

    .line 6939
    iget-object v0, p0, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 6941
    iget-object p0, p0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p0, p1}, LMovements/CMove;->setXPosition(I)V

    goto :goto_0

    .line 6945
    :cond_0
    iget v0, p0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_1

    .line 6947
    iput p1, p0, LObjects/CObject;->hoX:I

    .line 6948
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    if-eqz p1, :cond_1

    .line 6950
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 6951
    iget-object p0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p0, LObjects/CRCom;->rcCheckCollides:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static setYPosition(LObjects/CObject;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "y"
        }
    .end annotation

    .line 6959
    iget-object v0, p0, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 6961
    iget-object p0, p0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p0, p0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p0, p1}, LMovements/CMove;->setYPosition(I)V

    goto :goto_0

    .line 6965
    :cond_0
    iget v0, p0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_1

    .line 6967
    iput p1, p0, LObjects/CObject;->hoY:I

    .line 6968
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    if-eqz p1, :cond_1

    .line 6970
    iget-object p1, p0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 6971
    iget-object p0, p0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p0, LObjects/CRCom;->rcCheckCollides:Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public CreateBodies()V
    .locals 11

    .line 7229
    invoke-virtual {p0}, LRunLoop/CRun;->GetBase()LRunLoop/CRunBaseParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 7233
    :cond_0
    iget v1, p0, LRunLoop/CRun;->rhNObjects:I

    .line 7234
    iget-object v2, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 7237
    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v2, v5

    if-eqz v6, :cond_3

    add-int/lit8 v1, v1, -0x1

    .line 7242
    iget-short v7, v6, LObjects/CObject;->hoType:S

    const/16 v8, 0x20

    if-lt v7, v8, :cond_2

    .line 7244
    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x42324641

    if-eq v7, v8, :cond_1

    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x4232544d

    if-eq v7, v8, :cond_1

    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x42326af3

    if-eq v7, v8, :cond_1

    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x4232effa

    if-eq v7, v8, :cond_1

    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x42369856

    if-eq v7, v8, :cond_1

    iget-object v7, v6, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v7, v7, LOI/CObjectCommon;->ocIdentifier:I

    const v8, 0x42324547

    if-ne v7, v8, :cond_2

    .line 7252
    :cond_1
    check-cast v6, LObjects/CExtension;

    iget-object v6, v6, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    check-cast v6, LRunLoop/CRunBaseParent;

    .line 7253
    invoke-virtual {v6}, LRunLoop/CRunBaseParent;->rStartObject()Z

    :cond_2
    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 7262
    :cond_4
    :goto_1
    iget v1, p0, LRunLoop/CRun;->rhNObjects:I

    .line 7265
    array-length v3, v2

    const/4 v5, 0x0

    :goto_2
    const/16 v6, 0xe

    if-ge v5, v3, :cond_8

    aget-object v7, v2, v5

    if-eqz v7, :cond_7

    add-int/lit8 v1, v1, -0x1

    .line 7269
    iget v8, v7, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v8, v8, 0x10

    if-eqz v8, :cond_6

    .line 7271
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    .line 7272
    iget-object v9, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v9, LObjects/CRCom;->rcMovementType:I

    if-ne v9, v6, :cond_5

    .line 7274
    iget-object v9, v7, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-object v9, v9, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget-object v9, v9, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    iget-object v10, v7, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v10, v10, LMovements/CRMvt;->rmMvtNum:I

    aget-object v9, v9, v10

    check-cast v9, LMovements/CMoveDefExtension;

    .line 7275
    iget-boolean v9, v9, LMovements/CMoveDefExtension;->isPhysics:Z

    if-eqz v9, :cond_5

    .line 7277
    iget-object v8, v7, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v8, v8, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v8, LMovements/CMoveExtension;

    .line 7278
    iget-object v8, v8, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    check-cast v8, LRunLoop/CRunMBase;

    .line 7279
    invoke-virtual {v8}, LRunLoop/CRunMBase;->CreateBody()Ljava/lang/Boolean;

    const/4 v8, 0x1

    .line 7280
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    .line 7283
    :cond_5
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-nez v8, :cond_6

    iget-short v8, v7, LObjects/CObject;->hoType:S

    const/4 v9, 0x2

    if-ne v8, v9, :cond_6

    .line 7287
    invoke-virtual {v0, v7}, LRunLoop/CRunBaseParent;->rAddNormalObject(LObjects/CObject;)V

    :cond_6
    if-nez v1, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 7297
    :cond_8
    :goto_3
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 7300
    array-length v1, v2

    :goto_4
    if-ge v4, v1, :cond_b

    aget-object v3, v2, v4

    if-eqz v3, :cond_a

    add-int/lit8 v0, v0, -0x1

    .line 7304
    iget v5, v3, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v5, v5, 0x10

    if-eqz v5, :cond_9

    .line 7307
    iget-object v5, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcMovementType:I

    if-ne v5, v6, :cond_9

    .line 7309
    iget-object v5, v3, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-object v5, v5, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget-object v5, v5, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    iget-object v7, v3, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v7, v7, LMovements/CRMvt;->rmMvtNum:I

    aget-object v5, v5, v7

    check-cast v5, LMovements/CMoveDefExtension;

    .line 7310
    iget-boolean v5, v5, LMovements/CMoveDefExtension;->isPhysics:Z

    if-eqz v5, :cond_9

    .line 7312
    iget-object v3, v3, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v3, v3, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v3, LMovements/CMoveExtension;

    .line 7313
    iget-object v3, v3, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    check-cast v3, LRunLoop/CRunMBase;

    .line 7314
    invoke-virtual {v3}, LRunLoop/CRunMBase;->CreateJoint()V

    :cond_9
    if-nez v0, :cond_a

    goto :goto_5

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_b
    :goto_5
    return-void
.end method

.method public F_ReInitObjects()V
    .locals 7

    .line 937
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 939
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 940
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    if-eqz v5, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 943
    iget-object v6, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v6, :cond_0

    .line 945
    iget-object v5, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v5, v3}, LSprites/CRSpr;->reInit_Spr(Z)V

    :cond_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public GetBase()LRunLoop/CRunBaseParent;
    .locals 7

    .line 7328
    iget-object v0, p0, LRunLoop/CRun;->rh4Box2DSearched:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 7330
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, LRunLoop/CRun;->rh4Box2DSearched:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 7331
    iput-object v0, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    .line 7333
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 7334
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 7335
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    if-eqz v4, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 7340
    iget-short v5, v4, LObjects/CObject;->hoType:S

    const/16 v6, 0x20

    if-lt v5, v6, :cond_0

    .line 7342
    iget-object v5, v4, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v5, v5, LOI/CObjectCommon;->ocIdentifier:I

    const v6, 0x42324547

    if-ne v5, v6, :cond_0

    .line 7344
    check-cast v4, LObjects/CExtension;

    iget-object v0, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    check-cast v0, LRunLoop/CRunBaseParent;

    iput-object v0, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    goto :goto_1

    :cond_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 7353
    :cond_2
    :goto_1
    iget-object v0, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    return-object v0
.end method

.method public GetMBase(LObjects/CObject;)LRunLoop/CRunMBase;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 7358
    iget-object v0, p0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-short v0, p1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 7360
    iget v0, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    .line 7362
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    .line 7364
    iget-object v0, p1, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget-object v0, v0, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    iget-object v1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v1, v1, LMovements/CRMvt;->rmMvtNum:I

    aget-object v0, v0, v1

    check-cast v0, LMovements/CMoveDefExtension;

    .line 7365
    iget-boolean v0, v0, LMovements/CMoveDefExtension;->isPhysics:Z

    if-eqz v0, :cond_0

    .line 7367
    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast p1, LMovements/CMoveExtension;

    iget-object p1, p1, LMovements/CMoveExtension;->movement:LMovements/CRunMvtExtension;

    check-cast p1, LRunLoop/CRunMBase;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public actPla_FinishLives(II)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "joueur",
            "live"
        }
    .end annotation

    .line 6599
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->getLives()[I

    move-result-object v0

    .line 6600
    aget v1, v0, p1

    if-ne p2, v1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    .line 6608
    aget v1, v0, p1

    if-eqz v1, :cond_1

    .line 6610
    iget-object v2, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v3, 0x0

    const v4, -0x40007

    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-short v7, p1

    invoke-virtual/range {v2 .. v7}, LEvents/CEventProgram;->push_Event(IIILObjects/CObject;S)V

    .line 6615
    :cond_1
    aput p2, v0, p1

    const/4 v0, 0x6

    .line 6616
    invoke-virtual {p0, p1, v0, p2}, LRunLoop/CRun;->update_PlayerObjects(ISI)V

    return-void
.end method

.method public activeToBackdrop(LObjects/CObject;IZ)V
    .locals 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "nTypeObst",
            "bTrueObject"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p2

    .line 3748
    new-instance v7, LRunLoop/CBkd2;

    invoke-direct {v7}, LRunLoop/CBkd2;-><init>()V

    .line 3749
    iget-object v2, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, v2, LObjects/CRCom;->rcImage:S

    iput-short v2, v7, LRunLoop/CBkd2;->img:S

    .line 3750
    iget-object v2, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v3, v7, LRunLoop/CBkd2;->img:S

    invoke-virtual {v2, v3}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v8

    const/4 v2, 0x0

    .line 3751
    iput-short v2, v7, LRunLoop/CBkd2;->loHnd:S

    .line 3752
    iput-short v2, v7, LRunLoop/CBkd2;->oiHnd:S

    .line 3753
    iget v3, v1, LObjects/CObject;->hoX:I

    iput v3, v7, LRunLoop/CBkd2;->x:I

    .line 3754
    iget v3, v1, LObjects/CObject;->hoY:I

    iput v3, v7, LRunLoop/CBkd2;->y:I

    const/4 v3, 0x1

    .line 3755
    iput v3, v7, LRunLoop/CBkd2;->width:I

    .line 3756
    iput v3, v7, LRunLoop/CBkd2;->height:I

    if-eqz v8, :cond_0

    .line 3758
    iget v4, v7, LRunLoop/CBkd2;->x:I

    invoke-virtual {v8}, LBanks/CImage;->getXSpot()I

    move-result v5

    sub-int/2addr v4, v5

    iput v4, v7, LRunLoop/CBkd2;->x:I

    .line 3759
    iget v4, v7, LRunLoop/CBkd2;->y:I

    invoke-virtual {v8}, LBanks/CImage;->getYSpot()I

    move-result v5

    sub-int/2addr v4, v5

    iput v4, v7, LRunLoop/CBkd2;->y:I

    .line 3760
    invoke-virtual {v8}, LBanks/CImage;->getWidth()I

    move-result v4

    iput v4, v7, LRunLoop/CBkd2;->width:I

    .line 3761
    invoke-virtual {v8}, LBanks/CImage;->getHeight()I

    move-result v4

    iput v4, v7, LRunLoop/CBkd2;->height:I

    .line 3762
    invoke-virtual {v8}, LBanks/CImage;->getResampling()Z

    move-result v4

    iput-boolean v4, v7, LRunLoop/CBkd2;->antialias:Z

    :cond_0
    const/high16 v4, 0x400000

    .line 3765
    iput v4, v7, LRunLoop/CBkd2;->spriteFlag:I

    .line 3766
    iget v4, v1, LObjects/CObject;->hoLayer:I

    int-to-short v4, v4

    iput-short v4, v7, LRunLoop/CBkd2;->nLayer:S

    const/4 v4, 0x0

    .line 3768
    iput-object v4, v7, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    int-to-short v5, v6

    .line 3770
    iput-short v5, v7, LRunLoop/CBkd2;->obstacleType:S

    .line 3771
    iput-short v3, v7, LRunLoop/CBkd2;->colMode:S

    .line 3773
    iget-object v3, v1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget v3, v3, LSprites/CRSpr;->rsCreaFlags:I

    and-int/lit16 v3, v3, 0x100

    if-eqz v3, :cond_1

    .line 3775
    iput-short v2, v7, LRunLoop/CBkd2;->colMode:S

    .line 3783
    :cond_1
    iget-object v2, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3785
    iget-object v2, v1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffect:I

    iput v2, v7, LRunLoop/CBkd2;->inkEffect:I

    .line 3786
    iget-object v2, v1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffectParam:I

    iput v2, v7, LRunLoop/CBkd2;->inkEffectParam:I

    .line 3789
    iget-object v2, v1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffectShader:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    .line 3791
    iget-object v2, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v1, v1, LObjects/CObject;->hoOi:S

    invoke-virtual {v2, v1}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v1

    .line 3792
    iget-object v2, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v7, v2, v1}, LRunLoop/CBkd2;->checkOrCreateEffectIfNeeded(LApplication/CRunApp;LOI/COI;)I

    move-result v1

    iput v1, v7, LRunLoop/CBkd2;->bkdEffectShader:I

    .line 3794
    :cond_2
    invoke-virtual {p0, v7}, LRunLoop/CRun;->addBackdrop2(LRunLoop/CBkd2;)V

    if-nez v6, :cond_4

    .line 3797
    iget-short v1, v7, LRunLoop/CBkd2;->nLayer:S

    if-nez v1, :cond_4

    iget-object v1, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_4

    if-eqz v8, :cond_4

    .line 3799
    iget-short v1, v7, LRunLoop/CBkd2;->colMode:S

    if-nez v1, :cond_3

    .line 3801
    iget-object v1, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v2, v7, LRunLoop/CBkd2;->x:I

    iget v3, v7, LRunLoop/CBkd2;->y:I

    iget v4, v7, LRunLoop/CBkd2;->x:I

    iget v5, v7, LRunLoop/CBkd2;->width:I

    add-int/2addr v4, v5

    iget v5, v7, LRunLoop/CBkd2;->y:I

    iget v8, v7, LRunLoop/CBkd2;->height:I

    add-int/2addr v5, v8

    move/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_0

    :cond_3
    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    .line 3806
    invoke-virtual/range {v8 .. v14}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 3808
    iget-object v1, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v7, LRunLoop/CBkd2;->x:I

    iget v4, v7, LRunLoop/CBkd2;->y:I

    const/4 v5, 0x3

    move/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    .line 3813
    :cond_4
    :goto_0
    iget-short v1, v7, LRunLoop/CBkd2;->nLayer:S

    if-nez v1, :cond_5

    .line 3814
    iget-char v1, v0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 v1, v1, 0x4

    int-to-char v1, v1

    iput-char v1, v0, LRunLoop/CRun;->rh3Scrolling:C

    :cond_5
    return-void
.end method

.method public addBackDrawRoutine(LRunLoop/CBackDraw;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "routine"
        }
    .end annotation

    .line 4979
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 4981
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    .line 4983
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addBackdrop2(LRunLoop/CBkd2;)V
    .locals 45
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "toadd"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 3822
    iget-short v0, v7, LRunLoop/CBkd2;->nLayer:S

    if-ltz v0, :cond_40

    iget-short v0, v7, LRunLoop/CBkd2;->nLayer:S

    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->nLayers:I

    if-lt v0, v1, :cond_0

    goto/16 :goto_19

    .line 3826
    :cond_0
    iget-object v0, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    iget-short v1, v7, LRunLoop/CBkd2;->nLayer:S

    aget-object v0, v0, v1

    .line 3829
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    const/4 v8, 0x4

    const/4 v10, 0x1

    if-eqz v1, :cond_9

    .line 3831
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_8

    .line 3834
    iget-object v3, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LRunLoop/CBkd2;

    .line 3835
    iget v4, v3, LRunLoop/CBkd2;->x:I

    iget v5, v7, LRunLoop/CBkd2;->x:I

    if-ne v4, v5, :cond_7

    iget v4, v3, LRunLoop/CBkd2;->y:I

    iget v5, v7, LRunLoop/CBkd2;->y:I

    if-ne v4, v5, :cond_7

    iget-short v4, v3, LRunLoop/CBkd2;->nLayer:S

    iget-short v5, v7, LRunLoop/CBkd2;->nLayer:S

    if-ne v4, v5, :cond_7

    iget-short v4, v3, LRunLoop/CBkd2;->img:S

    iget-short v5, v7, LRunLoop/CBkd2;->img:S

    if-ne v4, v5, :cond_7

    iget v4, v3, LRunLoop/CBkd2;->inkEffect:I

    const v5, 0xffff

    and-int/2addr v4, v5

    if-nez v4, :cond_7

    sub-int/2addr v1, v10

    if-eq v2, v1, :cond_3

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v8, :cond_2

    .line 3843
    iget-object v4, v3, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v4, v4, v1

    if-eqz v4, :cond_1

    .line 3845
    iget-object v4, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v5, v3, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, LSprites/CSpriteGen;->moveSpriteToFront(LSprites/CSprite;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 3848
    :cond_2
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 3849
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3850
    iget-object v0, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 3852
    :cond_3
    iget-short v0, v7, LRunLoop/CBkd2;->colMode:S

    iput-short v0, v3, LRunLoop/CBkd2;->colMode:S

    .line 3853
    iget-short v0, v7, LRunLoop/CBkd2;->obstacleType:S

    iput-short v0, v3, LRunLoop/CBkd2;->obstacleType:S

    .line 3856
    iget v0, v3, LRunLoop/CBkd2;->inkEffect:I

    iget v1, v7, LRunLoop/CBkd2;->inkEffect:I

    if-ne v0, v1, :cond_4

    iget v0, v3, LRunLoop/CBkd2;->inkEffectParam:I

    iget v1, v7, LRunLoop/CBkd2;->inkEffectParam:I

    if-eq v0, v1, :cond_6

    .line 3858
    :cond_4
    iget v0, v7, LRunLoop/CBkd2;->inkEffect:I

    iput v0, v3, LRunLoop/CBkd2;->inkEffect:I

    .line 3859
    iget v0, v7, LRunLoop/CBkd2;->inkEffectParam:I

    iput v0, v3, LRunLoop/CBkd2;->inkEffectParam:I

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_6

    .line 3862
    iget-object v0, v3, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v0, v0, v9

    if-eqz v0, :cond_5

    .line 3864
    iget-object v0, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v1, v3, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v1, v1, v9

    iget v2, v3, LRunLoop/CBkd2;->inkEffect:I

    iget v4, v3, LRunLoop/CBkd2;->inkEffectParam:I

    iget v5, v3, LRunLoop/CBkd2;->bkdEffectShader:I

    invoke-virtual {v0, v1, v2, v4, v5}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_6
    return-void

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 3874
    :cond_8
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v2, v2, LApplication/CRunFrame;->maxObjects:S

    if-lt v1, v2, :cond_a

    return-void

    .line 3883
    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    .line 3886
    :cond_a
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 3887
    iget-object v1, v0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3890
    iget-object v1, v6, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v12, 0x2

    if-eqz v1, :cond_c

    iget-object v1, v6, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v1, :cond_c

    .line 3892
    iget-short v1, v7, LRunLoop/CBkd2;->obstacleType:S

    if-eq v1, v10, :cond_b

    iget-short v1, v7, LRunLoop/CBkd2;->obstacleType:S

    if-ne v1, v12, :cond_c

    .line 3894
    :cond_b
    iget-object v1, v6, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    iget v2, v7, LRunLoop/CBkd2;->x:I

    iget v3, v7, LRunLoop/CBkd2;->y:I

    iget-short v4, v7, LRunLoop/CBkd2;->img:S

    iget-short v5, v7, LRunLoop/CBkd2;->obstacleType:S

    invoke-virtual {v1, v2, v3, v4, v5}, LRunLoop/CRunBaseParent;->rAddABackdrop(IISS)Lcom/badlogic/gdx/physics/box2d/Body;

    move-result-object v1

    iput-object v1, v7, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    .line 3901
    :cond_c
    new-instance v13, LServices/CRect;

    invoke-direct {v13}, LServices/CRect;-><init>()V

    .line 3906
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_d

    const/4 v14, 0x1

    goto :goto_3

    :cond_d
    const/4 v14, 0x0

    .line 3911
    :goto_3
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leX:I

    .line 3912
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leY:I

    .line 3914
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_e

    const/4 v15, 0x1

    goto :goto_4

    :cond_e
    const/4 v15, 0x0

    .line 3915
    :goto_4
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_f

    const/16 v16, 0x1

    goto :goto_5

    :cond_f
    const/16 v16, 0x0

    :goto_5
    if-nez v15, :cond_11

    if-eqz v16, :cond_10

    goto :goto_6

    :cond_10
    const/16 v17, 0x0

    goto :goto_7

    :cond_11
    :goto_6
    const/16 v17, 0x1

    .line 3922
    :goto_7
    iget-object v3, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v3, LApplication/CRunFrame;->leWidth:I

    .line 3923
    iget-object v3, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v3, LApplication/CRunFrame;->leHeight:I

    .line 3925
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    const/4 v9, 0x3

    and-int/2addr v3, v9

    if-eqz v3, :cond_13

    .line 3927
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    and-int/2addr v3, v10

    if-eqz v3, :cond_12

    int-to-float v1, v1

    .line 3929
    iget v3, v0, LFrame/CLayer;->xCoef:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    .line 3931
    :cond_12
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    and-int/2addr v3, v12

    if-eqz v3, :cond_13

    int-to-float v2, v2

    .line 3933
    iget v3, v0, LFrame/CLayer;->yCoef:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 3938
    :cond_13
    iget v3, v0, LFrame/CLayer;->x:I

    add-int/2addr v1, v3

    .line 3939
    iget v3, v0, LFrame/CLayer;->y:I

    add-int/2addr v2, v3

    if-eqz v15, :cond_14

    .line 3944
    rem-int/2addr v1, v5

    :cond_14
    move/from16 v18, v1

    if-eqz v16, :cond_15

    .line 3948
    rem-int/2addr v2, v4

    :cond_15
    move/from16 v19, v2

    .line 3951
    iget v1, v0, LFrame/CLayer;->dwOptions:I

    const v2, 0x20010

    and-int/2addr v1, v2

    const/16 v2, 0x10

    if-ne v1, v2, :cond_16

    const/16 v20, 0x1

    goto :goto_8

    :cond_16
    const/16 v20, 0x0

    .line 3953
    :goto_8
    iget v0, v0, LFrame/CLayer;->dwOptions:I

    and-int/2addr v0, v8

    if-nez v0, :cond_17

    const/16 v21, 0x1

    goto :goto_9

    :cond_17
    const/16 v21, 0x0

    :goto_9
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 3960
    :goto_a
    iget v1, v7, LRunLoop/CBkd2;->x:I

    sub-int v1, v1, v18

    iput v1, v13, LServices/CRect;->left:I

    .line 3961
    iget v1, v7, LRunLoop/CBkd2;->y:I

    sub-int v1, v1, v19

    iput v1, v13, LServices/CRect;->top:I

    .line 3963
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leEditWinWidth:I

    add-int/lit8 v2, v1, -0x1

    .line 3964
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leEditWinHeight:I

    sub-int/2addr v1, v10

    .line 3967
    iget-short v8, v7, LRunLoop/CBkd2;->img:S

    .line 3968
    iget v9, v13, LServices/CRect;->left:I

    iget v12, v7, LRunLoop/CBkd2;->width:I

    add-int/2addr v9, v12

    iput v9, v13, LServices/CRect;->right:I

    .line 3969
    iget v9, v13, LServices/CRect;->top:I

    iget v12, v7, LRunLoop/CBkd2;->height:I

    add-int/2addr v9, v12

    iput v9, v13, LServices/CRect;->bottom:I

    if-eqz v17, :cond_2e

    if-eqz v3, :cond_24

    if-eq v3, v10, :cond_20

    const/4 v9, 0x2

    if-eq v3, v9, :cond_1d

    const/4 v9, 0x3

    if-eq v3, v9, :cond_18

    goto/16 :goto_12

    .line 4076
    :cond_18
    iget v9, v13, LServices/CRect;->left:I

    if-gez v9, :cond_19

    .line 4079
    iget v9, v13, LServices/CRect;->left:I

    add-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->left:I

    .line 4080
    iget v9, v13, LServices/CRect;->right:I

    add-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->right:I

    goto :goto_b

    .line 4082
    :cond_19
    iget v9, v13, LServices/CRect;->right:I

    if-le v9, v5, :cond_1a

    .line 4085
    iget v9, v13, LServices/CRect;->left:I

    sub-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->left:I

    .line 4086
    iget v9, v13, LServices/CRect;->right:I

    sub-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->right:I

    .line 4088
    :cond_1a
    :goto_b
    iget v9, v13, LServices/CRect;->top:I

    if-gez v9, :cond_1b

    .line 4091
    iget v9, v13, LServices/CRect;->top:I

    add-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->top:I

    .line 4092
    iget v9, v13, LServices/CRect;->bottom:I

    add-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->bottom:I

    goto :goto_c

    .line 4094
    :cond_1b
    iget v9, v13, LServices/CRect;->bottom:I

    if-le v9, v4, :cond_1c

    .line 4097
    iget v9, v13, LServices/CRect;->top:I

    sub-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->top:I

    .line 4098
    iget v9, v13, LServices/CRect;->bottom:I

    sub-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->bottom:I

    :cond_1c
    :goto_c
    and-int/lit8 v0, v0, -0x5

    goto :goto_f

    .line 4049
    :cond_1d
    iget v9, v13, LServices/CRect;->top:I

    if-gez v9, :cond_1e

    .line 4052
    iget v9, v13, LServices/CRect;->top:I

    add-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->top:I

    .line 4053
    iget v9, v13, LServices/CRect;->bottom:I

    add-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->bottom:I

    goto :goto_d

    .line 4055
    :cond_1e
    iget v9, v13, LServices/CRect;->bottom:I

    if-le v9, v4, :cond_1f

    .line 4058
    iget v9, v13, LServices/CRect;->top:I

    sub-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->top:I

    .line 4059
    iget v9, v13, LServices/CRect;->bottom:I

    sub-int/2addr v9, v4

    iput v9, v13, LServices/CRect;->bottom:I

    :cond_1f
    :goto_d
    and-int/lit8 v0, v0, -0x3

    and-int/lit8 v9, v0, 0x1

    if-eqz v9, :cond_23

    move v9, v0

    move/from16 v23, v3

    goto/16 :goto_13

    .line 4022
    :cond_20
    iget v9, v13, LServices/CRect;->left:I

    if-gez v9, :cond_21

    .line 4025
    iget v9, v13, LServices/CRect;->left:I

    add-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->left:I

    .line 4026
    iget v9, v13, LServices/CRect;->right:I

    add-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->right:I

    goto :goto_e

    .line 4028
    :cond_21
    iget v9, v13, LServices/CRect;->right:I

    if-le v9, v5, :cond_22

    .line 4031
    iget v9, v13, LServices/CRect;->left:I

    sub-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->left:I

    .line 4032
    iget v9, v13, LServices/CRect;->right:I

    sub-int/2addr v9, v5

    iput v9, v13, LServices/CRect;->right:I

    :cond_22
    :goto_e
    and-int/lit8 v0, v0, -0x2

    and-int/lit8 v9, v0, 0x2

    if-eqz v9, :cond_23

    :goto_f
    move v9, v0

    move/from16 v23, v3

    const/4 v10, 0x2

    goto/16 :goto_13

    :cond_23
    move v9, v0

    move/from16 v23, v3

    const/4 v10, 0x0

    goto/16 :goto_13

    :cond_24
    if-eqz v15, :cond_28

    .line 3978
    iget v9, v13, LServices/CRect;->left:I

    if-ltz v9, :cond_25

    iget v9, v13, LServices/CRect;->right:I

    if-le v9, v5, :cond_28

    :cond_25
    if-eqz v16, :cond_27

    .line 3981
    iget v9, v13, LServices/CRect;->top:I

    if-ltz v9, :cond_26

    iget v9, v13, LServices/CRect;->bottom:I

    if-le v9, v4, :cond_27

    :cond_26
    or-int/lit8 v0, v0, 0x7

    const/4 v9, 0x3

    goto :goto_10

    :cond_27
    or-int/lit8 v0, v0, 0x1

    const/4 v9, 0x1

    goto :goto_10

    :cond_28
    if-eqz v16, :cond_2a

    .line 3995
    iget v9, v13, LServices/CRect;->top:I

    if-ltz v9, :cond_29

    iget v9, v13, LServices/CRect;->bottom:I

    if-le v9, v4, :cond_2a

    :cond_29
    or-int/lit8 v0, v0, 0x2

    const/4 v9, 0x2

    goto :goto_10

    :cond_2a
    move v9, v3

    :goto_10
    and-int/lit8 v12, v0, 0x1

    const/16 v22, 0x0

    if-nez v12, :cond_2b

    .line 4002
    iget-object v12, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v12, v12, v10

    if-eqz v12, :cond_2b

    .line 4004
    iget-object v12, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    move/from16 v23, v3

    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v10

    invoke-virtual {v12, v3}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4005
    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v22, v3, v10

    goto :goto_11

    :cond_2b
    move/from16 v23, v3

    :goto_11
    and-int/lit8 v3, v0, 0x2

    if-nez v3, :cond_2c

    .line 4007
    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v12, 0x2

    aget-object v3, v3, v12

    if-eqz v3, :cond_2c

    .line 4009
    iget-object v3, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v10, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v10, v10, v12

    invoke-virtual {v3, v10}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4010
    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v22, v3, v12

    :cond_2c
    and-int/lit8 v3, v0, 0x4

    if-nez v3, :cond_2d

    .line 4012
    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v10, 0x3

    aget-object v3, v3, v10

    if-eqz v3, :cond_2d

    .line 4014
    iget-object v3, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v12, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v12, v12, v10

    invoke-virtual {v3, v12}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4015
    iget-object v3, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v22, v3, v10

    :cond_2d
    move v10, v9

    move v9, v0

    goto :goto_13

    :cond_2e
    :goto_12
    move/from16 v23, v3

    move v9, v0

    move/from16 v10, v23

    :goto_13
    if-nez v14, :cond_30

    .line 4111
    iget v0, v13, LServices/CRect;->left:I

    add-int/lit8 v3, v2, 0x40

    add-int/lit8 v3, v3, 0x20

    if-ge v0, v3, :cond_2f

    iget v0, v13, LServices/CRect;->top:I

    add-int/lit8 v3, v1, 0x10

    if-ge v0, v3, :cond_2f

    goto :goto_14

    :cond_2f
    move/from16 v36, v4

    move/from16 v37, v5

    move/from16 v34, v9

    move/from16 v32, v10

    move/from16 v33, v15

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/16 v35, 0x3

    goto/16 :goto_18

    .line 4114
    :cond_30
    :goto_14
    iget-short v12, v7, LRunLoop/CBkd2;->obstacleType:S

    const/4 v3, 0x3

    if-ne v12, v3, :cond_31

    .line 4119
    iget-short v0, v7, LRunLoop/CBkd2;->nLayer:S

    iget v3, v13, LServices/CRect;->left:I

    move/from16 v22, v4

    iget v4, v13, LServices/CRect;->top:I

    move/from16 v24, v5

    iget v5, v13, LServices/CRect;->right:I

    move/from16 v32, v10

    iget v10, v13, LServices/CRect;->bottom:I

    move/from16 v25, v0

    move-object/from16 v0, p0

    move/from16 v33, v15

    move v15, v1

    move/from16 v1, v25

    move/from16 v34, v9

    move v9, v2

    move v2, v3

    move/from16 v31, v23

    const/16 v35, 0x3

    move v3, v4

    move/from16 v36, v22

    move v4, v5

    move/from16 v37, v24

    move v5, v10

    invoke-virtual/range {v0 .. v5}, LRunLoop/CRun;->y_Ladder_Add(IIIII)V

    goto :goto_15

    :cond_31
    move/from16 v36, v4

    move/from16 v37, v5

    move/from16 v34, v9

    move/from16 v32, v10

    move/from16 v33, v15

    move/from16 v31, v23

    const/16 v35, 0x3

    move v15, v1

    move v9, v2

    :goto_15
    if-eqz v20, :cond_36

    .line 4124
    iget v0, v13, LServices/CRect;->left:I

    if-gt v0, v9, :cond_36

    iget v0, v13, LServices/CRect;->top:I

    if-gt v0, v15, :cond_36

    iget v0, v13, LServices/CRect;->right:I

    if-ltz v0, :cond_36

    iget v0, v13, LServices/CRect;->bottom:I

    if-ltz v0, :cond_36

    const v0, 0x80008

    if-nez v21, :cond_32

    const v0, 0x80208

    :cond_32
    const/4 v1, 0x1

    if-ne v12, v1, :cond_33

    const v1, 0x10001

    or-int/2addr v0, v1

    :cond_33
    const/4 v1, 0x2

    if-ne v12, v1, :cond_34

    const v1, 0x20001

    or-int/2addr v0, v1

    .line 4143
    :cond_34
    iget v1, v7, LRunLoop/CBkd2;->spriteFlag:I

    or-int/2addr v0, v1

    .line 4145
    iget-boolean v1, v7, LRunLoop/CBkd2;->antialias:Z

    if-eqz v1, :cond_35

    const/high16 v1, 0x20000000

    or-int/2addr v0, v1

    :cond_35
    move/from16 v29, v0

    .line 4148
    iget-object v0, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    iget-object v1, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget v2, v13, LServices/CRect;->left:I

    iget v3, v13, LServices/CRect;->top:I

    iget-short v4, v7, LRunLoop/CBkd2;->nLayer:S

    const/high16 v5, 0x10000000

    const/4 v9, 0x4

    mul-int/lit8 v10, v11, 0x4

    add-int/2addr v10, v5

    add-int v27, v10, v31

    const/16 v28, 0x0

    const/16 v30, 0x0

    move-object/from16 v22, v1

    move/from16 v23, v2

    move/from16 v24, v3

    move/from16 v25, v8

    move/from16 v26, v4

    invoke-virtual/range {v22 .. v30}, LSprites/CSpriteGen;->addSprite(IISSIIILObjects/CObject;)LSprites/CSprite;

    move-result-object v1

    aput-object v1, v0, v31

    .line 4150
    iget-object v0, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v1, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v1, v1, v31

    iget v2, v7, LRunLoop/CBkd2;->inkEffect:I

    iget v3, v7, LRunLoop/CBkd2;->inkEffectParam:I

    iget v4, v7, LRunLoop/CBkd2;->bkdEffectShader:I

    invoke-virtual {v0, v1, v2, v3, v4}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    .line 4154
    :cond_36
    iget-short v0, v7, LRunLoop/CBkd2;->nLayer:S

    if-nez v0, :cond_3c

    const/4 v0, 0x4

    if-eq v12, v0, :cond_3d

    if-eqz v14, :cond_37

    .line 4160
    iget v1, v13, LServices/CRect;->left:I

    add-int v1, v1, v18

    iput v1, v13, LServices/CRect;->left:I

    .line 4161
    iget v1, v13, LServices/CRect;->top:I

    add-int v1, v1, v19

    iput v1, v13, LServices/CRect;->top:I

    .line 4162
    iget v1, v13, LServices/CRect;->right:I

    add-int v1, v1, v18

    iput v1, v13, LServices/CRect;->right:I

    .line 4163
    iget v1, v13, LServices/CRect;->bottom:I

    add-int v1, v1, v19

    iput v1, v13, LServices/CRect;->bottom:I

    :cond_37
    const/4 v1, 0x1

    if-ne v12, v1, :cond_38

    const/4 v2, 0x0

    const/16 v27, 0x3

    goto :goto_16

    :cond_38
    const/4 v2, 0x1

    const/16 v27, 0x0

    :goto_16
    if-nez v2, :cond_3a

    .line 4179
    iget-short v2, v7, LRunLoop/CBkd2;->colMode:S

    if-nez v2, :cond_39

    .line 4181
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v13, LServices/CRect;->left:I

    iget v4, v13, LServices/CRect;->top:I

    iget v5, v13, LServices/CRect;->right:I

    iget v9, v13, LServices/CRect;->bottom:I

    move-object/from16 v22, v2

    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    move/from16 v26, v9

    invoke-virtual/range {v22 .. v27}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_17

    .line 4185
    :cond_39
    iget-object v2, v6, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v2, v8}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    const-wide/high16 v41, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v43, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v38 .. v44}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v23

    .line 4186
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v13, LServices/CRect;->left:I

    iget v4, v13, LServices/CRect;->top:I

    const/16 v26, 0x3

    move-object/from16 v22, v2

    move/from16 v24, v3

    move/from16 v25, v4

    invoke-virtual/range {v22 .. v27}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    :cond_3a
    :goto_17
    const/4 v2, 0x2

    if-ne v12, v2, :cond_3e

    .line 4194
    iget-short v3, v7, LRunLoop/CBkd2;->colMode:S

    if-nez v3, :cond_3b

    .line 4196
    iget-object v3, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v3, v3, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v4, v13, LServices/CRect;->left:I

    iget v5, v13, LServices/CRect;->top:I

    iget v8, v13, LServices/CRect;->right:I

    iget v9, v13, LServices/CRect;->top:I

    sget v10, LSprites/CColMask;->HEIGHT_PLATFORM:I

    add-int/2addr v9, v10

    iget v10, v13, LServices/CRect;->bottom:I

    .line 4197
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v26

    const/16 v27, 0x2

    move-object/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v25, v8

    .line 4196
    invoke-virtual/range {v22 .. v27}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_18

    .line 4201
    :cond_3b
    iget-object v3, v6, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v8}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v22

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/high16 v25, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v27, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v22 .. v28}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v3

    .line 4202
    iget-object v4, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v4, v4, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v5, v13, LServices/CRect;->left:I

    iget v8, v13, LServices/CRect;->top:I

    invoke-virtual {v4, v3, v5, v8}, LSprites/CColMask;->orPlatformMask(LSprites/CMask;II)V

    goto :goto_18

    :cond_3c
    const/4 v0, 0x4

    :cond_3d
    const/4 v1, 0x1

    const/4 v2, 0x2

    :cond_3e
    :goto_18
    if-nez v34, :cond_3f

    return-void

    :cond_3f
    move/from16 v3, v32

    move/from16 v15, v33

    move/from16 v0, v34

    move/from16 v4, v36

    move/from16 v5, v37

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x1

    const/4 v12, 0x2

    goto/16 :goto_a

    :cond_40
    :goto_19
    return-void
.end method

.method public addFastLoop(Ljava/lang/String;)LActions/CLoop;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 380
    invoke-virtual {p0, p1}, LRunLoop/CRun;->findFastLoop(Ljava/lang/String;)LActions/CLoop;

    move-result-object v0

    if-nez v0, :cond_0

    .line 383
    new-instance v0, LActions/CLoop;

    invoke-direct {v0}, LActions/CLoop;-><init>()V

    .line 384
    iput-object p1, v0, LActions/CLoop;->name:Ljava/lang/String;

    .line 385
    iget-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public addStorage(LExtensions/CExtStorage;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "data",
            "id"
        }
    .end annotation

    .line 7111
    invoke-virtual {p0, p2}, LRunLoop/CRun;->getStorage(I)LExtensions/CExtStorage;

    move-result-object v0

    if-nez v0, :cond_1

    .line 7114
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 7116
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    .line 7118
    :cond_0
    iput p2, p1, LExtensions/CExtStorage;->id:I

    .line 7119
    iget-object p2, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p2, p2, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public allocRunHeader()I
    .locals 9

    .line 415
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v0, v0, LApplication/CRunFrame;->maxObjects:S

    new-array v0, v0, [LObjects/CObject;

    iput-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 418
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    iput-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v0, 0x0

    .line 421
    iput v0, p0, LRunLoop/CRun;->rhMaxOI:I

    .line 423
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v1}, LOI/COIList;->getFirstOI()LOI/COI;

    move-result-object v1

    :goto_0
    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    .line 425
    iget-short v1, v1, LOI/COI;->oiType:S

    if-lt v1, v3, :cond_0

    .line 427
    iget v1, p0, LRunLoop/CRun;->rhMaxOI:I

    add-int/2addr v1, v2

    iput v1, p0, LRunLoop/CRun;->rhMaxOI:I

    .line 423
    :cond_0
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v1}, LOI/COIList;->getNextOI()LOI/COI;

    move-result-object v1

    goto :goto_0

    .line 432
    :cond_1
    iget v1, p0, LRunLoop/CRun;->rhMaxOI:I

    new-array v1, v1, [LRunLoop/CObjInfo;

    iput-object v1, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    const/4 v4, 0x0

    .line 438
    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 440
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v1, v1, LApplication/CRunFrame;->m_wRandomSeed:S

    const/4 v5, -0x1

    if-ne v1, v5, :cond_2

    .line 442
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-int v1, v6

    int-to-short v1, v1

    .line 443
    iput v1, p0, LRunLoop/CRun;->rh3Graine:I

    goto :goto_1

    .line 447
    :cond_2
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v1, v1, LApplication/CRunFrame;->m_wRandomSeed:S

    iput v1, p0, LRunLoop/CRun;->rh3Graine:I

    .line 450
    :goto_1
    new-instance v1, Ljava/util/Random;

    iget v6, p0, LRunLoop/CRun;->rh3Graine:I

    int-to-long v6, v6

    invoke-direct {v1, v6, v7}, Ljava/util/Random;-><init>(J)V

    iput-object v1, p0, LRunLoop/CRun;->random:Ljava/util/Random;

    .line 453
    new-instance v1, LSprites/CSpriteGen;

    iget-object v6, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v7, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v8, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    invoke-direct {v1, v6, v7, v8}, LSprites/CSpriteGen;-><init>(LBanks/CImageBank;LApplication/CRunApp;LApplication/CRunFrame;)V

    iput-object v1, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    .line 456
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v1, v1, LApplication/CRunFrame;->maxObjects:S

    div-int/lit8 v1, v1, 0x20

    add-int/2addr v1, v2

    new-array v1, v1, [I

    iput-object v1, p0, LRunLoop/CRun;->rhDestroyList:[I

    .line 459
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    const-string v1, ""

    .line 461
    iput-object v1, p0, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 464
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v1, v1, LApplication/CRunFrame;->maxObjects:S

    iput v1, p0, LRunLoop/CRun;->rhMaxObjects:I

    .line 467
    iget-object v1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, v1, LEvents/CEventProgram;->nPlayers:S

    iget v6, p0, LRunLoop/CRun;->rhNPlayers:I

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, LRunLoop/CRun;->rhNPlayers:I

    .line 468
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leX:I

    iput v1, p0, LRunLoop/CRun;->rhWindowX:I

    .line 469
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leY:I

    iput v1, p0, LRunLoop/CRun;->rhWindowY:I

    .line 470
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->right:I

    iput v1, p0, LRunLoop/CRun;->rhLevelSx:I

    const v6, 0x7ffff000

    if-ne v1, v5, :cond_3

    .line 473
    iput v6, p0, LRunLoop/CRun;->rhLevelSx:I

    .line 475
    :cond_3
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v1, v1, LServices/CRect;->bottom:I

    iput v1, p0, LRunLoop/CRun;->rhLevelSy:I

    if-ne v1, v5, :cond_4

    .line 478
    iput v6, p0, LRunLoop/CRun;->rhLevelSy:I

    .line 480
    :cond_4
    iput v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 481
    iput-byte v0, p0, LRunLoop/CRun;->rhStopFlag:B

    .line 482
    iput-short v0, p0, LRunLoop/CRun;->rhQuit:S

    .line 483
    iput-short v0, p0, LRunLoop/CRun;->rhQuitBis:S

    .line 484
    iget-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit16 v1, v1, 0x80

    int-to-short v1, v1

    iput-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    or-int/lit8 v1, v1, 0x4

    int-to-short v1, v1

    .line 485
    iput-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    .line 486
    iput v0, p0, LRunLoop/CRun;->rh3Panic:I

    .line 489
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leEditWinWidth:I

    div-int/2addr v1, v3

    iput v1, p0, LRunLoop/CRun;->rh4MouseXCenter:I

    .line 490
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leEditWinHeight:I

    div-int/2addr v1, v3

    iput v1, p0, LRunLoop/CRun;->rh4MouseYCenter:I

    .line 491
    iput v0, p0, LRunLoop/CRun;->rh4FrameRatePos:I

    .line 492
    iput v0, p0, LRunLoop/CRun;->rh4FrameRatePrevious:I

    .line 494
    iput-object v4, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    .line 495
    iput v0, p0, LRunLoop/CRun;->rh4SaveFrame:I

    const/4 v1, -0x2

    .line 496
    iput v1, p0, LRunLoop/CRun;->rh4SaveFrameCount:I

    const-wide/16 v3, 0x0

    .line 497
    iput-wide v3, p0, LRunLoop/CRun;->rh4MvtTimerCoef:D

    .line 499
    iget-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    or-int/lit8 v1, v1, 0x40

    int-to-short v1, v1

    iput-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    .line 502
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput-boolean v2, v1, LApplication/CRunFrame;->rhOK:Z

    const/16 v1, 0xff

    .line 504
    iput v1, p0, LRunLoop/CRun;->rhJoystickMask:I

    .line 508
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v1}, LApplication/CRunApp;->updateWindowPos()V

    return v0
.end method

.method public appletPause()V
    .locals 2

    .line 671
    invoke-virtual {p0}, LRunLoop/CRun;->pause()V

    :cond_0
    const-wide/16 v0, 0x14

    .line 677
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 682
    :goto_0
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    const/16 v1, 0x66

    if-eq v0, v1, :cond_0

    .line 684
    invoke-virtual {p0}, LRunLoop/CRun;->resume()V

    return-void
.end method

.method public callBackDrawRoutines()V
    .locals 2

    .line 4988
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 4991
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LRunLoop/CBackDraw;

    .line 4993
    invoke-virtual {v1, p0}, LRunLoop/CBackDraw;->execute(LRunLoop/CRun;)V

    goto :goto_0

    .line 4995
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I
    .locals 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pHo",
            "newImg",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "newX",
            "newY",
            "htfoot",
            "plan"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p1

    .line 6041
    iget v2, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int v5, p6, v2

    .line 6042
    iget v2, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int v6, p7, v2

    .line 6048
    iget-short v2, v1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v2, v2, 0x24

    const/4 v12, 0x0

    if-eqz v2, :cond_0

    .line 6050
    iget-object v2, v1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsCreaFlags:I

    and-int/lit16 v2, v2, 0x100

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const v13, 0xffff

    const/high16 v14, -0xd0000

    if-eqz v2, :cond_1

    .line 6059
    iget-object v2, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v3, v2, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v3, :cond_3

    .line 6062
    iget-object v2, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    move/from16 v4, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-virtual/range {v2 .. v11}, LApplication/CRunFrame;->bkdCol_TestSprite(LSprites/CSprite;IIIFFFII)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 6064
    iget-short v1, v1, LObjects/CObject;->hoType:S

    and-int/2addr v1, v13

    or-int/2addr v1, v14

    move v12, v1

    goto :goto_2

    .line 6070
    :cond_1
    iget v2, v1, LObjects/CObject;->hoImgXSpot:I

    sub-int v3, v5, v2

    .line 6071
    iget v2, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int v2, v6, v2

    if-eqz p8, :cond_2

    .line 6076
    iget v4, v1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v2, v4

    sub-int v4, v2, p8

    .line 6078
    iget-object v2, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v1, LObjects/CObject;->hoImgWidth:I

    iget v7, v1, LObjects/CObject;->hoLayer:I

    move/from16 v6, p8

    move/from16 v8, p9

    invoke-virtual/range {v2 .. v8}, LApplication/CRunFrame;->bkdCol_TestRect(IIIIII)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 6080
    iget-short v1, v1, LObjects/CObject;->hoType:S

    goto :goto_1

    .line 6085
    :cond_2
    iget-object v4, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v1, LObjects/CObject;->hoImgWidth:I

    iget v6, v1, LObjects/CObject;->hoImgHeight:I

    iget v7, v1, LObjects/CObject;->hoLayer:I

    move-object/from16 p2, v4

    move/from16 p3, v3

    move/from16 p4, v2

    move/from16 p5, v5

    move/from16 p6, v6

    move/from16 p7, v7

    move/from16 p8, p9

    invoke-virtual/range {p2 .. p8}, LApplication/CRunFrame;->bkdCol_TestRect(IIIIII)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 6087
    iget-short v1, v1, LObjects/CObject;->hoType:S

    :goto_1
    and-int/2addr v1, v13

    or-int v12, v1, v14

    :cond_3
    :goto_2
    return v12
.end method

.method public createFrameObjects(Z)I
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fade"
        }
    .end annotation

    .line 823
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v0}, LFrame/CLOList;->first_LevObj()LFrame/CLO;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    .line 825
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v2, v0, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v1, v2}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v1

    .line 826
    iget-object v2, v1, LOI/COI;->oiOC:LOI/COC;

    check-cast v2, LOI/CObjectCommon;

    .line 827
    iget-short v1, v1, LOI/COI;->oiType:S

    .line 832
    iget-short v3, v0, LFrame/CLO;->loParentType:S

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    const/4 v3, 0x3

    const/16 v4, 0x8

    if-ne v1, v3, :cond_1

    const/16 v3, 0xc

    int-to-short v3, v3

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    .line 844
    :goto_1
    iget-short v5, v2, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v5, v4

    if-nez v5, :cond_3

    const/4 v5, 0x4

    if-ne v1, v5, :cond_2

    goto :goto_2

    :cond_2
    or-int/lit8 v3, v3, 0x2

    int-to-short v3, v3

    :cond_3
    move v11, v3

    if-eqz p1, :cond_4

    const/16 v3, 0x20

    if-lt v1, v3, :cond_4

    .line 858
    iget v1, v2, LOI/CObjectCommon;->ocOEFlags:I

    and-int/2addr v1, v4

    if-nez v1, :cond_4

    goto :goto_2

    .line 866
    :cond_4
    iget v1, v2, LOI/CObjectCommon;->ocOEFlags:I

    const/high16 v2, 0x20000

    and-int/2addr v1, v2

    if-nez v1, :cond_5

    .line 868
    iget-short v6, v0, LFrame/CLO;->loHandle:S

    iget-short v7, v0, LFrame/CLO;->loOiHandle:S

    const/high16 v8, -0x80000000

    const/high16 v9, -0x80000000

    const/4 v10, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    move-object v5, p0

    invoke-virtual/range {v5 .. v13}, LRunLoop/CRun;->f_CreateObject(SSIIISII)I

    .line 823
    :cond_5
    :goto_2
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v0}, LFrame/CLOList;->next_LevObj()LFrame/CLO;

    move-result-object v0

    goto :goto_0

    .line 871
    :cond_6
    iget-short p1, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit16 p1, p1, -0x201

    int-to-short p1, p1

    iput-short p1, p0, LRunLoop/CRun;->rhGameFlags:S

    const/4 p1, 0x0

    return p1
.end method

.method public createRemainingFrameObjects()V
    .locals 14

    .line 884
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v0, v0, -0x11

    int-to-short v0, v0

    iput-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    const/16 v0, 0x102

    .line 886
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    .line 887
    invoke-virtual {p0}, LRunLoop/CRun;->F_ReInitObjects()V

    .line 889
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v0}, LFrame/CLOList;->first_LevObj()LFrame/CLO;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    .line 891
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v2, v0, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v1, v2}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v1

    .line 892
    iget-object v2, v1, LOI/COI;->oiOC:LOI/COC;

    check-cast v2, LOI/CObjectCommon;

    .line 893
    iget-short v1, v1, LOI/COI;->oiType:S

    const/16 v3, 0x20

    if-ge v1, v3, :cond_0

    goto :goto_2

    .line 899
    :cond_0
    iget v3, v2, LOI/CObjectCommon;->ocOEFlags:I

    const/16 v4, 0x8

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    goto :goto_2

    .line 907
    :cond_1
    iget-short v3, v0, LFrame/CLO;->loParentType:S

    if-eqz v3, :cond_2

    goto :goto_2

    .line 913
    :cond_2
    iget-short v3, v2, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v3, v4

    if-nez v3, :cond_4

    const/4 v3, 0x3

    if-eq v1, v3, :cond_3

    goto :goto_2

    :cond_3
    const/16 v1, 0xa

    int-to-short v4, v1

    move v11, v4

    goto :goto_1

    :cond_4
    const/16 v11, 0x8

    .line 923
    :goto_1
    iget v1, v2, LOI/CObjectCommon;->ocOEFlags:I

    const/high16 v2, 0x20000

    and-int/2addr v1, v2

    if-nez v1, :cond_5

    .line 925
    iget-short v6, v0, LFrame/CLO;->loHandle:S

    iget-short v7, v0, LFrame/CLO;->loOiHandle:S

    const/high16 v8, -0x80000000

    const/high16 v9, -0x80000000

    const/4 v10, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    move-object v5, p0

    invoke-virtual/range {v5 .. v13}, LRunLoop/CRun;->f_CreateObject(SSIIISII)I

    .line 889
    :cond_5
    :goto_2
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v0}, LFrame/CLOList;->next_LevObj()LFrame/CLO;

    move-result-object v0

    goto :goto_0

    .line 928
    :cond_6
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->assemblePrograms(LRunLoop/CRun;)V

    .line 931
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-wide v2, v2, LApplication/CRunFrame;->fadeTimerDelta:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, LRunLoop/CRun;->rhTimerOld:J

    .line 932
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v0

    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->fadeVblDelta:I

    sub-int/2addr v0, v1

    iput v0, p0, LRunLoop/CRun;->rhVBLOld:I

    return-void
.end method

.method public delStorage(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 7092
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 7095
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 7098
    iget-object v2, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CExtStorage;

    .line 7099
    iget v2, v2, LExtensions/CExtStorage;->id:I

    if-ne v2, p1, :cond_0

    .line 7101
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 7102
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v1, v1, -0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public deleteAllBackdrop2(I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nLayer"
        }
    .end annotation

    if-ltz p1, :cond_5

    .line 4220
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-lt p1, v0, :cond_0

    goto :goto_2

    .line 4225
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, v0, p1

    .line 4226
    iget-object v0, p1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    .line 4229
    iget-object v0, p1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_4

    .line 4232
    iget-object v4, p1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LRunLoop/CBkd2;

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_2

    .line 4235
    iget-object v6, v4, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v6, v6, v5

    if-eqz v6, :cond_1

    .line 4237
    iget-object v6, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v7, v4, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v7, v7, v5

    invoke-virtual {v6, v7}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4238
    iget-object v6, v4, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v3, v6, v5

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 4241
    :cond_2
    iget-object v3, p0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v3, :cond_3

    iget-object v3, v4, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    if-eqz v3, :cond_3

    .line 4243
    iget-object v3, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    iget-object v4, v4, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {v3, v4}, LRunLoop/CRunBaseParent;->rSubABackdrop(Lcom/badlogic/gdx/physics/box2d/Body;)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4247
    :cond_4
    iget-object v0, p1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4248
    iput-object v3, p1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    .line 4251
    iget v0, p1, LFrame/CLayer;->dwOptions:I

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    iput v0, p1, LFrame/CLayer;->dwOptions:I

    .line 4252
    iget-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 p1, p1, 0x2

    int-to-char p1, p1

    iput-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    :cond_5
    :goto_2
    return-void
.end method

.method public deleteBackdrop2At(IIIZ)V
    .locals 28
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "x",
            "y",
            "bFineDetection"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    if-ltz v1, :cond_28

    .line 4260
    iget-object v4, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->nLayers:I

    if-lt v1, v4, :cond_0

    goto/16 :goto_11

    .line 4264
    :cond_0
    iget-object v4, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v4, v4, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v4, v4, v1

    .line 4267
    iget-object v5, v4, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v5, :cond_28

    .line 4274
    iget v5, v4, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v5, v5, 0x20

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 4275
    :goto_0
    iget v8, v4, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v8, v8, 0x40

    if-eqz v8, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    or-int v9, v5, v8

    .line 4278
    iget-object v10, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, v10, LApplication/CRunFrame;->leWidth:I

    .line 4279
    iget-object v11, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v11, v11, LApplication/CRunFrame;->leHeight:I

    .line 4282
    iget-object v12, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v12, v12, LApplication/CRunFrame;->leX:I

    .line 4283
    iget-object v13, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v13, v13, LApplication/CRunFrame;->leY:I

    .line 4286
    iget v14, v4, LFrame/CLayer;->dwOptions:I

    const/4 v15, 0x3

    and-int/2addr v14, v15

    const/4 v6, 0x2

    if-eqz v14, :cond_4

    .line 4288
    iget v14, v4, LFrame/CLayer;->dwOptions:I

    and-int/2addr v14, v7

    if-eqz v14, :cond_3

    int-to-float v12, v12

    .line 4290
    iget v14, v4, LFrame/CLayer;->xCoef:F

    mul-float v12, v12, v14

    float-to-int v12, v12

    .line 4292
    :cond_3
    iget v14, v4, LFrame/CLayer;->dwOptions:I

    and-int/2addr v14, v6

    if-eqz v14, :cond_4

    int-to-float v13, v13

    .line 4294
    iget v14, v4, LFrame/CLayer;->yCoef:F

    mul-float v13, v13, v14

    float-to-int v13, v13

    .line 4299
    :cond_4
    iget v14, v4, LFrame/CLayer;->x:I

    add-int/2addr v12, v14

    .line 4300
    iget v14, v4, LFrame/CLayer;->y:I

    add-int/2addr v13, v14

    if-eqz v5, :cond_5

    .line 4305
    rem-int/2addr v12, v10

    :cond_5
    if-eqz v8, :cond_6

    .line 4309
    rem-int/2addr v13, v11

    .line 4315
    :cond_6
    iget-object v14, v4, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v6, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_2
    if-ge v15, v14, :cond_27

    .line 4319
    iget-object v7, v4, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LRunLoop/CBkd2;

    move/from16 v18, v14

    .line 4323
    iget-short v14, v7, LRunLoop/CBkd2;->nLayer:S

    if-ne v14, v1, :cond_25

    .line 4326
    iget-object v14, v0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_7

    iget-object v14, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    if-eqz v14, :cond_7

    iget-object v14, v7, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    if-eqz v14, :cond_7

    .line 4328
    iget-object v14, v0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    iget-object v1, v7, LRunLoop/CBkd2;->body:Lcom/badlogic/gdx/physics/box2d/Body;

    invoke-virtual {v14, v1}, LRunLoop/CRunBaseParent;->rSubABackdrop(Lcom/badlogic/gdx/physics/box2d/Body;)V

    .line 4331
    :cond_7
    new-instance v1, LServices/CRect;

    invoke-direct {v1}, LServices/CRect;-><init>()V

    .line 4332
    iget-short v14, v7, LRunLoop/CBkd2;->colMode:S

    move/from16 v19, v15

    if-nez v14, :cond_8

    const/4 v14, 0x1

    goto :goto_3

    :cond_8
    const/4 v14, 0x0

    .line 4333
    :goto_3
    iget v15, v7, LRunLoop/CBkd2;->x:I

    sub-int/2addr v15, v12

    iput v15, v1, LServices/CRect;->left:I

    .line 4334
    iget v15, v7, LRunLoop/CBkd2;->y:I

    sub-int/2addr v15, v13

    iput v15, v1, LServices/CRect;->top:I

    .line 4348
    iget v15, v1, LServices/CRect;->left:I

    move/from16 v20, v12

    iget v12, v7, LRunLoop/CBkd2;->width:I

    add-int/2addr v15, v12

    iput v15, v1, LServices/CRect;->right:I

    .line 4349
    iget v12, v1, LServices/CRect;->top:I

    iget v15, v7, LRunLoop/CBkd2;->height:I

    add-int/2addr v12, v15

    iput v12, v1, LServices/CRect;->bottom:I

    if-eqz v9, :cond_1b

    if-eqz v6, :cond_15

    const/4 v12, 0x1

    if-eq v6, v12, :cond_11

    const/4 v12, 0x2

    if-eq v6, v12, :cond_e

    const/4 v12, 0x3

    if-eq v6, v12, :cond_9

    goto/16 :goto_a

    .line 4441
    :cond_9
    iget v6, v1, LServices/CRect;->left:I

    if-gez v6, :cond_a

    .line 4444
    iget v6, v1, LServices/CRect;->left:I

    add-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->left:I

    .line 4445
    iget v6, v1, LServices/CRect;->right:I

    add-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->right:I

    goto :goto_4

    .line 4447
    :cond_a
    iget v6, v1, LServices/CRect;->right:I

    if-le v6, v10, :cond_b

    .line 4450
    iget v6, v1, LServices/CRect;->left:I

    sub-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->left:I

    .line 4451
    iget v6, v1, LServices/CRect;->right:I

    sub-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->right:I

    .line 4453
    :cond_b
    :goto_4
    iget v6, v1, LServices/CRect;->top:I

    if-gez v6, :cond_c

    .line 4456
    iget v6, v1, LServices/CRect;->top:I

    add-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->top:I

    .line 4457
    iget v6, v1, LServices/CRect;->bottom:I

    add-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->bottom:I

    goto :goto_5

    .line 4459
    :cond_c
    iget v6, v1, LServices/CRect;->bottom:I

    if-le v6, v11, :cond_d

    .line 4462
    iget v6, v1, LServices/CRect;->top:I

    sub-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->top:I

    .line 4463
    iget v6, v1, LServices/CRect;->bottom:I

    sub-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->bottom:I

    :cond_d
    :goto_5
    and-int/lit8 v17, v17, -0x5

    goto/16 :goto_9

    :cond_e
    const/4 v12, 0x3

    .line 4414
    iget v6, v1, LServices/CRect;->top:I

    if-gez v6, :cond_f

    .line 4417
    iget v6, v1, LServices/CRect;->top:I

    add-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->top:I

    .line 4418
    iget v6, v1, LServices/CRect;->bottom:I

    add-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->bottom:I

    goto :goto_6

    .line 4420
    :cond_f
    iget v6, v1, LServices/CRect;->bottom:I

    if-le v6, v11, :cond_10

    .line 4423
    iget v6, v1, LServices/CRect;->top:I

    sub-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->top:I

    .line 4424
    iget v6, v1, LServices/CRect;->bottom:I

    sub-int/2addr v6, v11

    iput v6, v1, LServices/CRect;->bottom:I

    :cond_10
    :goto_6
    and-int/lit8 v17, v17, -0x3

    and-int/lit8 v6, v17, 0x1

    if-eqz v6, :cond_14

    goto :goto_8

    :cond_11
    const/4 v12, 0x3

    .line 4387
    iget v6, v1, LServices/CRect;->left:I

    if-gez v6, :cond_12

    .line 4390
    iget v6, v1, LServices/CRect;->left:I

    add-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->left:I

    .line 4391
    iget v6, v1, LServices/CRect;->right:I

    add-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->right:I

    goto :goto_7

    .line 4393
    :cond_12
    iget v6, v1, LServices/CRect;->right:I

    if-le v6, v10, :cond_13

    .line 4396
    iget v6, v1, LServices/CRect;->left:I

    sub-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->left:I

    .line 4397
    iget v6, v1, LServices/CRect;->right:I

    sub-int/2addr v6, v10

    iput v6, v1, LServices/CRect;->right:I

    :cond_13
    :goto_7
    and-int/lit8 v17, v17, -0x2

    and-int/lit8 v6, v17, 0x2

    if-eqz v6, :cond_14

    goto :goto_9

    :cond_14
    const/4 v6, 0x0

    goto :goto_a

    :cond_15
    const/4 v12, 0x3

    if-eqz v5, :cond_19

    .line 4359
    iget v15, v1, LServices/CRect;->left:I

    if-ltz v15, :cond_16

    iget v15, v1, LServices/CRect;->right:I

    if-le v15, v10, :cond_19

    :cond_16
    if-eqz v8, :cond_18

    .line 4362
    iget v6, v1, LServices/CRect;->top:I

    if-ltz v6, :cond_17

    iget v6, v1, LServices/CRect;->bottom:I

    if-le v6, v11, :cond_18

    :cond_17
    or-int/lit8 v17, v17, 0x7

    const/4 v6, 0x3

    goto :goto_a

    :cond_18
    or-int/lit8 v17, v17, 0x1

    :goto_8
    const/4 v6, 0x1

    goto :goto_a

    :cond_19
    if-eqz v8, :cond_1c

    .line 4377
    iget v15, v1, LServices/CRect;->top:I

    if-ltz v15, :cond_1a

    iget v15, v1, LServices/CRect;->bottom:I

    if-le v15, v11, :cond_1c

    :cond_1a
    or-int/lit8 v17, v17, 0x2

    :goto_9
    const/4 v6, 0x2

    goto :goto_a

    :cond_1b
    const/4 v12, 0x3

    .line 4480
    :cond_1c
    :goto_a
    iget v15, v1, LServices/CRect;->left:I

    if-lt v2, v15, :cond_21

    iget v15, v1, LServices/CRect;->top:I

    if-ge v3, v15, :cond_1d

    goto :goto_c

    .line 4485
    :cond_1d
    iget v15, v1, LServices/CRect;->right:I

    if-ge v2, v15, :cond_21

    iget v15, v1, LServices/CRect;->bottom:I

    if-lt v3, v15, :cond_1e

    goto :goto_c

    :cond_1e
    if-eqz p4, :cond_20

    if-eqz v14, :cond_1f

    goto :goto_b

    .line 4499
    :cond_1f
    iget-object v14, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v14, v14, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v15, v7, LRunLoop/CBkd2;->img:S

    invoke-virtual {v14, v15}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v21 .. v27}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v14

    if-eqz v14, :cond_21

    .line 4502
    iget v15, v1, LServices/CRect;->left:I

    sub-int v15, v2, v15

    iget v1, v1, LServices/CRect;->top:I

    sub-int v1, v3, v1

    invoke-virtual {v14, v15, v1}, LSprites/CMask;->testPoint(II)Z

    move-result v1

    if-eqz v1, :cond_21

    :cond_20
    :goto_b
    const/4 v1, 0x1

    goto :goto_d

    :cond_21
    :goto_c
    const/4 v1, 0x0

    :goto_d
    if-eqz v1, :cond_24

    const/4 v1, 0x0

    :goto_e
    const/4 v14, 0x4

    if-ge v1, v14, :cond_23

    .line 4520
    iget-object v14, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v14, v14, v1

    if-eqz v14, :cond_22

    .line 4522
    iget-object v14, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v15, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v15, v15, v1

    invoke-virtual {v14, v15}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4523
    iget-object v14, v7, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v15, 0x0

    aput-object v15, v14, v1

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 4528
    :cond_23
    iget-object v1, v4, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    move/from16 v7, v19

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v15, v7, -0x1

    .line 4543
    iget-object v1, v4, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto :goto_f

    :cond_24
    move/from16 v7, v19

    move v15, v7

    move/from16 v14, v18

    :goto_f
    if-eqz v17, :cond_26

    add-int/lit8 v15, v15, -0x1

    goto :goto_10

    :cond_25
    move/from16 v20, v12

    move v7, v15

    const/4 v12, 0x3

    move/from16 v14, v18

    :cond_26
    :goto_10
    const/4 v1, 0x1

    add-int/2addr v15, v1

    move/from16 v1, p1

    move/from16 v12, v20

    const/4 v7, 0x1

    goto/16 :goto_2

    :cond_27
    if-eqz v16, :cond_28

    .line 4557
    iget v1, v4, LFrame/CLayer;->dwOptions:I

    const/high16 v2, 0x10000

    or-int/2addr v1, v2

    iput v1, v4, LFrame/CLayer;->dwOptions:I

    .line 4558
    iget-char v1, v0, LRunLoop/CRun;->rh3Scrolling:C

    const/4 v2, 0x2

    or-int/2addr v1, v2

    int-to-char v1, v1

    iput-char v1, v0, LRunLoop/CRun;->rh3Scrolling:C

    :cond_28
    :goto_11
    return-void
.end method

.method public destroy_Add(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoNumber"
        }
    .end annotation

    .line 1764
    iget-object v0, p0, LRunLoop/CRun;->rhDestroyList:[I

    div-int/lit8 v1, p1, 0x20

    aget v2, v0, v1

    and-int/lit8 p1, p1, 0x1f

    const/4 v3, 0x1

    shl-int p1, v3, p1

    or-int/2addr p1, v2

    aput p1, v0, v1

    .line 1765
    iget-short p1, p0, LRunLoop/CRun;->rhDestroyPos:S

    add-int/2addr p1, v3

    int-to-short p1, p1

    iput-short p1, p0, LRunLoop/CRun;->rhDestroyPos:S

    return-void
.end method

.method public destroy_List()V
    .locals 10

    .line 1775
    iget-short v0, p0, LRunLoop/CRun;->rhDestroyPos:S

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1783
    :goto_0
    iget v2, p0, LRunLoop/CRun;->rhMaxObjects:I

    if-ge v1, v2, :cond_5

    .line 1785
    iget-object v2, p0, LRunLoop/CRun;->rhDestroyList:[I

    div-int/lit8 v3, v1, 0x20

    aget v4, v2, v3

    if-eqz v4, :cond_4

    .line 1788
    aput v0, v2, v3

    const/4 v2, 0x0

    :goto_1
    if-eqz v4, :cond_3

    const/16 v3, 0x20

    if-ge v2, v3, :cond_3

    and-int/lit8 v3, v4, 0x1

    if-eqz v3, :cond_2

    .line 1794
    iget-object v3, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    add-int v5, v1, v2

    aget-object v3, v3, v5

    const/4 v6, 0x1

    if-eqz v3, :cond_1

    .line 1797
    iget-object v7, v3, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget v7, v7, LRunLoop/CObjInfo;->oilNObjects:I

    if-ne v7, v6, :cond_1

    .line 1799
    iget-object v7, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v8, v3, LObjects/CObject;->hoType:S

    const/high16 v9, -0x210000

    or-int/2addr v8, v9

    invoke-virtual {v7, v3, v8}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 1803
    :cond_1
    invoke-virtual {p0, v5, v0}, LRunLoop/CRun;->f_KillObject(IZ)V

    .line 1804
    iget-short v3, p0, LRunLoop/CRun;->rhDestroyPos:S

    sub-int/2addr v3, v6

    int-to-short v3, v3

    iput-short v3, p0, LRunLoop/CRun;->rhDestroyPos:S

    :cond_2
    shr-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1808
    :cond_3
    iget-short v2, p0, LRunLoop/CRun;->rhDestroyPos:S

    if-nez v2, :cond_4

    return-void

    :cond_4
    add-int/lit8 v1, v1, 0x20

    goto :goto_0

    :cond_5
    return-void
.end method

.method public displayBkd2Layer(LFrame/CLayer;IIIIZ)V
    .locals 55
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pLayer",
            "nLayer",
            "flags",
            "x2edit",
            "y2edit",
            "flgColMaskEmpty"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p4

    move/from16 v9, p5

    .line 4569
    new-instance v10, LServices/CRect;

    invoke-direct {v10}, LServices/CRect;-><init>()V

    .line 4572
    iget-object v0, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v0, v0, 0x20

    const/4 v12, 0x1

    if-eqz v0, :cond_0

    const/4 v13, 0x1

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    :goto_0
    and-int/lit8 v0, p3, 0x10

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 4575
    :goto_1
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-nez v1, :cond_2

    const/4 v14, 0x0

    goto :goto_2

    :cond_2
    move v14, v0

    .line 4580
    :goto_2
    iget-object v0, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leX:I

    .line 4581
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leY:I

    .line 4583
    iget v2, v7, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_3

    const/4 v15, 0x1

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    .line 4584
    :goto_3
    iget v2, v7, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_4

    const/16 v16, 0x1

    goto :goto_4

    :cond_4
    const/16 v16, 0x0

    :goto_4
    if-nez v15, :cond_6

    if-eqz v16, :cond_5

    goto :goto_5

    :cond_5
    const/16 v17, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    const/16 v17, 0x1

    .line 4587
    :goto_6
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v2, LApplication/CRunFrame;->leWidth:I

    .line 4588
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v2, LApplication/CRunFrame;->leHeight:I

    .line 4590
    iget v2, v7, LFrame/CLayer;->dwOptions:I

    const/4 v3, 0x3

    and-int/2addr v2, v3

    const/4 v11, 0x2

    if-eqz v2, :cond_8

    .line 4592
    iget v2, v7, LFrame/CLayer;->dwOptions:I

    and-int/2addr v2, v12

    if-eqz v2, :cond_7

    int-to-float v0, v0

    .line 4594
    iget v2, v7, LFrame/CLayer;->xCoef:F

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 4596
    :cond_7
    iget v2, v7, LFrame/CLayer;->dwOptions:I

    and-int/2addr v2, v11

    if-eqz v2, :cond_8

    int-to-float v1, v1

    .line 4598
    iget v2, v7, LFrame/CLayer;->yCoef:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 4603
    :cond_8
    iget v2, v7, LFrame/CLayer;->x:I

    add-int/2addr v0, v2

    .line 4604
    iget v2, v7, LFrame/CLayer;->y:I

    add-int/2addr v1, v2

    if-eqz v15, :cond_9

    .line 4609
    rem-int/2addr v0, v5

    :cond_9
    move/from16 v18, v0

    if-eqz v16, :cond_a

    .line 4613
    rem-int/2addr v1, v4

    :cond_a
    move/from16 v19, v1

    .line 4617
    iget v0, v7, LFrame/CLayer;->dwOptions:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    const/4 v2, 0x4

    const/16 v20, 0x0

    if-eqz v0, :cond_d

    .line 4619
    iget-object v0, v7, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v0, :cond_d

    .line 4622
    iget-object v11, v7, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LRunLoop/CBkd2;

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v2, :cond_c

    .line 4627
    iget-object v2, v11, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v2, v2, v12

    if-eqz v2, :cond_b

    .line 4629
    iget-object v2, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v1, v11, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v1, v1, v12

    invoke-virtual {v2, v1}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4630
    iget-object v1, v11, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v1, v12

    :cond_b
    add-int/lit8 v12, v12, 0x1

    const/high16 v1, 0x20000

    const/4 v2, 0x4

    goto :goto_8

    :cond_c
    add-int/lit8 v3, v3, 0x1

    const/high16 v1, 0x20000

    const/4 v2, 0x4

    const/4 v11, 0x2

    const/4 v12, 0x1

    goto :goto_7

    .line 4637
    :cond_d
    iget v0, v7, LFrame/CLayer;->dwOptions:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-nez v0, :cond_3f

    .line 4639
    iget v0, v7, LFrame/CLayer;->dwOptions:I

    const/4 v2, 0x4

    and-int/2addr v0, v2

    if-nez v0, :cond_e

    const/4 v11, 0x1

    goto :goto_9

    :cond_e
    const/4 v11, 0x0

    .line 4643
    :goto_9
    iget-object v0, v7, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v12

    move/from16 v22, p6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v12, :cond_3f

    .line 4646
    iget-object v2, v7, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LRunLoop/CBkd2;

    move/from16 p6, v3

    .line 4651
    iget v3, v2, LRunLoop/CBkd2;->x:I

    sub-int v3, v3, v18

    .line 4652
    iget v7, v2, LRunLoop/CBkd2;->y:I

    sub-int v7, v7, v19

    .line 4655
    iput v3, v10, LServices/CRect;->left:I

    .line 4656
    iput v7, v10, LServices/CRect;->top:I

    .line 4658
    iget-short v7, v2, LRunLoop/CBkd2;->img:S

    .line 4659
    iget-object v3, v6, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v7}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    move/from16 v33, v12

    if-eqz v3, :cond_f

    .line 4663
    iget v12, v2, LRunLoop/CBkd2;->spriteFlag:I

    const/high16 v24, 0x400000

    and-int v12, v12, v24

    if-nez v12, :cond_f

    .line 4665
    iget v12, v10, LServices/CRect;->left:I

    invoke-virtual {v3}, LBanks/CImage;->getXSpot()I

    move-result v24

    sub-int v12, v12, v24

    iput v12, v10, LServices/CRect;->left:I

    .line 4666
    iget v12, v10, LServices/CRect;->top:I

    invoke-virtual {v3}, LBanks/CImage;->getYSpot()I

    move-result v3

    sub-int/2addr v12, v3

    iput v12, v10, LServices/CRect;->top:I

    .line 4678
    :cond_f
    iget v3, v10, LServices/CRect;->left:I

    iget v12, v2, LRunLoop/CBkd2;->width:I

    add-int/2addr v3, v12

    iput v3, v10, LServices/CRect;->right:I

    .line 4679
    iget v3, v10, LServices/CRect;->top:I

    iget v12, v2, LRunLoop/CBkd2;->height:I

    add-int/2addr v3, v12

    iput v3, v10, LServices/CRect;->bottom:I

    if-nez v13, :cond_12

    if-nez v17, :cond_12

    .line 4682
    iget v12, v10, LServices/CRect;->left:I

    add-int/lit8 v25, v8, 0x40

    add-int/lit8 v3, v25, 0x20

    if-ge v12, v3, :cond_10

    iget v3, v10, LServices/CRect;->top:I

    add-int/lit8 v12, v9, 0x10

    if-ge v3, v12, :cond_10

    iget v3, v10, LServices/CRect;->right:I

    const/16 v12, -0x60

    if-le v3, v12, :cond_10

    iget v3, v10, LServices/CRect;->bottom:I

    const/16 v12, -0x10

    if-gt v3, v12, :cond_12

    .line 4687
    :cond_10
    iget-object v3, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v1

    if-eqz v3, :cond_11

    .line 4689
    iget-object v3, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v7, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v7, v7, v1

    invoke-virtual {v3, v7}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4690
    iget-object v2, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v2, v1

    :cond_11
    move/from16 v3, p6

    move/from16 v34, v1

    move/from16 v40, v4

    move/from16 v41, v5

    move/from16 v35, v15

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/16 v39, 0x3

    goto/16 :goto_1d

    :cond_12
    if-eqz v17, :cond_29

    if-eqz v1, :cond_1f

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1b

    const/4 v3, 0x2

    if-eq v1, v3, :cond_18

    const/4 v3, 0x3

    if-eq v1, v3, :cond_13

    goto/16 :goto_13

    .line 4802
    :cond_13
    iget v3, v10, LServices/CRect;->left:I

    if-gez v3, :cond_14

    .line 4805
    iget v3, v10, LServices/CRect;->left:I

    add-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->left:I

    .line 4806
    iget v3, v10, LServices/CRect;->right:I

    add-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->right:I

    goto :goto_b

    .line 4808
    :cond_14
    iget v3, v10, LServices/CRect;->right:I

    if-le v3, v5, :cond_15

    .line 4811
    iget v3, v10, LServices/CRect;->left:I

    sub-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->left:I

    .line 4812
    iget v3, v10, LServices/CRect;->right:I

    sub-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->right:I

    .line 4814
    :cond_15
    :goto_b
    iget v3, v10, LServices/CRect;->top:I

    if-gez v3, :cond_16

    .line 4817
    iget v3, v10, LServices/CRect;->top:I

    add-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->top:I

    .line 4818
    iget v3, v10, LServices/CRect;->bottom:I

    add-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->bottom:I

    goto :goto_c

    .line 4820
    :cond_16
    iget v3, v10, LServices/CRect;->bottom:I

    if-le v3, v4, :cond_17

    .line 4823
    iget v3, v10, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->top:I

    .line 4824
    iget v3, v10, LServices/CRect;->bottom:I

    sub-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->bottom:I

    :cond_17
    :goto_c
    and-int/lit8 v0, v0, -0x5

    goto :goto_f

    .line 4775
    :cond_18
    iget v3, v10, LServices/CRect;->top:I

    if-gez v3, :cond_19

    .line 4778
    iget v3, v10, LServices/CRect;->top:I

    add-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->top:I

    .line 4779
    iget v3, v10, LServices/CRect;->bottom:I

    add-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->bottom:I

    goto :goto_d

    .line 4781
    :cond_19
    iget v3, v10, LServices/CRect;->bottom:I

    if-le v3, v4, :cond_1a

    .line 4784
    iget v3, v10, LServices/CRect;->top:I

    sub-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->top:I

    .line 4785
    iget v3, v10, LServices/CRect;->bottom:I

    sub-int/2addr v3, v4

    iput v3, v10, LServices/CRect;->bottom:I

    :cond_1a
    :goto_d
    and-int/lit8 v0, v0, -0x3

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_1e

    move v12, v0

    move/from16 v25, v1

    const/16 v34, 0x1

    goto/16 :goto_14

    .line 4748
    :cond_1b
    iget v3, v10, LServices/CRect;->left:I

    if-gez v3, :cond_1c

    .line 4751
    iget v3, v10, LServices/CRect;->left:I

    add-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->left:I

    .line 4752
    iget v3, v10, LServices/CRect;->right:I

    add-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->right:I

    goto :goto_e

    .line 4754
    :cond_1c
    iget v3, v10, LServices/CRect;->right:I

    if-le v3, v5, :cond_1d

    .line 4757
    iget v3, v10, LServices/CRect;->left:I

    sub-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->left:I

    .line 4758
    iget v3, v10, LServices/CRect;->right:I

    sub-int/2addr v3, v5

    iput v3, v10, LServices/CRect;->right:I

    :cond_1d
    :goto_e
    and-int/lit8 v0, v0, -0x2

    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1e

    :goto_f
    move v12, v0

    move/from16 v25, v1

    const/16 v34, 0x2

    goto/16 :goto_14

    :cond_1e
    move v12, v0

    move/from16 v25, v1

    const/16 v34, 0x0

    goto/16 :goto_14

    :cond_1f
    if-eqz v15, :cond_23

    .line 4703
    iget v3, v10, LServices/CRect;->left:I

    if-ltz v3, :cond_20

    iget v3, v10, LServices/CRect;->right:I

    if-le v3, v5, :cond_23

    :cond_20
    if-eqz v16, :cond_22

    .line 4706
    iget v3, v10, LServices/CRect;->top:I

    if-ltz v3, :cond_21

    iget v3, v10, LServices/CRect;->bottom:I

    if-le v3, v4, :cond_22

    :cond_21
    or-int/lit8 v0, v0, 0x7

    const/4 v3, 0x3

    goto :goto_10

    :cond_22
    or-int/lit8 v0, v0, 0x1

    const/4 v3, 0x1

    goto :goto_10

    :cond_23
    if-eqz v16, :cond_25

    .line 4721
    iget v3, v10, LServices/CRect;->top:I

    if-ltz v3, :cond_24

    iget v3, v10, LServices/CRect;->bottom:I

    if-le v3, v4, :cond_25

    :cond_24
    or-int/lit8 v0, v0, 0x2

    const/4 v3, 0x2

    goto :goto_10

    :cond_25
    move v3, v1

    :goto_10
    and-int/lit8 v12, v0, 0x1

    if-nez v12, :cond_26

    .line 4728
    iget-object v12, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/16 v21, 0x1

    aget-object v12, v12, v21

    if-eqz v12, :cond_26

    .line 4730
    iget-object v12, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    move/from16 v25, v1

    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v1, v1, v21

    invoke-virtual {v12, v1}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4731
    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v1, v21

    goto :goto_11

    :cond_26
    move/from16 v25, v1

    :goto_11
    and-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_27

    .line 4733
    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v12, 0x2

    aget-object v1, v1, v12

    if-eqz v1, :cond_27

    .line 4735
    iget-object v1, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    move/from16 v27, v3

    iget-object v3, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v12

    invoke-virtual {v1, v3}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4736
    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v1, v12

    goto :goto_12

    :cond_27
    move/from16 v27, v3

    :goto_12
    and-int/lit8 v1, v0, 0x4

    if-nez v1, :cond_28

    .line 4738
    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    const/4 v3, 0x3

    aget-object v1, v1, v3

    if-eqz v1, :cond_28

    .line 4740
    iget-object v1, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v12, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v12, v12, v3

    invoke-virtual {v1, v12}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4741
    iget-object v1, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v1, v3

    :cond_28
    move v12, v0

    move/from16 v34, v27

    goto :goto_14

    :cond_29
    :goto_13
    move/from16 v25, v1

    move v12, v0

    move/from16 v34, v25

    .line 4836
    :goto_14
    iget v3, v10, LServices/CRect;->left:I

    .line 4837
    iget v1, v10, LServices/CRect;->top:I

    .line 4838
    iget-short v0, v2, LRunLoop/CBkd2;->obstacleType:S

    move/from16 v27, v1

    .line 4839
    iget-short v1, v2, LRunLoop/CBkd2;->colMode:S

    move/from16 v28, v3

    if-nez v1, :cond_2a

    const/4 v1, 0x1

    goto :goto_15

    :cond_2a
    const/4 v1, 0x0

    :goto_15
    const/4 v3, 0x3

    if-ne v0, v3, :cond_2b

    .line 4844
    iget v1, v10, LServices/CRect;->left:I

    iget v3, v10, LServices/CRect;->top:I

    move/from16 v29, v4

    iget v4, v10, LServices/CRect;->right:I

    move/from16 v30, v5

    iget v5, v10, LServices/CRect;->bottom:I

    move/from16 v35, v15

    move v15, v0

    move-object/from16 v0, p0

    move/from16 v36, v25

    move/from16 v25, v1

    move/from16 v1, p2

    move-object/from16 v23, v2

    move/from16 v37, v12

    const/4 v12, 0x4

    move/from16 v2, v25

    move/from16 v38, p6

    const/16 v39, 0x3

    move/from16 v40, v29

    move/from16 v41, v30

    invoke-virtual/range {v0 .. v5}, LRunLoop/CRun;->y_Ladder_Add(IIIII)V

    const/4 v1, 0x1

    goto :goto_16

    :cond_2b
    move/from16 v38, p6

    move-object/from16 v23, v2

    move/from16 v40, v4

    move/from16 v41, v5

    move/from16 v37, v12

    move/from16 v35, v15

    move/from16 v36, v25

    const/4 v12, 0x4

    const/16 v39, 0x3

    move v15, v0

    :goto_16
    if-nez p2, :cond_36

    if-eqz v14, :cond_36

    if-eq v15, v12, :cond_36

    if-nez v13, :cond_2d

    .line 4849
    iget v0, v10, LServices/CRect;->right:I

    const/16 v2, -0x60

    if-lt v0, v2, :cond_2c

    iget v0, v10, LServices/CRect;->bottom:I

    const/16 v2, -0x10

    if-ge v0, v2, :cond_2d

    :cond_2c
    iget v0, v10, LServices/CRect;->left:I

    add-int/lit8 v2, v8, 0x40

    add-int/lit8 v2, v2, 0x20

    if-gt v0, v2, :cond_36

    iget v0, v10, LServices/CRect;->top:I

    add-int/lit8 v2, v9, 0x10

    if-gt v0, v2, :cond_36

    :cond_2d
    if-eqz v13, :cond_2e

    .line 4858
    iget v0, v10, LServices/CRect;->left:I

    add-int v0, v0, v18

    iput v0, v10, LServices/CRect;->left:I

    .line 4859
    iget v0, v10, LServices/CRect;->top:I

    add-int v0, v0, v19

    iput v0, v10, LServices/CRect;->top:I

    .line 4860
    iget v0, v10, LServices/CRect;->right:I

    add-int v0, v0, v18

    iput v0, v10, LServices/CRect;->right:I

    .line 4861
    iget v0, v10, LServices/CRect;->bottom:I

    add-int v0, v0, v19

    iput v0, v10, LServices/CRect;->bottom:I

    :cond_2e
    const/4 v0, 0x1

    if-ne v15, v0, :cond_2f

    const/16 v22, 0x0

    const/16 v47, 0x3

    goto :goto_17

    :cond_2f
    const/16 v47, 0x0

    :goto_17
    if-nez v22, :cond_32

    if-nez v1, :cond_30

    .line 4877
    iget-object v0, v6, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0, v7}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v48

    const/16 v49, 0x0

    const/16 v50, 0x0

    const-wide/high16 v51, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v53, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v48 .. v54}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v0

    goto :goto_18

    :cond_30
    move-object/from16 v0, v20

    :goto_18
    if-nez v0, :cond_31

    .line 4880
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v10, LServices/CRect;->left:I

    iget v4, v10, LServices/CRect;->top:I

    iget v5, v10, LServices/CRect;->right:I

    iget v12, v10, LServices/CRect;->bottom:I

    move-object/from16 v42, v2

    move/from16 v43, v3

    move/from16 v44, v4

    move/from16 v45, v5

    move/from16 v46, v12

    invoke-virtual/range {v42 .. v47}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_19

    .line 4884
    :cond_31
    iget-object v2, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v10, LServices/CRect;->left:I

    iget v4, v10, LServices/CRect;->top:I

    const/16 v46, 0x3

    move-object/from16 v42, v2

    move-object/from16 v43, v0

    move/from16 v44, v3

    move/from16 v45, v4

    invoke-virtual/range {v42 .. v47}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    goto :goto_19

    :cond_32
    move-object/from16 v0, v20

    :goto_19
    const/4 v2, 0x2

    if-ne v15, v2, :cond_35

    if-nez v1, :cond_33

    .line 4893
    iget-object v0, v6, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0, v7}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v42

    const/16 v43, 0x0

    const/16 v44, 0x0

    const-wide/high16 v45, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v47, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v42 .. v48}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v0

    :cond_33
    if-nez v0, :cond_34

    .line 4896
    iget-object v0, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v1, v10, LServices/CRect;->left:I

    iget v2, v10, LServices/CRect;->top:I

    iget v3, v10, LServices/CRect;->right:I

    iget v4, v10, LServices/CRect;->top:I

    sget v5, LSprites/CColMask;->HEIGHT_PLATFORM:I

    add-int/2addr v4, v5

    iget v5, v10, LServices/CRect;->bottom:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v46

    const/16 v47, 0x2

    move-object/from16 v42, v0

    move/from16 v43, v1

    move/from16 v44, v2

    move/from16 v45, v3

    invoke-virtual/range {v42 .. v47}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_1a

    .line 4900
    :cond_34
    iget-object v1, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v2, v10, LServices/CRect;->left:I

    iget v3, v10, LServices/CRect;->top:I

    invoke-virtual {v1, v0, v2, v3}, LSprites/CColMask;->orPlatformMask(LSprites/CMask;II)V

    :goto_1a
    const/16 v22, 0x0

    :cond_35
    if-eqz v13, :cond_36

    .line 4908
    iget v0, v10, LServices/CRect;->left:I

    sub-int v0, v0, v18

    iput v0, v10, LServices/CRect;->left:I

    .line 4909
    iget v0, v10, LServices/CRect;->top:I

    sub-int v0, v0, v19

    iput v0, v10, LServices/CRect;->top:I

    .line 4910
    iget v0, v10, LServices/CRect;->right:I

    sub-int v0, v0, v18

    iput v0, v10, LServices/CRect;->right:I

    .line 4911
    iget v0, v10, LServices/CRect;->bottom:I

    sub-int v0, v0, v19

    iput v0, v10, LServices/CRect;->bottom:I

    .line 4916
    :cond_36
    iget v0, v10, LServices/CRect;->left:I

    if-gt v0, v8, :cond_3c

    iget v0, v10, LServices/CRect;->top:I

    if-gt v0, v9, :cond_3c

    iget v0, v10, LServices/CRect;->right:I

    if-ltz v0, :cond_3c

    iget v0, v10, LServices/CRect;->bottom:I

    if-ltz v0, :cond_3c

    const v0, 0x80008

    if-nez v11, :cond_37

    const v0, 0x80208

    :cond_37
    const/4 v1, 0x1

    if-ne v15, v1, :cond_38

    const v1, 0x10001

    or-int/2addr v0, v1

    :cond_38
    const/4 v1, 0x2

    if-ne v15, v1, :cond_39

    const v2, 0x20001

    or-int/2addr v0, v2

    :cond_39
    move-object/from16 v2, v23

    .line 4935
    iget v3, v2, LRunLoop/CBkd2;->spriteFlag:I

    or-int/2addr v0, v3

    .line 4937
    iget-object v3, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v36

    if-nez v3, :cond_3b

    .line 4939
    iget-boolean v3, v2, LRunLoop/CBkd2;->antialias:Z

    if-eqz v3, :cond_3a

    const/high16 v3, 0x20000000

    or-int/2addr v0, v3

    :cond_3a
    move/from16 v31, v0

    .line 4942
    iget-object v0, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    iget-object v3, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-short v4, v2, LRunLoop/CBkd2;->nLayer:S

    const/high16 v5, 0x10000000

    mul-int/lit8 v12, v38, 0x4

    add-int/2addr v12, v5

    add-int v29, v12, v36

    const/16 v30, 0x0

    const/16 v32, 0x0

    move-object/from16 v24, v3

    move/from16 v25, v28

    move/from16 v26, v27

    move/from16 v27, v7

    move/from16 v28, v4

    invoke-virtual/range {v24 .. v32}, LSprites/CSpriteGen;->addSprite(IISSIIILObjects/CObject;)LSprites/CSprite;

    move-result-object v3

    aput-object v3, v0, v36

    .line 4944
    iget-object v0, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v36

    iget v4, v2, LRunLoop/CBkd2;->inkEffect:I

    iget v5, v2, LRunLoop/CBkd2;->inkEffectParam:I

    iget v2, v2, LRunLoop/CBkd2;->bkdEffectShader:I

    invoke-virtual {v0, v3, v4, v5, v2}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    goto :goto_1b

    .line 4950
    :cond_3b
    iget-object v0, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v2, v2, v36

    move/from16 v4, v27

    move/from16 v3, v28

    invoke-virtual {v0, v2, v3, v4, v7}, LSprites/CSpriteGen;->modifSprite(LSprites/CSprite;IIS)V

    goto :goto_1b

    :cond_3c
    move-object/from16 v2, v23

    const/4 v1, 0x2

    .line 4958
    iget-object v0, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v0, v0, v36

    if-eqz v0, :cond_3d

    .line 4960
    iget-object v0, v6, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v3, v3, v36

    invoke-virtual {v0, v3}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 4961
    iget-object v0, v2, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v20, v0, v36

    :cond_3d
    :goto_1b
    if-eqz v37, :cond_3e

    add-int/lit8 v3, v38, -0x1

    move/from16 v0, v37

    goto :goto_1c

    :cond_3e
    move/from16 v0, v37

    move/from16 v3, v38

    :goto_1c
    const/4 v2, 0x1

    :goto_1d
    add-int/2addr v3, v2

    move-object/from16 v7, p1

    move/from16 v12, v33

    move/from16 v1, v34

    move/from16 v15, v35

    move/from16 v4, v40

    move/from16 v5, v41

    const/4 v2, 0x4

    goto/16 :goto_a

    :cond_3f
    return-void
.end method

.method public doRunLoop()I
    .locals 6

    .line 594
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short v1, v0, LApplication/CRunApp;->appRunFlags:S

    or-int/lit8 v1, v1, 0x4

    int-to-short v1, v1

    iput-short v1, v0, LApplication/CRunApp;->appRunFlags:S

    .line 595
    invoke-virtual {p0}, LRunLoop/CRun;->f_GameLoop()I

    move-result v0

    .line 596
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short v2, v1, LApplication/CRunApp;->appRunFlags:S

    and-int/lit8 v2, v2, -0x5

    int-to-short v2, v2

    iput-short v2, v1, LApplication/CRunApp;->appRunFlags:S

    .line 602
    iget-short v1, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_0

    .line 604
    invoke-virtual {p0}, LRunLoop/CRun;->f_RemoveObjects()V

    .line 605
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, LRunLoop/CRun;->rhTimerOld:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, LApplication/CRunFrame;->fadeTimerDelta:J

    .line 606
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v2}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v2

    iget v3, p0, LRunLoop/CRun;->rhVBLOld:I

    sub-int/2addr v2, v3

    iput v2, v1, LApplication/CRunFrame;->fadeVblDelta:I

    const/4 v1, 0x1

    .line 607
    invoke-virtual {p0, v1}, LRunLoop/CRun;->y_KillLevel(Z)V

    .line 608
    iget-object v1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v1}, LEvents/CEventProgram;->unBranchPrograms()V

    :cond_0
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, -0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x5

    if-eq v0, v2, :cond_2

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 661
    :pswitch_0
    invoke-virtual {p0}, LRunLoop/CRun;->appletPause()V

    .line 662
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    goto :goto_1

    .line 624
    :pswitch_1
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-boolean v2, v2, LApplication/CRunFrame;->fade:Z

    if-eqz v2, :cond_1

    goto :goto_1

    .line 630
    :cond_1
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0}, LApplication/CSoundPlayer;->stopAllSounds()V

    .line 631
    invoke-virtual {p0}, LRunLoop/CRun;->killFrameObjects()V

    .line 632
    invoke-virtual {p0, v1}, LRunLoop/CRun;->y_KillLevel(Z)V

    .line 633
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->unBranchPrograms()V

    .line 634
    invoke-virtual {p0}, LRunLoop/CRun;->freeRunHeader()V

    .line 637
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v1, v0, LApplication/CRunFrame;->leLastScrlX:I

    iput v1, v0, LApplication/CRunFrame;->leX:I

    .line 638
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v1, v0, LApplication/CRunFrame;->leLastScrlY:I

    iput v1, v0, LApplication/CRunFrame;->leY:I

    .line 639
    invoke-virtual {p0}, LRunLoop/CRun;->allocRunHeader()I

    .line 640
    invoke-virtual {p0}, LRunLoop/CRun;->initAsmLoop()V

    .line 641
    invoke-virtual {p0}, LRunLoop/CRun;->y_InitLevel()V

    .line 642
    invoke-virtual {p0}, LRunLoop/CRun;->prepareFrame()I

    .line 644
    invoke-virtual {p0, v1}, LRunLoop/CRun;->createFrameObjects(Z)I

    .line 645
    invoke-virtual {p0}, LRunLoop/CRun;->loadGlobalObjectsData()V

    const/16 v0, 0xa

    .line 646
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    const/4 v0, 0x0

    .line 647
    iput-object v0, p0, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    .line 648
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->prepareProgram()V

    .line 649
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->assemblePrograms(LRunLoop/CRun;)V

    .line 650
    invoke-virtual {p0}, LRunLoop/CRun;->f_InitLoop()V

    .line 652
    iput v1, p0, LRunLoop/CRun;->rhQuitParam:I

    goto :goto_0

    .line 617
    :cond_2
    iput-short v1, p0, LRunLoop/CRun;->rhQuit:S

    .line 618
    invoke-virtual {p0}, LRunLoop/CRun;->pause()V

    :goto_0
    const/4 v0, 0x0

    goto :goto_1

    .line 657
    :cond_3
    :pswitch_2
    iget-object v1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const v2, -0x30003

    invoke-virtual {v1, v2}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_4
    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public eoglList_addObject(LExtensions/CRunExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ext"
        }
    .end annotation

    .line 1733
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1734
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    .line 1735
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1736
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public eoglList_call()V
    .locals 2

    .line 1740
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1745
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/CRunExtension;

    .line 1746
    invoke-virtual {v1}, LExtensions/CRunExtension;->onEndOfGameLoop()V

    goto :goto_0

    .line 1747
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->eoglList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public evaluateAsLowercase(LExpressions/CExp;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "token"
        }
    .end annotation

    .line 6283
    instance-of v0, p1, LExpressions/EXP_STRING;

    if-eqz v0, :cond_0

    .line 6284
    check-cast p1, LExpressions/EXP_STRING;

    invoke-virtual {p1, p0}, LExpressions/EXP_STRING;->evaluateAsLowercase(LRunLoop/CRun;)V

    goto :goto_0

    .line 6287
    :cond_0
    invoke-virtual {p1, p0}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    .line 6289
    iget-object p1, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget v0, p0, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, p1, v0

    .line 6291
    iget-byte v0, p1, LExpressions/CValue;->type:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 6292
    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public f_CreateObject(SSIIISII)I
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "hlo",
            "oi",
            "coordX",
            "coordY",
            "initDir",
            "flags",
            "nLayer",
            "numCreation"
        }
    .end annotation

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    .line 1377
    new-instance v3, LRunLoop/CCreateObjectInfo;

    invoke-direct {v3}, LRunLoop/CCreateObjectInfo;-><init>()V

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v1, v4, :cond_0

    .line 1384
    iget-object v6, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v6, v6, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v6, p1}, LFrame/CLOList;->getLOFromHandle(S)LFrame/CLO;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v5

    .line 1389
    :goto_0
    iget-object v7, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v7, v2}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v7

    .line 1390
    iget-object v8, v7, LOI/COI;->oiOC:LOI/COC;

    check-cast v8, LOI/CObjectCommon;

    .line 1394
    iget-short v9, v8, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v9, v9, 0x8

    if-nez v9, :cond_1

    or-int/lit8 v9, p6, 0x2

    int-to-short v9, v9

    goto :goto_1

    :cond_1
    move/from16 v9, p6

    .line 1401
    :goto_1
    iget v10, v0, LRunLoop/CRun;->rhNObjects:I

    iget v11, v0, LRunLoop/CRun;->rhMaxObjects:I

    if-lt v10, v11, :cond_2

    goto :goto_3

    .line 1408
    :cond_2
    iget-short v10, v7, LOI/COI;->oiType:S

    packed-switch v10, :pswitch_data_0

    .line 1435
    :pswitch_0
    new-instance v10, LObjects/CExtension;

    iget-short v11, v7, LOI/COI;->oiType:S

    invoke-direct {v10, v11, p0}, LObjects/CExtension;-><init>(ILRunLoop/CRun;)V

    .line 1436
    move-object v11, v10

    check-cast v11, LObjects/CExtension;

    iget-object v11, v11, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    if-nez v11, :cond_3

    move-object v10, v5

    goto :goto_2

    .line 1432
    :pswitch_1
    new-instance v10, LObjects/CCCA;

    invoke-direct {v10}, LObjects/CCCA;-><init>()V

    goto :goto_2

    .line 1426
    :pswitch_2
    new-instance v10, LObjects/CCounter;

    invoke-direct {v10}, LObjects/CCounter;-><init>()V

    goto :goto_2

    .line 1423
    :pswitch_3
    new-instance v10, LObjects/CLives;

    invoke-direct {v10}, LObjects/CLives;-><init>()V

    goto :goto_2

    .line 1420
    :pswitch_4
    new-instance v10, LObjects/CScore;

    invoke-direct {v10}, LObjects/CScore;-><init>()V

    goto :goto_2

    .line 1417
    :pswitch_5
    new-instance v10, LObjects/CQuestion;

    invoke-direct {v10}, LObjects/CQuestion;-><init>()V

    goto :goto_2

    .line 1414
    :pswitch_6
    new-instance v10, LObjects/CText;

    invoke-direct {v10}, LObjects/CText;-><init>()V

    goto :goto_2

    .line 1411
    :pswitch_7
    new-instance v10, LObjects/CActive;

    invoke-direct {v10}, LObjects/CActive;-><init>()V

    :cond_3
    :goto_2
    if-nez v10, :cond_4

    :goto_3
    return v4

    :cond_4
    if-gez p8, :cond_6

    const/4 v11, 0x0

    .line 1450
    :goto_4
    iget v12, v0, LRunLoop/CRun;->rhMaxObjects:I

    if-ge v11, v12, :cond_7

    .line 1452
    iget-object v12, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v12, v12, v11

    if-nez v12, :cond_5

    goto :goto_5

    :cond_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_6
    move/from16 v11, p8

    .line 1458
    :cond_7
    :goto_5
    iget v12, v0, LRunLoop/CRun;->rhMaxObjects:I

    if-lt v11, v12, :cond_8

    return v4

    .line 1462
    :cond_8
    iget-object v12, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aput-object v10, v12, v11

    .line 1463
    iget v12, v0, LRunLoop/CRun;->rhNObjects:I

    const/4 v13, 0x1

    add-int/2addr v12, v13

    iput v12, v0, LRunLoop/CRun;->rhNObjects:I

    .line 1464
    iget v12, v8, LOI/CObjectCommon;->ocIdentifier:I

    iput v12, v10, LObjects/CObject;->hoIdentifier:I

    .line 1465
    iget v12, v8, LOI/CObjectCommon;->ocOEFlags:I

    iput v12, v10, LObjects/CObject;->hoOEFlags:I

    .line 1466
    iget v12, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v12, v12, 0x80

    if-nez v12, :cond_9

    instance-of v12, v10, LObjects/CCCA;

    if-eqz v12, :cond_a

    .line 1469
    :cond_9
    iget v12, v10, LObjects/CObject;->hoOEFlags:I

    or-int/lit16 v12, v12, 0x200

    iput v12, v10, LObjects/CObject;->hoOEFlags:I

    .line 1474
    :cond_a
    iget v12, v0, LRunLoop/CRun;->rh4ObjectCurCreate:I

    if-le v11, v12, :cond_b

    .line 1476
    iget v12, v0, LRunLoop/CRun;->rh4ObjectAddCreate:I

    add-int/2addr v12, v13

    iput v12, v0, LRunLoop/CRun;->rh4ObjectAddCreate:I

    :cond_b
    int-to-short v12, v11

    .line 1482
    iput-short v12, v10, LObjects/CObject;->hoNumber:S

    .line 1483
    iget-short v12, v0, LRunLoop/CRun;->rh2CreationCount:S

    add-int/2addr v12, v13

    int-to-short v12, v12

    iput-short v12, v0, LRunLoop/CRun;->rh2CreationCount:S

    if-nez v12, :cond_c

    .line 1486
    iput-short v13, v0, LRunLoop/CRun;->rh2CreationCount:S

    .line 1488
    :cond_c
    iget-short v12, v0, LRunLoop/CRun;->rh2CreationCount:S

    iput-short v12, v10, LObjects/CObject;->hoCreationId:S

    .line 1489
    iput-short v2, v10, LObjects/CObject;->hoOi:S

    .line 1490
    iput-short v1, v10, LObjects/CObject;->hoHFII:S

    .line 1491
    iget-short v1, v7, LOI/COI;->oiType:S

    iput-short v1, v10, LObjects/CObject;->hoType:S

    .line 1492
    invoke-virtual {p0, v10}, LRunLoop/CRun;->oi_Insert(LObjects/CObject;)V

    .line 1493
    iput-object v0, v10, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    .line 1494
    iput-boolean v13, v10, LObjects/CObject;->hoCallRoutine:Z

    .line 1499
    iget v1, v7, LOI/COI;->oiLoadFlags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_d

    .line 1500
    iget-object v1, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v7, v1}, LOI/COI;->loadOnCall(LApplication/CRunApp;)V

    .line 1504
    :cond_d
    iput-object v8, v10, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    .line 1507
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    const v2, 0x8000

    and-int/2addr v1, v2

    if-nez v1, :cond_f

    .line 1510
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, -0x4001

    iput v1, v10, LObjects/CObject;->hoOEFlags:I

    .line 1513
    iget-short v1, v10, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_e

    .line 1516
    iget-object v1, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_e

    .line 1518
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    or-int/lit16 v1, v1, 0x4000

    iput v1, v10, LObjects/CObject;->hoOEFlags:I

    .line 1522
    :cond_e
    iget-short v1, v10, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v1, v1, 0x500

    if-eqz v1, :cond_f

    .line 1524
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    or-int/lit16 v1, v1, 0x4000

    iput v1, v10, LObjects/CObject;->hoOEFlags:I

    :cond_f
    const/high16 v1, -0x80000000

    move/from16 v2, p3

    if-ne v2, v1, :cond_10

    .line 1533
    iget v2, v6, LFrame/CLO;->loX:I

    .line 1535
    :cond_10
    iput v2, v3, LRunLoop/CCreateObjectInfo;->cobX:I

    .line 1536
    iput v2, v10, LObjects/CObject;->hoX:I

    move/from16 v2, p4

    if-ne v2, v1, :cond_11

    .line 1541
    iget v1, v6, LFrame/CLO;->loY:I

    goto :goto_6

    :cond_11
    move v1, v2

    .line 1543
    :goto_6
    iput v1, v3, LRunLoop/CCreateObjectInfo;->cobY:I

    .line 1544
    iput v1, v10, LObjects/CObject;->hoY:I

    move/from16 v1, p7

    if-eqz v6, :cond_12

    if-ne v1, v4, :cond_12

    .line 1551
    iget-short v1, v6, LFrame/CLO;->loLayer:S

    .line 1558
    :cond_12
    iput v1, v3, LRunLoop/CCreateObjectInfo;->cobLayer:I

    .line 1559
    iput v1, v10, LObjects/CObject;->hoLayer:I

    .line 1562
    iget-object v2, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v2, v1

    .line 1563
    iget v2, v1, LFrame/CLayer;->nZOrderMax:I

    add-int/2addr v2, v13

    iput v2, v1, LFrame/CLayer;->nZOrderMax:I

    .line 1564
    iget v1, v1, LFrame/CLayer;->nZOrderMax:I

    iput v1, v3, LRunLoop/CCreateObjectInfo;->cobZOrder:I

    .line 1566
    iput-short v9, v3, LRunLoop/CCreateObjectInfo;->cobFlags:S

    move/from16 v1, p5

    .line 1567
    iput v1, v3, LRunLoop/CCreateObjectInfo;->cobDir:I

    .line 1568
    iput-object v6, v3, LRunLoop/CCreateObjectInfo;->cobLevObj:LFrame/CLO;

    .line 1575
    iput-object v5, v10, LObjects/CObject;->roc:LObjects/CRCom;

    .line 1576
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x230

    if-eqz v1, :cond_13

    .line 1578
    new-instance v1, LObjects/CRCom;

    invoke-direct {v1}, LObjects/CRCom;-><init>()V

    iput-object v1, v10, LObjects/CObject;->roc:LObjects/CRCom;

    .line 1579
    iget-object v1, v10, LObjects/CObject;->roc:LObjects/CRCom;

    invoke-virtual {v1}, LObjects/CRCom;->init()V

    .line 1584
    :cond_13
    iput-object v5, v10, LObjects/CObject;->rom:LMovements/CRMvt;

    .line 1585
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_14

    .line 1587
    new-instance v1, LMovements/CRMvt;

    invoke-direct {v1}, LMovements/CRMvt;-><init>()V

    iput-object v1, v10, LObjects/CObject;->rom:LMovements/CRMvt;

    .line 1588
    iget-short v1, v3, LRunLoop/CCreateObjectInfo;->cobFlags:S

    and-int/2addr v1, v13

    if-nez v1, :cond_14

    .line 1590
    iget-object v1, v10, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v2, 0x0

    const/4 v4, -0x1

    move-object p1, v1

    move/from16 p2, v2

    move-object/from16 p3, v10

    move-object/from16 p4, v8

    move-object/from16 p5, v3

    move/from16 p6, v4

    invoke-virtual/range {p1 .. p6}, LMovements/CRMvt;->init(ILObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;I)V

    .line 1596
    :cond_14
    iput-object v5, v10, LObjects/CObject;->roa:LAnimations/CRAni;

    .line 1597
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_15

    .line 1599
    new-instance v1, LAnimations/CRAni;

    invoke-direct {v1}, LAnimations/CRAni;-><init>()V

    iput-object v1, v10, LObjects/CObject;->roa:LAnimations/CRAni;

    .line 1600
    iget-object v1, v10, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v1, v10}, LAnimations/CRAni;->init(LObjects/CObject;)V

    .line 1605
    :cond_15
    iput-object v5, v10, LObjects/CObject;->ros:LSprites/CRSpr;

    .line 1606
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_16

    .line 1608
    new-instance v1, LSprites/CRSpr;

    invoke-direct {v1}, LSprites/CRSpr;-><init>()V

    iput-object v1, v10, LObjects/CObject;->ros:LSprites/CRSpr;

    .line 1609
    iget-object v1, v10, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v1, v10, v8, v3}, LSprites/CRSpr;->init1(LObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V

    .line 1614
    :cond_16
    iput-object v5, v10, LObjects/CObject;->rov:LValues/CRVal;

    .line 1615
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_17

    .line 1617
    new-instance v1, LValues/CRVal;

    invoke-direct {v1}, LValues/CRVal;-><init>()V

    iput-object v1, v10, LObjects/CObject;->rov:LValues/CRVal;

    .line 1618
    iget-object v1, v10, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v1, v10, v8, v3}, LValues/CRVal;->init(LObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V

    .line 1624
    :cond_17
    invoke-virtual {v10, v8, v3}, LObjects/CObject;->init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V

    .line 1628
    iget v1, v10, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_18

    .line 1630
    iget-object v1, v10, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v1}, LSprites/CRSpr;->init2()V

    :cond_18
    return v11

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public f_GameLoop()I
    .locals 15

    .line 5225
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5228
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    if-eqz v0, :cond_1

    .line 5229
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->modalSubApp:LObjects/CCCA;

    invoke-virtual {v0}, LObjects/CCCA;->handle()V

    .line 5230
    invoke-virtual {p0}, LRunLoop/CRun;->screen_Update()V

    return v1

    .line 5235
    :cond_1
    iget v0, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_2

    .line 5237
    invoke-virtual {p0}, LRunLoop/CRun;->screen_Update()V

    return v1

    .line 5242
    :cond_2
    iget v0, p0, LRunLoop/CRun;->returnPausedEvent:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    iget v4, p0, LRunLoop/CRun;->rh4EventCount:I

    sub-int/2addr v4, v0

    if-lez v4, :cond_3

    .line 5243
    iput v1, p0, LRunLoop/CRun;->returnPausedEvent:I

    .line 5244
    iput v2, p0, LRunLoop/CRun;->rh4PauseKey:I

    const/4 v0, 0x5

    .line 5245
    iput-short v0, p0, LRunLoop/CRun;->rhQuit:S

    .line 5246
    iput-boolean v3, p0, LRunLoop/CRun;->bPaused:Z

    .line 5251
    :cond_3
    iget-object v0, p0, LRunLoop/CRun;->rh4Box2DObject:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, LRunLoop/CRun;->bodiesCreated:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_4

    .line 5255
    invoke-virtual {p0}, LRunLoop/CRun;->CreateBodies()V

    .line 5256
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, LRunLoop/CRun;->bodiesCreated:Ljava/lang/Boolean;

    .line 5265
    :cond_4
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    const/16 v4, 0x64

    const/4 v5, -0x2

    const v6, -0x10003

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    if-nez v0, :cond_b

    .line 5267
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/2addr v0, v9

    if-eqz v0, :cond_a

    .line 5269
    iget v0, p0, LRunLoop/CRun;->rh4VBLDelta:I

    if-gtz v0, :cond_b

    .line 5271
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v0

    .line 5272
    iget v10, p0, LRunLoop/CRun;->rhVBLOld:I

    sub-int v10, v0, v10

    if-nez v10, :cond_8

    .line 5275
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    if-nez v0, :cond_5

    .line 5277
    iget-short v0, p0, LRunLoop/CRun;->rhQuitBis:S

    return v0

    :cond_5
    if-eq v0, v3, :cond_6

    if-eq v0, v9, :cond_6

    if-eq v0, v5, :cond_6

    if-eq v0, v8, :cond_6

    if-eq v0, v4, :cond_6

    if-ne v0, v7, :cond_7

    .line 5289
    :cond_6
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, v6}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 5291
    :cond_7
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    return v0

    .line 5294
    :cond_8
    iput v0, p0, LRunLoop/CRun;->rhVBLOld:I

    .line 5296
    iget v0, p0, LRunLoop/CRun;->rh4LoopTheoric:I

    add-int/2addr v10, v0

    .line 5298
    iget v0, p0, LRunLoop/CRun;->rhLoopCount:I

    sub-int v11, v10, v0

    if-le v11, v8, :cond_9

    add-int/lit8 v10, v0, 0x3

    const/4 v11, 0x3

    .line 5304
    :cond_9
    iput v10, p0, LRunLoop/CRun;->rh4LoopTheoric:I

    .line 5305
    iput v11, p0, LRunLoop/CRun;->rh4VBLDelta:I

    goto :goto_0

    .line 5312
    :cond_a
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v0

    .line 5336
    iput v0, p0, LRunLoop/CRun;->rhVBLOld:I

    .line 5337
    iput v3, p0, LRunLoop/CRun;->rh4VBLDelta:I

    .line 5343
    :cond_b
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 5344
    iget-wide v12, p0, LRunLoop/CRun;->rhTimerOld:J

    sub-long/2addr v10, v12

    .line 5345
    iget-wide v12, p0, LRunLoop/CRun;->rhTimer:J

    .line 5346
    iput-wide v10, p0, LRunLoop/CRun;->rhTimer:J

    sub-long/2addr v10, v12

    long-to-int v0, v10

    .line 5348
    iput v0, p0, LRunLoop/CRun;->rhTimerDelta:I

    .line 5349
    iget v12, p0, LRunLoop/CRun;->rh4TimeOut:I

    int-to-long v12, v12

    add-long/2addr v12, v10

    long-to-int v10, v12

    iput v10, p0, LRunLoop/CRun;->rh4TimeOut:I

    .line 5350
    iget v10, p0, LRunLoop/CRun;->rhLoopCount:I

    add-int/2addr v10, v3

    iput v10, p0, LRunLoop/CRun;->rhLoopCount:I

    int-to-double v10, v0

    .line 5351
    iget-object v12, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v12, v12, LApplication/CRunFrame;->m_dwMvtTimerBase:I

    int-to-double v12, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v12

    const-wide v12, 0x408f400000000000L    # 1000.0

    div-double/2addr v10, v12

    iput-wide v10, p0, LRunLoop/CRun;->rh4MvtTimerCoef:D

    .line 5354
    iget-object v10, p0, LRunLoop/CRun;->rh4FrameRateArray:[I

    iget v11, p0, LRunLoop/CRun;->rh4FrameRatePos:I

    aput v0, v10, v11

    add-int/2addr v11, v3

    .line 5355
    iput v11, p0, LRunLoop/CRun;->rh4FrameRatePos:I

    const/16 v0, 0xa

    if-lt v11, v0, :cond_c

    .line 5358
    iput v1, p0, LRunLoop/CRun;->rh4FrameRatePos:I

    .line 5363
    :cond_c
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    .line 5364
    :goto_1
    iget-object v10, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v10, :cond_d

    iget v10, v0, LApplication/CRunApp;->parentOptions:I

    const/high16 v11, 0x80000

    and-int/2addr v10, v11

    if-eqz v10, :cond_d

    .line 5366
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_1

    .line 5377
    :cond_d
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    invoke-virtual {v10}, [B->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    iput-object v10, p0, LRunLoop/CRun;->rh2OldPlayer:[B

    .line 5378
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    invoke-static {v10, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 5381
    sget-boolean v10, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v10, :cond_e

    sget-boolean v10, LRuntime/MMFRuntime;->FIRETV:Z

    if-nez v10, :cond_e

    sget-boolean v10, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-nez v10, :cond_e

    sget-boolean v10, LRuntime/MMFRuntime;->joystickEmul:Z

    if-nez v10, :cond_e

    .line 5382
    invoke-virtual {p0, v0}, LRunLoop/CRun;->joyTest(LApplication/CRunApp;)V

    .line 5387
    :cond_e
    iget-byte v10, p0, LRunLoop/CRun;->rhMouseUsed:B

    if-eqz v10, :cond_10

    .line 5390
    iput-byte v1, p0, LRunLoop/CRun;->rh2MouseKeys:B

    .line 5392
    invoke-virtual {v0, v1}, LApplication/CRunApp;->getKeyState(I)Z

    move-result v10

    if-eqz v10, :cond_f

    .line 5394
    iget-byte v10, p0, LRunLoop/CRun;->rh2MouseKeys:B

    or-int/lit8 v10, v10, 0x10

    int-to-byte v10, v10

    iput-byte v10, p0, LRunLoop/CRun;->rh2MouseKeys:B

    .line 5398
    :cond_f
    iget-byte v10, p0, LRunLoop/CRun;->rhMouseUsed:B

    and-int/2addr v10, v3

    if-eqz v10, :cond_10

    .line 5401
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte v11, v10, v1

    and-int/lit16 v11, v11, 0xcf

    int-to-byte v11, v11

    .line 5402
    iget-byte v12, p0, LRunLoop/CRun;->rh2MouseKeys:B

    or-int/2addr v11, v12

    int-to-byte v11, v11

    .line 5403
    aput-byte v11, v10, v1

    .line 5408
    :cond_10
    sget-boolean v10, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v10, :cond_14

    sget-boolean v10, LRuntime/MMFRuntime;->FIRETV:Z

    if-nez v10, :cond_14

    sget-boolean v10, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-nez v10, :cond_14

    sget-boolean v10, LRuntime/MMFRuntime;->joystickEmul:Z

    if-nez v10, :cond_14

    .line 5410
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    aput-byte v1, v10, v1

    .line 5411
    iget-byte v11, p0, LRunLoop/CRun;->rhMouseUsed:B

    if-eqz v11, :cond_11

    .line 5413
    iget-byte v11, p0, LRunLoop/CRun;->rh2MouseKeys:B

    aput-byte v11, v10, v1

    .line 5415
    :cond_11
    iget-object v10, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v10, :cond_12

    .line 5417
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    iget-object v11, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    iget v11, v11, LApplication/CJoystick;->joystick:I

    int-to-byte v11, v11

    aput-byte v11, v10, v1

    .line 5419
    :cond_12
    iget-object v10, v0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    if-eqz v10, :cond_13

    .line 5421
    iget-object v10, p0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte v11, v10, v1

    and-int/lit16 v11, v11, 0xf0

    iget-object v0, v0, LApplication/CRunApp;->joystickAcc:LApplication/CJoystickAcc;

    iget v0, v0, LApplication/CJoystickAcc;->joystick:I

    or-int/2addr v0, v11

    int-to-byte v0, v0

    aput-byte v0, v10, v1

    .line 5424
    :cond_13
    iget-object v0, p0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte v10, v0, v1

    iget v11, p0, LRunLoop/CRun;->rhJoystickMask:I

    and-int/2addr v10, v11

    int-to-byte v10, v10

    aput-byte v10, v0, v1

    .line 5431
    :cond_14
    sget-boolean v0, LRuntime/MMFRuntime;->joystickEmul:Z

    if-eqz v0, :cond_15

    .line 5432
    sget-object v0, LApplication/CJoystickEmulated;->rhPlayer:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, LRunLoop/CRun;->rhPlayer:[B

    .line 5435
    :cond_15
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_16

    .line 5436
    sget-object v0, LApplication/CJoystickOUYA;->rhPlayer:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, LRunLoop/CRun;->rhPlayer:[B

    .line 5439
    :cond_16
    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_17

    .line 5440
    sget-object v0, LApplication/CJoystickFIRETV;->rhPlayer:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, LRunLoop/CRun;->rhPlayer:[B

    .line 5443
    :cond_17
    sget-boolean v0, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-eqz v0, :cond_18

    .line 5444
    sget-object v0, LApplication/CJoystickNEXUSTV;->rhPlayer:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, LRunLoop/CRun;->rhPlayer:[B

    :cond_18
    const/4 v0, 0x0

    :goto_2
    const/4 v10, 0x0

    if-ge v0, v7, :cond_1c

    .line 5452
    iget-object v11, p0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte v12, v11, v0

    sget-object v13, LRunLoop/CRun;->plMasks:[[B

    iget v14, p0, LRunLoop/CRun;->rhNPlayers:I

    aget-object v13, v13, v14

    aget-byte v13, v13, v0

    and-int/2addr v12, v13

    int-to-byte v12, v12

    aput-byte v12, v11, v0

    .line 5453
    aget-byte v12, v11, v0

    iget-object v13, p0, LRunLoop/CRun;->rh2InputMask:[B

    aget-byte v14, v13, v0

    and-int/2addr v12, v14

    int-to-byte v12, v12

    aput-byte v12, v11, v0

    .line 5459
    aget-byte v12, v11, v0

    .line 5460
    aget-byte v13, v13, v0

    and-int/2addr v12, v13

    int-to-byte v12, v12

    .line 5461
    iget-object v13, p0, LRunLoop/CRun;->rh2OldPlayer:[B

    aget-byte v13, v13, v0

    xor-int/2addr v12, v13

    int-to-byte v12, v12

    .line 5463
    iget-object v13, p0, LRunLoop/CRun;->rh2NewPlayer:[B

    aput-byte v12, v13, v0

    if-eqz v12, :cond_1b

    .line 5467
    aget-byte v11, v11, v0

    and-int/2addr v11, v12

    int-to-byte v11, v11

    and-int/lit16 v12, v11, 0xf0

    if-eqz v12, :cond_1a

    .line 5472
    iget-object v10, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    int-to-short v11, v0

    iput-short v11, v10, LEvents/CEventProgram;->rhCurOi:S

    .line 5473
    iget-object v10, p0, LRunLoop/CRun;->rh2NewPlayer:[B

    aget-byte v10, v10, v0

    and-int/lit16 v11, v10, 0xf0

    const v12, -0x30007

    if-eqz v11, :cond_19

    .line 5476
    iget-object v11, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v10, v11, LEvents/CEventProgram;->rhCurParam0:I

    .line 5477
    iget-object v11, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v11, v12}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    :cond_19
    and-int/lit8 v11, v10, 0xf

    if-eqz v11, :cond_1b

    .line 5482
    iget-object v11, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v10, v11, LEvents/CEventProgram;->rhCurParam0:I

    .line 5483
    iget-object v10, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v10, v12}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    goto :goto_3

    .line 5489
    :cond_1a
    iget-object v12, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v12, v12, LEvents/CEventProgram;->listPointers:[I

    iget-object v13, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v13, v13, LEvents/CEventProgram;->rhEvents:[I

    const/4 v14, 0x7

    aget v13, v13, v14

    add-int/2addr v13, v7

    aget v12, v12, v13

    if-eqz v12, :cond_1b

    .line 5492
    iget-object v13, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v11, v13, LEvents/CEventProgram;->rhCurParam0:I

    .line 5493
    iget-object v11, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v11, v12, v10}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    :cond_1b
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 5502
    :cond_1c
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v0, :cond_20

    const/4 v7, 0x0

    .line 5508
    :cond_1d
    iput v1, p0, LRunLoop/CRun;->rh4ObjectAddCreate:I

    .line 5509
    :goto_4
    iget-object v11, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v12, v11, v7

    if-nez v12, :cond_1e

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 5513
    :cond_1e
    aget-object v11, v11, v7

    .line 5515
    iget-object v12, v11, LObjects/CObject;->hoBaseNoRepeat:Ljava/util/ArrayList;

    iput-object v12, v11, LObjects/CObject;->hoPrevNoRepeat:Ljava/util/ArrayList;

    .line 5516
    iput-object v10, v11, LObjects/CObject;->hoBaseNoRepeat:Ljava/util/ArrayList;

    .line 5517
    iget-boolean v12, v11, LObjects/CObject;->hoCallRoutine:Z

    if-eqz v12, :cond_1f

    .line 5519
    iput v7, p0, LRunLoop/CRun;->rh4ObjectCurCreate:I

    .line 5520
    invoke-virtual {v11}, LObjects/CObject;->handle()V

    .line 5523
    :cond_1f
    iget v11, p0, LRunLoop/CRun;->rh4ObjectAddCreate:I

    add-int/2addr v0, v11

    add-int/lit8 v7, v7, 0x1

    add-int/2addr v0, v2

    if-nez v0, :cond_1d

    .line 5528
    :cond_20
    iget-short v0, p0, LRunLoop/CRun;->rh3CollisionCount:S

    add-int/2addr v0, v3

    int-to-short v0, v0

    iput-short v0, p0, LRunLoop/CRun;->rh3CollisionCount:S

    .line 5535
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->compute_TimerEvents()V

    .line 5536
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->handle_TimerEvents()V

    .line 5538
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-boolean v0, v0, LEvents/CEventProgram;->rhEventAlways:Z

    if-eqz v0, :cond_21

    .line 5540
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_21

    .line 5542
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, v1, v10}, LEvents/CEventProgram;->computeEventList(ILObjects/CObject;)V

    .line 5548
    :cond_21
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->handle_PushedEvents()V

    .line 5555
    invoke-virtual {p0}, LRunLoop/CRun;->modif_ChangedObjects()V

    .line 5561
    invoke-virtual {p0}, LRunLoop/CRun;->eoglList_call()V

    .line 5565
    invoke-virtual {p0}, LRunLoop/CRun;->destroy_List()V

    .line 5571
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-short v2, v0, LEvents/CEventProgram;->rh2CurrentClick:S

    .line 5572
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v1, v0, LEvents/CEventProgram;->rh3CurrentMenu:I

    .line 5573
    iget v0, p0, LRunLoop/CRun;->rh4EventCount:I

    add-int/2addr v0, v3

    iput v0, p0, LRunLoop/CRun;->rh4EventCount:I

    .line 5574
    iput-short v1, p0, LRunLoop/CRun;->rh4FakeKey:S

    .line 5581
    iget v0, p0, LRunLoop/CRun;->rh4VBLDelta:I

    sub-int/2addr v0, v3

    iput v0, p0, LRunLoop/CRun;->rh4VBLDelta:I

    .line 5583
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_22

    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    if-eqz v0, :cond_22

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_22

    .line 5586
    invoke-virtual {p0}, LRunLoop/CRun;->screen_Update()V

    .line 5597
    :cond_22
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    if-nez v0, :cond_23

    .line 5599
    iget-short v0, p0, LRunLoop/CRun;->rhQuitBis:S

    return v0

    :cond_23
    if-eq v0, v3, :cond_24

    if-eq v0, v9, :cond_24

    if-eq v0, v5, :cond_24

    if-eq v0, v8, :cond_24

    if-ne v0, v4, :cond_25

    .line 5610
    :cond_24
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, v6}, LEvents/CEventProgram;->handle_GlobalEvents(I)V

    .line 5613
    :cond_25
    iget v0, p0, LRunLoop/CRun;->pauseEOLCount:I

    if-eq v0, v2, :cond_26

    iget v1, p0, LRunLoop/CRun;->rh4EventCount:I

    sub-int/2addr v1, v0

    if-ge v1, v9, :cond_26

    .line 5615
    iput v2, p0, LRunLoop/CRun;->pauseEOLCount:I

    .line 5616
    invoke-virtual {p0}, LRunLoop/CRun;->pause()V

    .line 5619
    :cond_26
    iget-short v0, p0, LRunLoop/CRun;->rhQuit:S

    return v0
.end method

.method public f_InitLoop()V
    .locals 13

    .line 5045
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 5046
    iput-wide v0, p0, LRunLoop/CRun;->rhTimerOld:J

    const-wide/16 v0, 0x0

    .line 5047
    iput-wide v0, p0, LRunLoop/CRun;->rhTimer:J

    const/4 v0, -0x1

    .line 5049
    iput v0, p0, LRunLoop/CRun;->pauseEOLCount:I

    const/4 v1, 0x0

    .line 5143
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 5050
    iput v1, p0, LRunLoop/CRun;->rhLoopCount:I

    .line 5051
    iput v1, p0, LRunLoop/CRun;->rh4LoopTheoric:I

    .line 5054
    iget-object v3, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v3}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iput v3, p0, LRunLoop/CRun;->rhVBLOld:I

    .line 5055
    iput v1, p0, LRunLoop/CRun;->rh4VBLDelta:I

    .line 5057
    iput-short v1, p0, LRunLoop/CRun;->rhQuit:S

    .line 5058
    iput-short v1, p0, LRunLoop/CRun;->rhQuitBis:S

    .line 5059
    iput-short v1, p0, LRunLoop/CRun;->rhDestroyPos:S

    const/4 v3, 0x0

    .line 5061
    :goto_0
    iget v5, p0, LRunLoop/CRun;->rhMaxObjects:I

    add-int/lit8 v5, v5, 0x1f

    div-int/lit8 v5, v5, 0x20

    if-ge v3, v5, :cond_0

    .line 5063
    iget-object v5, p0, LRunLoop/CRun;->rhDestroyList:[I

    aput v1, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5067
    :cond_0
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v3, v3, LApplication/CRunFrame;->leEditWinWidth:I

    iput v3, p0, LRunLoop/CRun;->rh3WindowSx:I

    .line 5068
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v3, v3, LApplication/CRunFrame;->leEditWinHeight:I

    iput v3, p0, LRunLoop/CRun;->rh3WindowSy:I

    const/16 v5, -0x1e0

    .line 5071
    iput v5, p0, LRunLoop/CRun;->rh3XMinimumKill:I

    const/16 v6, -0x12c

    .line 5072
    iput v6, p0, LRunLoop/CRun;->rh3YMinimumKill:I

    .line 5073
    iget v7, p0, LRunLoop/CRun;->rhLevelSx:I

    add-int/lit16 v8, v7, 0x1e0

    iput v8, p0, LRunLoop/CRun;->rh3XMaximumKill:I

    .line 5074
    iget v9, p0, LRunLoop/CRun;->rhLevelSy:I

    add-int/lit16 v10, v9, 0x12c

    iput v10, p0, LRunLoop/CRun;->rh3YMaximumKill:I

    .line 5077
    iget v11, p0, LRunLoop/CRun;->rhWindowX:I

    .line 5078
    iput v11, p0, LRunLoop/CRun;->rh3DisplayX:I

    add-int/lit8 v12, v11, -0x40

    if-gez v12, :cond_1

    goto :goto_1

    :cond_1
    move v5, v12

    .line 5084
    :goto_1
    iput v5, p0, LRunLoop/CRun;->rh3XMinimum:I

    .line 5086
    iget v5, p0, LRunLoop/CRun;->rhWindowY:I

    .line 5087
    iput v5, p0, LRunLoop/CRun;->rh3DisplayY:I

    add-int/lit8 v12, v5, -0x10

    if-gez v12, :cond_2

    goto :goto_2

    :cond_2
    move v6, v12

    .line 5093
    :goto_2
    iput v6, p0, LRunLoop/CRun;->rh3YMinimum:I

    .line 5096
    iget v6, p0, LRunLoop/CRun;->rh3WindowSx:I

    add-int/lit8 v6, v6, 0x40

    add-int/2addr v11, v6

    if-le v11, v7, :cond_3

    goto :goto_3

    :cond_3
    move v8, v11

    .line 5101
    :goto_3
    iput v8, p0, LRunLoop/CRun;->rh3XMaximum:I

    add-int/lit8 v3, v3, 0x10

    add-int/2addr v5, v3

    if-le v5, v9, :cond_4

    goto :goto_4

    :cond_4
    move v10, v5

    .line 5109
    :goto_4
    iput v10, p0, LRunLoop/CRun;->rh3YMaximum:I

    .line 5112
    iput-char v1, p0, LRunLoop/CRun;->rh3Scrolling:C

    .line 5113
    iput-char v1, p0, LRunLoop/CRun;->rh4DoUpdate:C

    .line 5114
    iput v1, p0, LRunLoop/CRun;->rh4EventCount:I

    .line 5115
    iput v1, p0, LRunLoop/CRun;->rh4TimeOut:I

    .line 5118
    iput v1, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    .line 5121
    iput-short v1, p0, LRunLoop/CRun;->rh4FakeKey:S

    .line 5129
    iget-object v3, p0, LRunLoop/CRun;->rhPlayer:[B

    invoke-static {v3, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 5130
    iget-object v3, p0, LRunLoop/CRun;->rh2OldPlayer:[B

    invoke-static {v3, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 5131
    iget-object v3, p0, LRunLoop/CRun;->rh2InputMask:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 5133
    iput-byte v1, p0, LRunLoop/CRun;->rh2MouseKeys:B

    .line 5137
    iget-object v3, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v1, v3, LEvents/CEventProgram;->rh2ActionEndRoutine:Z

    .line 5138
    iput v0, p0, LRunLoop/CRun;->rh4OnCloseCount:I

    .line 5139
    iput v0, p0, LRunLoop/CRun;->rh4EndOfPause:I

    .line 5140
    iput v0, p0, LRunLoop/CRun;->rh4LoadCount:I

    .line 5141
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput-boolean v1, v0, LEvents/CEventProgram;->rh4CheckDoneInstart:Z

    .line 5142
    iput v1, p0, LRunLoop/CRun;->rh4PauseKey:I

    .line 5143
    iput-object v2, p0, LRunLoop/CRun;->bodiesCreated:Ljava/lang/Boolean;

    .line 5144
    iput-object v2, p0, LRunLoop/CRun;->rh4Box2DSearched:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 5145
    iput-object v0, p0, LRunLoop/CRun;->rh4Box2DBase:LRunLoop/CRunBaseParent;

    .line 5146
    iput-object v0, p0, LRunLoop/CRun;->rh4TimerEvents:LRunLoop/TimerEvents;

    .line 5148
    iput-object v0, p0, LRunLoop/CRun;->rh4ForEachs:LEvents/CForEach;

    .line 5149
    iput-object v0, p0, LRunLoop/CRun;->rh4CurrentForEach:LEvents/CForEach;

    .line 5150
    iput-object v0, p0, LRunLoop/CRun;->rh4CurrentForEach2:LEvents/CForEach;

    .line 5152
    iput-object v0, p0, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    const/4 v0, 0x0

    :goto_5
    const/16 v2, 0xa

    if-ge v0, v2, :cond_5

    .line 5157
    iget-object v2, p0, LRunLoop/CRun;->rh4FrameRateArray:[I

    const/16 v3, 0x14

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 5159
    :cond_5
    iput v1, p0, LRunLoop/CRun;->rh4FrameRatePos:I

    .line 5162
    invoke-virtual {p0}, LRunLoop/CRun;->razBackDrawRoutines()V

    .line 5165
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_e

    .line 5167
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v0, v0, LApplication/CRunFrame;->joystick:S

    const/4 v2, 0x3

    if-ne v0, v2, :cond_6

    .line 5169
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, v1, v1}, LApplication/CRunApp;->createJoystick(ZI)V

    .line 5170
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, v1}, LApplication/CRunApp;->createJoystickAcc(Z)V

    goto :goto_8

    .line 5174
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "iPhoneOptions are "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v2, v2, LApplication/CRunFrame;->iPhoneOptions:S

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 5177
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v0, v0, LApplication/CRunFrame;->iPhoneOptions:S

    and-int/2addr v0, v4

    const/4 v2, 0x2

    if-eqz v0, :cond_7

    const-string v0, "Setting JFLAG_FIRE1"

    .line 5179
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v0, 0x2

    goto :goto_6

    :cond_7
    const/4 v0, 0x0

    .line 5182
    :goto_6
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v3, v3, LApplication/CRunFrame;->iPhoneOptions:S

    and-int/2addr v3, v2

    if-eqz v3, :cond_8

    or-int/lit8 v0, v0, 0x4

    .line 5186
    :cond_8
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v3, v3, LApplication/CRunFrame;->iPhoneOptions:S

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_9

    or-int/lit8 v0, v0, 0x8

    .line 5190
    :cond_9
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v3, v3, LApplication/CRunFrame;->iPhoneOptions:S

    and-int/lit16 v3, v3, 0x200

    if-eqz v3, :cond_a

    or-int/lit8 v0, v0, 0x10

    .line 5194
    :cond_a
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v3, v3, LApplication/CRunFrame;->joystick:S

    if-ne v3, v4, :cond_b

    or-int/lit8 v0, v0, 0x1

    :cond_b
    and-int/lit8 v3, v0, 0x7

    if-eqz v3, :cond_c

    .line 5200
    iget-object v3, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v3, v4, v0}, LApplication/CRunApp;->createJoystick(ZI)V

    goto :goto_7

    .line 5204
    :cond_c
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, v1, v1}, LApplication/CRunApp;->createJoystick(ZI)V

    .line 5208
    :goto_7
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-short v0, v0, LApplication/CRunFrame;->joystick:S

    if-ne v0, v2, :cond_d

    .line 5210
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, v4}, LApplication/CRunApp;->createJoystickAcc(Z)V

    goto :goto_8

    .line 5214
    :cond_d
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0, v1}, LApplication/CRunApp;->createJoystickAcc(Z)V

    :cond_e
    :goto_8
    return-void
.end method

.method public f_KillObject(IZ)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nObject",
            "bFast"
        }
    .end annotation

    .line 1649
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v2, :cond_1

    .line 1657
    iget-short v3, v0, LObjects/CObject;->hoCreationId:S

    if-nez v3, :cond_1

    .line 1659
    iget-object p2, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aput-object v1, p2, p1

    .line 1660
    iget p1, p0, LRunLoop/CRun;->rhNObjects:I

    sub-int/2addr p1, v2

    iput p1, p0, LRunLoop/CRun;->rhNObjects:I

    return-void

    .line 1666
    :cond_1
    invoke-virtual {p0, v0}, LRunLoop/CRun;->killShootPtr(LObjects/CObject;)V

    .line 1670
    iget-object v3, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v3, :cond_2

    .line 1672
    iget-object v3, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    invoke-virtual {v3, p2}, LMovements/CRMvt;->kill(Z)V

    .line 1674
    :cond_2
    iget-object v3, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v3, :cond_3

    .line 1676
    iget-object v3, v0, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v3, p2}, LValues/CRVal;->kill(Z)V

    .line 1678
    :cond_3
    iget-object v3, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v3, :cond_4

    .line 1680
    iget-object v3, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v3, p2}, LSprites/CRSpr;->kill(Z)V

    .line 1682
    :cond_4
    iget-object v3, v0, LObjects/CObject;->roc:LObjects/CRCom;

    if-eqz v3, :cond_5

    .line 1684
    iget-object v3, v0, LObjects/CObject;->roc:LObjects/CRCom;

    invoke-virtual {v3, p2}, LObjects/CRCom;->kill(Z)V

    .line 1696
    :cond_5
    invoke-virtual {v0, p2}, LObjects/CObject;->kill(Z)V

    .line 1700
    invoke-virtual {p0, v0}, LRunLoop/CRun;->oi_Delete(LObjects/CObject;)V

    .line 1703
    iget-object p2, v0, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-eqz p2, :cond_6

    .line 1704
    iget-short v3, p2, LRunLoop/CObjInfo;->oilObject:S

    const/16 v4, -0x8000

    if-ne v3, v4, :cond_6

    .line 1709
    iget-object v3, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short p2, p2, LRunLoop/CObjInfo;->oilOi:S

    invoke-virtual {v3, p2}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 1710
    iget-short v3, p2, LOI/COI;->oiFlags:S

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_6

    .line 1715
    iget-object v3, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {p2, v3}, LOI/COI;->discard(LApplication/CRunApp;)V

    :cond_6
    const/4 p2, 0x0

    .line 1719
    iput-short p2, v0, LObjects/CObject;->hoCreationId:S

    .line 1720
    iget-object v3, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aput-object v1, v3, p1

    .line 1722
    iget p1, p0, LRunLoop/CRun;->rhNObjects:I

    sub-int/2addr p1, v2

    iput p1, p0, LRunLoop/CRun;->rhNObjects:I

    .line 1726
    iput-boolean p2, v0, LObjects/CObject;->hoCallRoutine:Z

    return-void
.end method

.method public f_ObjMem_Init()V
    .locals 2

    .line 728
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method f_RemoveObjects()V
    .locals 7

    .line 1081
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 1082
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1083
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    if-eqz v4, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 1088
    iget-object v5, v4, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v5, :cond_0

    .line 1090
    iget-object v5, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v5, v5, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v5, :cond_0

    .line 1093
    iget-object v5, v4, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-object v6, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v6, v6, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget v6, v6, LSprites/CSprite;->sprZOrder:I

    iput v6, v5, LSprites/CRSpr;->rsZOrder:I

    .line 1096
    iget-object v5, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v4, v4, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {v5, v4}, LSprites/CSpriteGen;->delSpriteFast(LSprites/CSprite;)V

    :cond_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public f_ShowAllObjects(IZ)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "bShow"
        }
    .end annotation

    .line 3375
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 3376
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 3377
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_6

    aget-object v5, v1, v4

    if-eqz v5, :cond_5

    add-int/lit8 v0, v0, -0x1

    .line 3380
    iget v6, v5, LObjects/CObject;->hoLayer:I

    if-eq p1, v6, :cond_0

    const/4 v6, -0x1

    if-ne p1, v6, :cond_4

    .line 3382
    :cond_0
    iget-object v6, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    if-eqz v6, :cond_4

    .line 3384
    iget-object v6, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v6, v6, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v6, :cond_1

    .line 3386
    iget-object v6, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v7, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v7, v7, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v8, v9}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 3391
    iget-object v6, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v6, v6, LSprites/CRSpr;->rsFlags:S

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_3

    .line 3393
    iget-object v6, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v6, v6, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    iget v7, v5, LObjects/CObject;->hoLayer:I

    aget-object v6, v6, v7

    .line 3394
    iget v7, v6, LFrame/CLayer;->dwOptions:I

    .line 3395
    iget v8, v6, LFrame/CLayer;->dwOptions:I

    const v9, -0x60001

    and-int/2addr v8, v9

    or-int/lit8 v8, v8, 0x10

    iput v8, v6, LFrame/CLayer;->dwOptions:I

    .line 3397
    iget-object v8, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v8}, LSprites/CRSpr;->obShow()V

    .line 3399
    iput v7, v6, LFrame/CLayer;->dwOptions:I

    goto :goto_1

    .line 3404
    :cond_2
    iget-object v6, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v6}, LSprites/CRSpr;->obHide()V

    .line 3406
    :cond_3
    :goto_1
    iget-object v5, v5, LObjects/CObject;->ros:LSprites/CRSpr;

    iput v3, v5, LSprites/CRSpr;->rsFlash:I

    :cond_4
    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    :goto_2
    return-void
.end method

.method public f_UpdateWindowPos(II)V
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "newX",
            "newY"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 3207
    iget v3, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int v3, v1, v3

    iput v3, v0, LRunLoop/CRun;->rh4WindowDeltaX:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    int-to-short v3, v5

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 3212
    :goto_0
    iget v6, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int v6, v2, v6

    iput v6, v0, LRunLoop/CRun;->rh4WindowDeltaY:I

    if-eqz v6, :cond_1

    add-int/lit8 v3, v3, 0x1

    int-to-short v3, v3

    :cond_1
    if-nez v3, :cond_4

    const/4 v6, 0x0

    .line 3221
    :goto_1
    iget-object v7, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v7, v7, LApplication/CRunFrame;->nLayers:I

    if-ge v6, v7, :cond_4

    .line 3223
    iget-object v7, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v7, v7, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v7, v7, v6

    .line 3224
    iget v8, v7, LFrame/CLayer;->dx:I

    if-nez v8, :cond_3

    iget v7, v7, LFrame/CLayer;->dy:I

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    int-to-short v3, v3

    .line 3233
    :cond_4
    iget v6, v0, LRunLoop/CRun;->rhWindowX:I

    .line 3234
    iget v7, v0, LRunLoop/CRun;->rhWindowY:I

    .line 3237
    iget v8, v0, LRunLoop/CRun;->rh4WindowDeltaX:I

    .line 3238
    iget v9, v0, LRunLoop/CRun;->rh4WindowDeltaY:I

    .line 3241
    iput v1, v0, LRunLoop/CRun;->rhWindowX:I

    add-int/lit8 v10, v1, -0x40

    .line 3242
    iput v10, v0, LRunLoop/CRun;->rh3XMinimum:I

    if-gez v10, :cond_5

    .line 3245
    iget v10, v0, LRunLoop/CRun;->rh3XMinimumKill:I

    iput v10, v0, LRunLoop/CRun;->rh3XMinimum:I

    .line 3248
    :cond_5
    iput v2, v0, LRunLoop/CRun;->rhWindowY:I

    add-int/lit8 v10, v2, -0x10

    .line 3249
    iput v10, v0, LRunLoop/CRun;->rh3YMinimum:I

    if-gez v10, :cond_6

    .line 3252
    iget v10, v0, LRunLoop/CRun;->rh3YMinimumKill:I

    iput v10, v0, LRunLoop/CRun;->rh3YMinimum:I

    .line 3255
    :cond_6
    iget v10, v0, LRunLoop/CRun;->rh3WindowSx:I

    add-int/2addr v10, v1

    add-int/lit8 v10, v10, 0x40

    iput v10, v0, LRunLoop/CRun;->rh3XMaximum:I

    .line 3256
    iget v11, v0, LRunLoop/CRun;->rhLevelSx:I

    if-le v10, v11, :cond_7

    .line 3258
    iget v10, v0, LRunLoop/CRun;->rh3XMaximumKill:I

    iput v10, v0, LRunLoop/CRun;->rh3XMaximum:I

    .line 3261
    :cond_7
    iget v10, v0, LRunLoop/CRun;->rh3WindowSy:I

    add-int/2addr v10, v2

    add-int/lit8 v10, v10, 0x10

    iput v10, v0, LRunLoop/CRun;->rh3YMaximum:I

    .line 3262
    iget v11, v0, LRunLoop/CRun;->rhLevelSy:I

    if-le v10, v11, :cond_8

    .line 3264
    iget v10, v0, LRunLoop/CRun;->rh3YMaximumKill:I

    iput v10, v0, LRunLoop/CRun;->rh3YMaximum:I

    .line 3272
    :cond_8
    iget v10, v0, LRunLoop/CRun;->rhNObjects:I

    .line 3273
    iget-object v11, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 3274
    array-length v12, v11

    :goto_3
    if-ge v4, v12, :cond_13

    aget-object v13, v11, v4

    if-eqz v13, :cond_11

    add-int/lit8 v10, v10, -0x1

    if-eqz v3, :cond_f

    .line 3283
    iget v14, v13, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v14, v14, 0x800

    if-eqz v14, :cond_a

    .line 3289
    iget-object v14, v13, LObjects/CObject;->rom:LMovements/CRMvt;

    if-nez v14, :cond_9

    .line 3291
    iget v14, v13, LObjects/CObject;->hoX:I

    add-int/2addr v14, v8

    iput v14, v13, LObjects/CObject;->hoX:I

    .line 3292
    iget v14, v13, LObjects/CObject;->hoY:I

    add-int/2addr v14, v9

    iput v14, v13, LObjects/CObject;->hoY:I

    goto/16 :goto_6

    .line 3296
    :cond_9
    iget v14, v13, LObjects/CObject;->hoX:I

    add-int/2addr v14, v8

    .line 3297
    iget v15, v13, LObjects/CObject;->hoY:I

    add-int/2addr v15, v9

    .line 3298
    iget-object v5, v13, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v5, v5, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v5, v14}, LMovements/CMove;->setXPosition(I)V

    .line 3299
    iget-object v5, v13, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v5, v5, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v5, v15}, LMovements/CMove;->setYPosition(I)V

    goto/16 :goto_6

    .line 3305
    :cond_a
    iget v5, v13, LObjects/CObject;->hoLayer:I

    .line 3306
    iget-object v14, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v14, v14, LApplication/CRunFrame;->nLayers:I

    if-ge v5, v14, :cond_e

    .line 3313
    iget-object v14, v0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v14, v14, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v5, v14, v5

    .line 3314
    iget v14, v5, LFrame/CLayer;->dwOptions:I

    const/4 v15, 0x1

    and-int/2addr v14, v15

    if-eqz v14, :cond_b

    .line 3316
    iget v14, v5, LFrame/CLayer;->xCoef:F

    int-to-float v15, v6

    mul-float v14, v14, v15

    float-to-int v14, v14

    .line 3317
    iget v15, v5, LFrame/CLayer;->xCoef:F

    move/from16 v16, v3

    int-to-float v3, v1

    mul-float v15, v15, v3

    float-to-int v3, v15

    goto :goto_4

    :cond_b
    move/from16 v16, v3

    move v3, v1

    move v14, v6

    .line 3319
    :goto_4
    iget v15, v5, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v15, v15, 0x2

    if-eqz v15, :cond_c

    .line 3321
    iget v15, v5, LFrame/CLayer;->yCoef:F

    int-to-float v1, v7

    mul-float v15, v15, v1

    float-to-int v1, v15

    .line 3322
    iget v15, v5, LFrame/CLayer;->yCoef:F

    move/from16 v17, v1

    int-to-float v1, v2

    mul-float v15, v15, v1

    float-to-int v1, v15

    move v15, v1

    move/from16 v1, v17

    goto :goto_5

    :cond_c
    move v15, v2

    move v1, v7

    .line 3326
    :goto_5
    iget v2, v13, LObjects/CObject;->hoX:I

    add-int/2addr v2, v14

    sub-int/2addr v2, v3

    add-int/2addr v2, v8

    iget v3, v5, LFrame/CLayer;->dx:I

    sub-int/2addr v2, v3

    .line 3327
    iget v3, v13, LObjects/CObject;->hoY:I

    add-int/2addr v3, v1

    sub-int/2addr v3, v15

    add-int/2addr v3, v9

    iget v1, v5, LFrame/CLayer;->dy:I

    sub-int/2addr v3, v1

    .line 3329
    iget v1, v13, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_d

    .line 3331
    iput v2, v13, LObjects/CObject;->hoX:I

    .line 3332
    iput v3, v13, LObjects/CObject;->hoY:I

    goto :goto_7

    .line 3336
    :cond_d
    iget-object v1, v13, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v1, v1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v1, v2}, LMovements/CMove;->setXPosition(I)V

    .line 3337
    iget-object v1, v13, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v1, v1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v1, v3}, LMovements/CMove;->setYPosition(I)V

    goto :goto_7

    :cond_e
    :goto_6
    move/from16 v16, v3

    .line 3341
    :goto_7
    iget v1, v13, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_10

    .line 3343
    invoke-virtual {v13}, LObjects/CObject;->modif()V

    goto :goto_8

    :cond_f
    move/from16 v16, v3

    .line 3346
    iget v1, v13, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_10

    .line 3349
    invoke-virtual {v13}, LObjects/CObject;->display()V

    :cond_10
    :goto_8
    if-nez v10, :cond_12

    goto :goto_9

    :cond_11
    move/from16 v16, v3

    :cond_12
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v16

    const/4 v5, 0x1

    goto/16 :goto_3

    .line 3358
    :cond_13
    :goto_9
    iget-object v1, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    if-eqz v1, :cond_14

    .line 3359
    invoke-virtual {v1}, LSprites/CSpriteGen;->spriteClear()V

    :cond_14
    return-void
.end method

.method public f_UpdateWindowPosEnd()V
    .locals 1

    .line 3367
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0}, LSprites/CSpriteGen;->spriteUpdate()V

    .line 3368
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0}, LSprites/CSpriteGen;->spriteDraw()V

    return-void
.end method

.method public findFastLoop(Ljava/lang/String;)LActions/CLoop;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 375
    iget-object v0, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LActions/CLoop;

    return-object p1
.end method

.method public find_HeaderObject(S)LObjects/CObject;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hlo"
        }
    .end annotation

    .line 3182
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 3183
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 3184
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 3188
    iget-short v5, v4, LObjects/CObject;->hoHFII:S

    if-ne p1, v5, :cond_1

    return-object v4

    :cond_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public freeRunHeader()V
    .locals 2

    .line 515
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    const/4 v1, 0x0

    iput-boolean v1, v0, LApplication/CRunFrame;->rhOK:Z

    const/4 v0, 0x0

    .line 518
    iput-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 519
    iput-object v0, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 520
    iput-object v0, p0, LRunLoop/CRun;->rhDestroyList:[I

    .line 521
    iput-object v0, p0, LRunLoop/CRun;->rh4PSaveFilename:Ljava/lang/String;

    .line 522
    iput-object v0, p0, LRunLoop/CRun;->rh4CurrentFastLoop:Ljava/lang/String;

    .line 524
    iget-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 525
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 526
    iget-object v1, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 527
    iput-object v0, p0, LRunLoop/CRun;->rh4FastLoops:Ljava/util/Map;

    .line 529
    :cond_0
    iput-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    .line 530
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 531
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 534
    :cond_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    return-void
.end method

.method public getDir(LObjects/CObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 7222
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 7223
    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p1}, LMovements/CMove;->getDir()I

    move-result p1

    return p1

    .line 7224
    :cond_0
    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcDir:I

    return p1
.end method

.method public getExpression()LExpressions/CValue;
    .locals 7

    .line 6351
    iget v0, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6352
    iget-object v1, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget-object v2, p0, LRunLoop/CRun;->rh4OpeNull:LExpressions/CExp;

    aput-object v2, v1, v0

    .line 6355
    :cond_0
    iget v1, p0, LRunLoop/CRun;->rh4PosPile:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6356
    iput-boolean v2, p0, LRunLoop/CRun;->bOperande:Z

    .line 6357
    iget-object v1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    aget-object v1, v1, v3

    invoke-virtual {v1, p0}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    const/4 v1, 0x0

    .line 6358
    iput-boolean v1, p0, LRunLoop/CRun;->bOperande:Z

    .line 6359
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6364
    :goto_0
    iget-object v3, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    iget v4, p0, LRunLoop/CRun;->rh4CurToken:I

    aget-object v3, v3, v4

    .line 6365
    iget v4, v3, LExpressions/CExp;->code:I

    if-lez v4, :cond_2

    iget v4, v3, LExpressions/CExp;->code:I

    const/high16 v5, 0x140000

    if-ge v4, v5, :cond_2

    .line 6367
    iget v4, v3, LExpressions/CExp;->code:I

    iget-object v5, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget v6, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v6, v2

    aget-object v5, v5, v6

    iget v5, v5, LExpressions/CExp;->code:I

    if-le v4, v5, :cond_1

    .line 6369
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget v5, p0, LRunLoop/CRun;->rh4PosPile:I

    aput-object v3, v4, v5

    .line 6370
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v5, v2

    .line 6372
    iput v5, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6373
    iput-boolean v2, p0, LRunLoop/CRun;->bOperande:Z

    .line 6374
    iget-object v4, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {v3, p0}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    .line 6375
    iput-boolean v1, p0, LRunLoop/CRun;->bOperande:Z

    .line 6376
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    goto :goto_0

    .line 6380
    :cond_1
    iget v3, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6381
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {v3, p0}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    goto :goto_0

    .line 6386
    :cond_2
    iget v3, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4PosPile:I

    if-ne v3, v0, :cond_3

    add-int/lit8 v1, v0, 0x1

    if-gt v3, v1, :cond_0

    .line 6396
    iget-object v0, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    aget-object v0, v0, v1

    return-object v0

    .line 6391
    :cond_3
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {v3, p0}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    goto :goto_0
.end method

.method public getLayerZones(I)LServices/CArrayList;
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nLayer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "LServices/CArrayList<",
            "LServices/CArrayList<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 3641
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, v0, p1

    .line 3642
    iget-object v0, p1, LFrame/CLayer;->m_loZones:LServices/CArrayList;

    if-nez v0, :cond_e

    .line 3644
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leWidth:I

    const/16 v2, 0x400

    if-ge v1, v2, :cond_0

    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leHeight:I

    if-lt v1, v2, :cond_e

    .line 3646
    :cond_0
    iget v0, p1, LFrame/CLayer;->nBkdLOs:I

    .line 3647
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v2, p1, LFrame/CLayer;->nFirstLOIndex:I

    int-to-short v2, v2

    invoke-virtual {v1, v2}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v1

    .line 3650
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leWidth:I

    add-int/lit16 v2, v2, 0x200

    add-int/lit8 v2, v2, -0x1

    div-int/lit16 v2, v2, 0x200

    const/4 v3, 0x2

    add-int/2addr v2, v3

    .line 3651
    iget-object v4, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leHeight:I

    add-int/lit16 v4, v4, 0x200

    add-int/lit8 v4, v4, -0x1

    div-int/lit16 v4, v4, 0x200

    add-int/2addr v4, v3

    mul-int v5, v2, v4

    .line 3654
    new-instance v6, LServices/CArrayList;

    invoke-direct {v6}, LServices/CArrayList;-><init>()V

    iput-object v6, p1, LFrame/CLayer;->m_loZones:LServices/CArrayList;

    .line 3655
    invoke-virtual {v6, v5}, LServices/CArrayList;->ensureCapacity(I)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v0, :cond_d

    .line 3660
    new-instance v8, LServices/CRect;

    invoke-direct {v8}, LServices/CRect;-><init>()V

    .line 3664
    iget-object v9, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v9, v9, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v10, v1, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v9, v10}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v9

    if-eqz v9, :cond_c

    .line 3666
    iget-object v10, v9, LOI/COI;->oiOC:LOI/COC;

    if-nez v10, :cond_1

    goto/16 :goto_6

    .line 3672
    :cond_1
    iget-object v10, v9, LOI/COI;->oiOC:LOI/COC;

    .line 3673
    iget-short v9, v9, LOI/COI;->oiType:S

    .line 3676
    iget v11, v1, LFrame/CLO;->loX:I

    iput v11, v8, LServices/CRect;->left:I

    .line 3677
    iget v11, v1, LFrame/CLO;->loY:I

    iput v11, v8, LServices/CRect;->top:I

    const/4 v11, 0x3

    const/4 v12, 0x4

    if-ge v9, v3, :cond_3

    .line 3683
    iget-short v1, v10, LOI/COC;->ocObstacleType:S

    if-eqz v1, :cond_c

    if-eq v1, v11, :cond_c

    if-ne v1, v12, :cond_2

    goto/16 :goto_6

    .line 3688
    :cond_2
    iget v1, v8, LServices/CRect;->left:I

    iget v9, v10, LOI/COC;->ocCx:I

    add-int/2addr v1, v9

    iput v1, v8, LServices/CRect;->right:I

    .line 3689
    iget v1, v8, LServices/CRect;->top:I

    iget v9, v10, LOI/COC;->ocCy:I

    add-int/2addr v1, v9

    iput v1, v8, LServices/CRect;->bottom:I

    goto :goto_1

    .line 3693
    :cond_3
    check-cast v10, LOI/CObjectCommon;

    .line 3696
    iget v9, v10, LOI/CObjectCommon;->ocOEFlags:I

    and-int/2addr v9, v3

    if-eqz v9, :cond_c

    iget-short v1, v1, LFrame/CLO;->loHandle:S

    invoke-virtual {p0, v1}, LRunLoop/CRun;->find_HeaderObject(S)LObjects/CObject;

    move-result-object v1

    if-nez v1, :cond_4

    goto/16 :goto_6

    .line 3698
    :cond_4
    iget-short v9, v10, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v9, v9, 0x30

    shr-int/2addr v9, v12

    if-eqz v9, :cond_c

    if-eq v9, v11, :cond_c

    if-ne v9, v12, :cond_5

    goto/16 :goto_6

    .line 3702
    :cond_5
    iget v9, v1, LObjects/CObject;->hoX:I

    iget v10, v1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v9, v10

    iput v9, v8, LServices/CRect;->left:I

    .line 3703
    iget v9, v1, LObjects/CObject;->hoY:I

    iget v10, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v9, v10

    iput v9, v8, LServices/CRect;->top:I

    .line 3704
    iget v9, v8, LServices/CRect;->left:I

    iget v10, v1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v9, v10

    iput v9, v8, LServices/CRect;->right:I

    .line 3705
    iget v9, v8, LServices/CRect;->top:I

    iget v1, v1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v9, v1

    iput v9, v8, LServices/CRect;->bottom:I

    .line 3710
    :goto_1
    iget v1, v8, LServices/CRect;->top:I

    if-ltz v1, :cond_6

    .line 3711
    iget v1, v8, LServices/CRect;->top:I

    div-int/lit16 v1, v1, 0x200

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v9, v4, -0x1

    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_2

    :cond_6
    const/4 v1, 0x0

    .line 3713
    :goto_2
    iget v9, v8, LServices/CRect;->bottom:I

    if-ltz v9, :cond_7

    .line 3714
    iget v9, v8, LServices/CRect;->bottom:I

    div-int/lit16 v9, v9, 0x200

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v10, v4, -0x1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    goto :goto_3

    :cond_7
    const/4 v9, 0x0

    :goto_3
    if-gt v1, v9, :cond_c

    .line 3718
    iget v10, v8, LServices/CRect;->left:I

    if-ltz v10, :cond_8

    .line 3719
    iget v10, v8, LServices/CRect;->left:I

    div-int/lit16 v10, v10, 0x200

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v11, v2, -0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    .line 3721
    :goto_4
    iget v11, v8, LServices/CRect;->right:I

    if-ltz v11, :cond_9

    .line 3722
    iget v11, v8, LServices/CRect;->right:I

    div-int/lit16 v11, v11, 0x200

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v12, v2, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    goto :goto_5

    :cond_9
    const/4 v11, 0x0

    :goto_5
    if-gt v10, v11, :cond_b

    mul-int v12, v1, v2

    add-int/2addr v12, v10

    .line 3727
    invoke-virtual {v6, v12}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LServices/CArrayList;

    if-nez v13, :cond_a

    .line 3731
    new-instance v13, LServices/CArrayList;

    invoke-direct {v13}, LServices/CArrayList;-><init>()V

    .line 3732
    invoke-virtual {v6, v12, v13}, LServices/CArrayList;->setAtGrow(ILjava/lang/Object;)V

    .line 3735
    :cond_a
    iget v12, p1, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v12, v7

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v13, v12}, LServices/CArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_c
    :goto_6
    add-int/lit8 v7, v7, 0x1

    .line 3657
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v8, p1, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v8, v7

    int-to-short v8, v8

    invoke-virtual {v1, v8}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v1

    goto/16 :goto_0

    :cond_d
    move-object v0, v6

    :cond_e
    return-object v0
.end method

.method public getMouseFrameX()I
    .locals 2

    .line 5673
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->mouseX:I

    iget v1, p0, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getMouseFrameY()I
    .locals 2

    .line 5678
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->mouseY:I

    iget v1, p0, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getMouseOnObjectsEDX(SZ)Z
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oiList",
            "nega"
        }
    .end annotation

    .line 6626
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    return v1

    :cond_0
    return v0

    .line 6635
    :cond_1
    iget-object v2, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v2, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 6639
    iget-object v3, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v3, v3, LApplication/CRunApp;->mouseX:I

    .line 6640
    iget-object v4, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v10, v4, LApplication/CRunApp;->mouseY:I

    .line 6641
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 6642
    iget-object v4, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v9, 0x0

    move v7, v3

    move v8, v10

    invoke-virtual/range {v4 .. v9}, LSprites/CSpriteGen;->spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object v4

    move-object v5, v4

    :goto_0
    if-eqz v5, :cond_3

    .line 6646
    iget-object v4, v5, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    .line 6647
    iget-short v6, v4, LObjects/CObject;->hoFlags:S

    and-int/2addr v6, v1

    if-nez v6, :cond_2

    .line 6649
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6651
    :cond_2
    iget-object v4, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v6, -0x1

    const/4 v9, 0x0

    move v7, v3

    move v8, v10

    invoke-virtual/range {v4 .. v9}, LSprites/CSpriteGen;->spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object v5

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 6658
    :goto_1
    iget v6, p0, LRunLoop/CRun;->rhNObjects:I

    if-ge v4, v6, :cond_6

    .line 6660
    :goto_2
    iget-object v6, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v7, v6, v5

    if-nez v7, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 6664
    :cond_4
    aget-object v6, v6, v5

    add-int/lit8 v5, v5, 0x1

    .line 6666
    iget-short v7, v6, LObjects/CObject;->hoFlags:S

    and-int/lit16 v7, v7, 0x2004

    if-nez v7, :cond_5

    .line 6668
    iget v7, v6, LObjects/CObject;->hoX:I

    iget v8, p0, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v7, v8

    iget v8, v6, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v7, v8

    .line 6669
    iget v8, v6, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v8, v7

    .line 6670
    iget v9, v6, LObjects/CObject;->hoY:I

    iget v12, p0, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v9, v12

    iget v12, v6, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v9, v12

    .line 6671
    iget v12, v6, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v12, v9

    if-lt v3, v7, :cond_5

    if-ge v3, v8, :cond_5

    if-lt v10, v9, :cond_5

    if-ge v10, v12, :cond_5

    .line 6674
    iget-short v7, v6, LObjects/CObject;->hoFlags:S

    and-int/2addr v7, v1

    if-nez v7, :cond_5

    .line 6676
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 6684
    :cond_6
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_8

    if-eqz p2, :cond_7

    return v1

    :cond_7
    return v0

    :cond_8
    if-nez p2, :cond_e

    .line 6697
    :cond_9
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v3, 0x0

    :goto_3
    if-ge v3, p2, :cond_b

    .line 6700
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LObjects/CObject;

    if-ne v4, p1, :cond_a

    goto :goto_4

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 6706
    :cond_b
    :goto_4
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ne v3, p1, :cond_c

    add-int/lit8 v2, v2, -0x1

    .line 6709
    iget-object p1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 6711
    :cond_c
    iget-object p1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_9

    if-eqz v2, :cond_d

    const/4 v0, 0x1

    :cond_d
    return v0

    .line 6720
    :cond_e
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v2, 0x0

    :goto_5
    if-ge v2, p2, :cond_10

    .line 6723
    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LObjects/CObject;

    if-ne v3, p1, :cond_f

    return v0

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 6729
    :cond_10
    iget-object p1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object p1

    if-nez p1, :cond_e

    return v1
.end method

.method public getNextResult()LExpressions/CValue;
    .locals 2

    .line 6406
    iget-object v0, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget v1, p0, LRunLoop/CRun;->rh4PosPile:I

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getPreviousResult()LExpressions/CValue;
    .locals 2

    .line 6401
    iget-object v0, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget v1, p0, LRunLoop/CRun;->rh4PosPile:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getRGBAt(LObjects/CObject;II)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "hoPtr",
            "x",
            "y"
        }
    .end annotation

    .line 7176
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcImage:S

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 7178
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LObjects/CRCom;->rcImage:S

    invoke-virtual {v0, p1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 7180
    invoke-virtual {p1, p2, p3}, LBanks/CImage;->getPixel(II)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getStorage(I)LExtensions/CExtStorage;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 7074
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 7077
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 7080
    iget-object v2, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->extensionStorage:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CExtStorage;

    .line 7081
    iget v3, v2, LExtensions/CExtStorage;->id:I

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTempPath()Ljava/lang/String;
    .locals 1

    .line 7188
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public get_Direction(I)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    const/16 v0, 0x20

    if-eqz p1, :cond_6

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    move v4, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    and-int/lit8 v6, v4, 0x1

    if-eqz v6, :cond_1

    add-int/lit8 v3, v3, 0x1

    move v5, v2

    :cond_1
    ushr-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    if-ne v3, v2, :cond_3

    return v5

    :cond_3
    int-to-short v2, v3

    .line 6194
    invoke-virtual {p0, v2}, LRunLoop/CRun;->random(S)I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v0, :cond_5

    and-int/lit8 v4, p1, 0x1

    if-eqz v4, :cond_4

    add-int/lit8 v2, v2, -0x1

    if-gez v2, :cond_4

    return v3

    :cond_4
    ushr-int/lit8 p1, p1, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    return v1

    .line 6167
    :cond_6
    :goto_2
    invoke-virtual {p0, v0}, LRunLoop/CRun;->random(S)I

    move-result p1

    return p1
.end method

.method public get_EventExpressionAny(LParams/CParamExpression;)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6218
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    iput-object p1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    const/4 p1, 0x0

    .line 6219
    iput p1, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6220
    new-instance p1, LExpressions/CValue;

    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    invoke-direct {p1, v0}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    return-object p1
.end method

.method public get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6225
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    iput-object p1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    const/4 p1, 0x0

    .line 6226
    iput p1, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6227
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public get_EventExpressionDouble(LParams/CParamExpression;)D
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6239
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    iput-object p1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    const/4 p1, 0x0

    .line 6240
    iput p1, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6241
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public get_EventExpressionInt(LParams/CParamExpression;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6232
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    iput-object p1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    const/4 p1, 0x0

    .line 6233
    iput p1, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6234
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    return p1
.end method

.method public get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6246
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    iput-object p1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    const/4 p1, 0x0

    .line 6247
    iput p1, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6248
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get_EventExpressionStringLowercase(LParams/CParamExpression;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pExp"
        }
    .end annotation

    .line 6253
    iget-object v0, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    array-length v0, v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, LExpressions/EXP_STRING;

    if-eqz v0, :cond_0

    .line 6254
    iget-object p1, p1, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object p1, p1, v1

    check-cast p1, LExpressions/EXP_STRING;

    invoke-virtual {p1}, LExpressions/EXP_STRING;->getLowercase()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 6256
    :cond_0
    invoke-virtual {p0, p1}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get_ExpressionAny()LExpressions/CValue;
    .locals 2

    .line 6277
    new-instance v0, LExpressions/CValue;

    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v1

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    return-object v0
.end method

.method public get_ExpressionDouble()D
    .locals 2

    .line 6266
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public get_ExpressionInt()I
    .locals 1

    .line 6261
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    return v0
.end method

.method public get_ExpressionString()Ljava/lang/String;
    .locals 1

    .line 6271
    invoke-virtual {p0}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public get_ExpressionStringLowercase()Ljava/lang/String;
    .locals 7

    .line 6299
    iget v0, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6300
    iget-object v1, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget-object v2, p0, LRunLoop/CRun;->rh4OpeNull:LExpressions/CExp;

    aput-object v2, v1, v0

    .line 6303
    :cond_0
    iget v1, p0, LRunLoop/CRun;->rh4PosPile:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6304
    iput-boolean v2, p0, LRunLoop/CRun;->bOperande:Z

    .line 6305
    iget-object v1, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    aget-object v1, v1, v3

    invoke-virtual {p0, v1}, LRunLoop/CRun;->evaluateAsLowercase(LExpressions/CExp;)V

    const/4 v1, 0x0

    .line 6306
    iput-boolean v1, p0, LRunLoop/CRun;->bOperande:Z

    .line 6307
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    .line 6312
    :goto_0
    iget-object v3, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    iget v4, p0, LRunLoop/CRun;->rh4CurToken:I

    aget-object v3, v3, v4

    .line 6313
    iget v4, v3, LExpressions/CExp;->code:I

    if-lez v4, :cond_2

    iget v4, v3, LExpressions/CExp;->code:I

    const/high16 v5, 0x140000

    if-ge v4, v5, :cond_2

    .line 6315
    iget v4, v3, LExpressions/CExp;->code:I

    iget-object v5, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget v6, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v6, v2

    aget-object v5, v5, v6

    iget v5, v5, LExpressions/CExp;->code:I

    if-le v4, v5, :cond_1

    .line 6317
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    iget v5, p0, LRunLoop/CRun;->rh4PosPile:I

    aput-object v3, v4, v5

    .line 6318
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v5, v2

    .line 6320
    iput v5, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6321
    iput-boolean v2, p0, LRunLoop/CRun;->bOperande:Z

    .line 6323
    iget-object v4, p0, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {p0, v3}, LRunLoop/CRun;->evaluateAsLowercase(LExpressions/CExp;)V

    .line 6325
    iput-boolean v1, p0, LRunLoop/CRun;->bOperande:Z

    .line 6326
    iget v3, p0, LRunLoop/CRun;->rh4CurToken:I

    add-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4CurToken:I

    goto :goto_0

    .line 6330
    :cond_1
    iget v3, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4PosPile:I

    .line 6331
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {p0, v3}, LRunLoop/CRun;->evaluateAsLowercase(LExpressions/CExp;)V

    goto :goto_0

    .line 6336
    :cond_2
    iget v3, p0, LRunLoop/CRun;->rh4PosPile:I

    sub-int/2addr v3, v2

    iput v3, p0, LRunLoop/CRun;->rh4PosPile:I

    if-ne v3, v0, :cond_3

    add-int/lit8 v1, v0, 0x1

    if-gt v3, v1, :cond_0

    .line 6346
    iget-object v0, p0, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    aget-object v0, v0, v1

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 6341
    :cond_3
    iget-object v4, p0, LRunLoop/CRun;->rh4Operators:[LExpressions/CExp;

    aget-object v3, v4, v3

    invoke-virtual {p0, v3}, LRunLoop/CRun;->evaluateAsLowercase(LExpressions/CExp;)V

    goto :goto_0
.end method

.method public initAsmLoop()V
    .locals 2

    .line 715
    iget v0, p0, LRunLoop/CRun;->rh3Panic:I

    if-nez v0, :cond_0

    .line 717
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LSprites/CSpriteGen;->winSetColMode(S)V

    .line 718
    invoke-virtual {p0}, LRunLoop/CRun;->f_ObjMem_Init()V

    :cond_0
    return-void
.end method

.method public initRunLoop(Z)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFade"
        }
    .end annotation

    .line 541
    invoke-virtual {p0}, LRunLoop/CRun;->allocRunHeader()I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 549
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    or-int/lit8 v0, v0, 0x10

    int-to-short v0, v0

    iput-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    .line 552
    :cond_1
    invoke-virtual {p0}, LRunLoop/CRun;->initAsmLoop()V

    .line 554
    invoke-virtual {p0}, LRunLoop/CRun;->y_InitLevel()V

    .line 557
    invoke-virtual {p0}, LRunLoop/CRun;->prepareFrame()I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 564
    :cond_2
    invoke-virtual {p0, p1}, LRunLoop/CRun;->createFrameObjects(Z)I

    move-result p1

    if-eqz p1, :cond_3

    return p1

    :cond_3
    const/16 p1, 0x102

    .line 570
    invoke-virtual {p0, p1}, LRunLoop/CRun;->redrawLevel(I)V

    .line 572
    invoke-virtual {p0}, LRunLoop/CRun;->loadGlobalObjectsData()V

    const/4 p1, 0x0

    .line 574
    iput-object p1, p0, LRunLoop/CRun;->rh4PosOnLoop:Ljava/util/ArrayList;

    .line 575
    iget-object p1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1}, LEvents/CEventProgram;->prepareProgram()V

    .line 576
    iget-object p1, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p1, p0}, LEvents/CEventProgram;->assemblePrograms(LRunLoop/CRun;)V

    const/4 p1, 0x0

    .line 578
    iput p1, p0, LRunLoop/CRun;->rhQuitParam:I

    .line 579
    invoke-virtual {p0}, LRunLoop/CRun;->f_InitLoop()V

    .line 582
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    const-wide/16 v0, 0x0

    .line 584
    iput-wide v0, p0, LRunLoop/CRun;->rh2PauseTimer:J

    .line 585
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, LRunLoop/CRun;->rhTimerOld:J

    const/4 v0, -0x1

    .line 586
    iput v0, p0, LRunLoop/CRun;->pauseEOLCount:I

    return p1
.end method

.method public init_Disappear(LObjects/CObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 7044
    iget v0, p1, LObjects/CObject;->hoOEFlags:I

    and-int/lit8 v0, v0, 0x20

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 7046
    iget-object v0, p1, LObjects/CObject;->roa:LAnimations/CRAni;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7049
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v0, :cond_0

    .line 7051
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v0, v0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {v0, v1}, LSprites/CSprite;->setSpriteColFlag(I)I

    .line 7053
    :cond_0
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_1

    .line 7055
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/16 v3, 0xb

    invoke-virtual {v0, p1, v3, v1}, LMovements/CRMvt;->initSimple(LObjects/CObject;IZ)V

    .line 7056
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 7058
    :cond_1
    iget-object v0, p1, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0, v2}, LAnimations/CRAni;->animation_Force(I)V

    .line 7059
    iget-object p1, p1, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1}, LAnimations/CRAni;->animation_OneLoop()V

    return-void

    .line 7065
    :cond_2
    iput-boolean v1, p1, LObjects/CObject;->hoCallRoutine:Z

    .line 7066
    iget-short p1, p1, LObjects/CObject;->hoNumber:S

    invoke-virtual {p0, p1}, LRunLoop/CRun;->destroy_Add(I)V

    return-void
.end method

.method public isMouseOn()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method joyTest(LApplication/CRunApp;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 5652
    invoke-virtual {p1}, LApplication/CRunApp;->getCtrlKeys()[[I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 5657
    iget-object v3, p0, LRunLoop/CRun;->rhPlayer:[B

    aput-byte v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x8

    if-ge v2, v3, :cond_2

    .line 5663
    aget-object v3, v0, v1

    aget v3, v3, v2

    invoke-virtual {p1, v3}, LApplication/CRunApp;->getKeyState(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 5666
    iget-object v3, p0, LRunLoop/CRun;->rhPlayer:[B

    aget-byte v4, v3, v1

    const/4 v5, 0x1

    shl-int/2addr v5, v2

    int-to-byte v5, v5

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v3, v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public killFrameObjects()V
    .locals 10

    .line 960
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const v5, 0x42324547

    const/16 v6, 0x20

    const/4 v7, 0x1

    if-ge v3, v1, :cond_3

    aget-object v8, v0, v3

    .line 961
    iget v9, p0, LRunLoop/CRun;->rhNObjects:I

    if-nez v9, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v8, :cond_2

    .line 963
    iget-short v9, v8, LObjects/CObject;->hoType:S

    if-lt v9, v6, :cond_1

    iget-object v6, v8, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v6, v6, LOI/CObjectCommon;->ocIdentifier:I

    if-eq v6, v5, :cond_2

    .line 964
    :cond_1
    invoke-virtual {p0, v4, v7}, LRunLoop/CRun;->f_KillObject(IZ)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    int-to-short v4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 969
    :cond_3
    :goto_1
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_2
    if-ge v2, v1, :cond_6

    aget-object v4, v0, v2

    .line 970
    iget v8, p0, LRunLoop/CRun;->rhNObjects:I

    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    if-eqz v4, :cond_5

    .line 972
    iget-short v8, v4, LObjects/CObject;->hoType:S

    if-lt v8, v6, :cond_5

    iget-object v4, v4, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget v4, v4, LOI/CObjectCommon;->ocIdentifier:I

    if-ne v4, v5, :cond_5

    .line 973
    invoke-virtual {p0, v3, v7}, LRunLoop/CRun;->f_KillObject(IZ)V

    :cond_5
    add-int/lit8 v3, v3, 0x1

    int-to-short v3, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    :goto_3
    return-void
.end method

.method public killRunLoop(IZ)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "quit",
            "bLeaveSamples"
        }
    .end annotation

    const/16 v0, 0x64

    if-le p1, v0, :cond_0

    const/4 p1, -0x2

    .line 697
    :cond_0
    iget v0, p0, LRunLoop/CRun;->rhQuitParam:I

    .line 698
    invoke-virtual {p0}, LRunLoop/CRun;->saveGlobalObjectsData()V

    .line 699
    invoke-virtual {p0}, LRunLoop/CRun;->killFrameObjects()V

    .line 701
    invoke-virtual {p0, p2}, LRunLoop/CRun;->y_KillLevel(Z)V

    .line 702
    iget-object p2, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p2}, LEvents/CEventProgram;->unBranchPrograms()V

    .line 703
    invoke-virtual {p0}, LRunLoop/CRun;->freeRunHeader()V

    .line 705
    invoke-static {p1, v0}, LServices/CServices;->MAKELONG(II)I

    move-result p1

    return p1
.end method

.method killShootPtr(LObjects/CObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoSource"
        }
    .end annotation

    .line 1823
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 1824
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1825
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    if-eqz v4, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 1828
    iget-object v5, v4, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v5, :cond_0

    .line 1830
    iget-object v5, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcMovementType:I

    const/16 v6, 0xd

    if-ne v5, v6, :cond_0

    .line 1832
    iget-object v4, v4, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v4, v4, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v4, LMovements/CMoveBullet;

    .line 1833
    iget-object v5, v4, LMovements/CMoveBullet;->MBul_ShootObject:LObjects/CObject;

    if-ne v5, p1, :cond_0

    iget-boolean v5, v4, LMovements/CMoveBullet;->MBul_Wait:Z

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    .line 1835
    invoke-virtual {v4}, LMovements/CMoveBullet;->startBullet()V

    :cond_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public loadGlobalObjectsData()V
    .locals 13

    .line 1257
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 1262
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_d

    .line 1265
    iget-object v3, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v2

    .line 1268
    iget-short v4, v3, LRunLoop/CObjInfo;->oilObject:S

    .line 1269
    iget-short v5, v3, LRunLoop/CObjInfo;->oilOi:S

    const/16 v6, 0x7fff

    if-eq v5, v6, :cond_c

    const v5, 0x8000

    and-int v6, v4, v5

    if-nez v6, :cond_c

    .line 1271
    iget-object v6, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v7, v3, LRunLoop/CObjInfo;->oilOi:S

    invoke-virtual {v6, v7}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v6

    .line 1274
    iget-short v6, v6, LOI/COI;->oiFlags:S

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_c

    .line 1276
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "::"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1279
    iget-object v7, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v7, :cond_c

    .line 1282
    iget-object v9, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v9, v9, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LRunLoop/CSaveGlobal;

    .line 1283
    iget-object v10, v9, LRunLoop/CSaveGlobal;->name:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v10

    if-nez v10, :cond_b

    const/4 v6, 0x0

    .line 1288
    :cond_1
    iget-object v7, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v7, v4

    .line 1290
    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    const/4 v8, 0x3

    if-ne v7, v8, :cond_2

    .line 1292
    iget-object v7, v9, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LRunLoop/CSaveGlobalText;

    .line 1293
    move-object v8, v4

    check-cast v8, LObjects/CText;

    .line 1294
    iget-object v10, v7, LRunLoop/CSaveGlobalText;->text:Ljava/lang/String;

    iput-object v10, v8, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    .line 1295
    iget v7, v7, LRunLoop/CSaveGlobalText;->rsMini:I

    iput v7, v8, LObjects/CText;->rsMini:I

    goto/16 :goto_4

    .line 1297
    :cond_2
    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    const/4 v8, 0x7

    if-ne v7, v8, :cond_3

    .line 1299
    iget-object v7, v9, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LRunLoop/CSaveGlobalCounter;

    .line 1300
    move-object v8, v4

    check-cast v8, LObjects/CCounter;

    .line 1301
    new-instance v10, LExpressions/CValue;

    iget-object v11, v7, LRunLoop/CSaveGlobalCounter;->value:LExpressions/CValue;

    invoke-direct {v10, v11}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    iput-object v10, v8, LObjects/CCounter;->rsValue:LExpressions/CValue;

    .line 1302
    iget v10, v7, LRunLoop/CSaveGlobalCounter;->rsMini:I

    iput v10, v8, LObjects/CCounter;->rsMini:I

    .line 1303
    iget v10, v7, LRunLoop/CSaveGlobalCounter;->rsMaxi:I

    iput v10, v8, LObjects/CCounter;->rsMaxi:I

    .line 1304
    iget-wide v10, v7, LRunLoop/CSaveGlobalCounter;->rsMiniDouble:D

    iput-wide v10, v8, LObjects/CCounter;->rsMiniDouble:D

    .line 1305
    iget-wide v10, v7, LRunLoop/CSaveGlobalCounter;->rsMaxiDouble:D

    iput-wide v10, v8, LObjects/CCounter;->rsMaxiDouble:D

    goto/16 :goto_4

    .line 1309
    :cond_3
    iget-object v7, v9, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LRunLoop/CSaveGlobalValues;

    .line 1310
    iget v8, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfValues:I

    iget-object v10, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v10, LValues/CRVal;->rvNumberOfValues:I

    if-le v8, v10, :cond_4

    .line 1312
    iget-object v8, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfValues:I

    invoke-virtual {v8, v10}, LValues/CRVal;->extendValues(I)Z

    move-result v8

    if-nez v8, :cond_4

    return-void

    .line 1317
    :cond_4
    iget v8, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfStrings:I

    iget-object v10, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v10, LValues/CRVal;->rvNumberOfStrings:I

    if-le v8, v10, :cond_5

    .line 1319
    iget-object v8, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfStrings:I

    invoke-virtual {v8, v10}, LValues/CRVal;->extendStrings(I)Z

    move-result v8

    if-nez v8, :cond_5

    return-void

    .line 1324
    :cond_5
    iget-object v8, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfValues:I

    iput v10, v8, LValues/CRVal;->rvNumberOfValues:I

    .line 1325
    iget-object v8, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfStrings:I

    iput v10, v8, LValues/CRVal;->rvNumberOfStrings:I

    .line 1326
    iget-object v8, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v10, v7, LRunLoop/CSaveGlobalValues;->flags:I

    iput v10, v8, LValues/CRVal;->rvValueFlags:I

    const/4 v8, 0x0

    .line 1328
    :goto_2
    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfValues:I

    if-ge v8, v10, :cond_7

    .line 1330
    iget-object v10, v7, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    aget-object v10, v10, v8

    if-eqz v10, :cond_6

    .line 1332
    iget-object v10, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v10, v10, LValues/CRVal;->rvValues:[LExpressions/CValue;

    const/4 v11, 0x0

    aput-object v11, v10, v8

    .line 1333
    iget-object v10, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v10, v10, LValues/CRVal;->rvValues:[LExpressions/CValue;

    new-instance v11, LExpressions/CValue;

    iget-object v12, v7, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    aget-object v12, v12, v8

    invoke-direct {v11, v12}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    aput-object v11, v10, v8

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_7
    const/4 v8, 0x0

    .line 1336
    :goto_3
    iget v10, v7, LRunLoop/CSaveGlobalValues;->rvNumberOfStrings:I

    if-ge v8, v10, :cond_9

    .line 1338
    iget-object v10, v7, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    aget-object v10, v10, v8

    if-eqz v10, :cond_8

    .line 1340
    iget-object v10, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v10, v10, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    new-instance v11, Ljava/lang/String;

    iget-object v12, v7, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    aget-object v12, v12, v8

    invoke-direct {v11, v12}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    aput-object v11, v10, v8

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1346
    :cond_9
    :goto_4
    iget-short v4, v4, LObjects/CObject;->hoNumNext:S

    and-int v7, v4, v5

    if-eqz v7, :cond_a

    goto :goto_5

    :cond_a
    add-int/lit8 v6, v6, 0x1

    .line 1354
    iget-object v7, v9, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lt v6, v7, :cond_1

    goto :goto_5

    :cond_b
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_c
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method public modif_ChangedObjects()V
    .locals 7

    .line 5627
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 5628
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 5632
    iget v6, v5, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v6, v6, 0x230

    if-eqz v6, :cond_1

    .line 5634
    iget-object v6, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget-boolean v6, v6, LObjects/CRCom;->rcChanged:Z

    if-eqz v6, :cond_1

    .line 5636
    invoke-virtual {v5}, LObjects/CObject;->modif()V

    .line 5637
    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v5, LObjects/CRCom;->rcChanged:Z

    .line 5640
    :cond_1
    iget v5, p0, LRunLoop/CRun;->rhNObjects:I

    if-lt v4, v5, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public modif_RedrawLevel(LObjects/CExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 3148
    iget-object v0, p1, LObjects/CExtension;->hoCommon:LOI/CObjectCommon;

    iget-short v0, v0, LOI/CObjectCommon;->ocFlags2:S

    const/16 v1, 0x30

    and-int/2addr v0, v1

    const/4 v2, -0x1

    .line 3152
    invoke-virtual {p1, v2}, LObjects/CExtension;->getCollisionMask(I)LSprites/CMask;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 3154
    iget v2, p1, LObjects/CExtension;->hoLayer:I

    if-nez v2, :cond_0

    if-ne v0, v1, :cond_1

    :cond_0
    iget p1, p1, LObjects/CExtension;->hoLayer:I

    if-lez p1, :cond_2

    const/16 p1, 0x10

    if-eq v0, p1, :cond_1

    const/16 p1, 0x20

    if-ne v0, p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 3160
    :goto_0
    invoke-virtual {p0, p1}, LRunLoop/CRun;->ohRedrawLevel(Z)V

    return-void
.end method

.method public newHandle_Collisions(LObjects/CObject;)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 5687
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x0

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 5688
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-short v1, v0, LMovements/CRMvt;->rmEventFlags:S

    .line 5692
    iget-short v0, p1, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v0, v0, 0x400

    const/16 v2, 0x9

    const v3, 0xffff

    if-eqz v0, :cond_6

    .line 5696
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldX1:I

    iget-object v4, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldY1:I

    iget-object v5, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcOldX2:I

    iget-object v6, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v6, LObjects/CRCom;->rcOldY2:I

    invoke-virtual {p0, v0, v4, v5, v6}, LRunLoop/CRun;->quadran_In(IIII)I

    move-result v0

    if-eqz v0, :cond_0

    .line 5699
    iget v4, p1, LObjects/CObject;->hoX:I

    iget v5, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v4, v5

    iget v5, p1, LObjects/CObject;->hoY:I

    iget v6, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v6

    iget v6, p1, LObjects/CObject;->hoX:I

    iget v7, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v6, v7

    iget v7, p1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v6, v7

    iget v7, p1, LObjects/CObject;->hoY:I

    iget v8, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v7, v8

    iget v8, p1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v7, v8

    invoke-virtual {p0, v4, v5, v6, v7}, LRunLoop/CRun;->quadran_In(IIII)I

    move-result v4

    if-nez v4, :cond_0

    xor-int/2addr v0, v4

    if-eqz v0, :cond_0

    .line 5706
    iget-object v4, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-short v5, v4, LMovements/CRMvt;->rmEventFlags:S

    or-int/lit8 v5, v5, 0x1

    int-to-short v5, v5

    iput-short v5, v4, LMovements/CRMvt;->rmEventFlags:S

    .line 5707
    iget-object v4, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v0, v4, LEvents/CEventProgram;->rhCurParam0:I

    .line 5708
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/high16 v4, -0xb0000

    iget-short v5, p1, LObjects/CObject;->hoType:S

    and-int/2addr v5, v3

    or-int/2addr v4, v5

    invoke-virtual {v0, p1, v4}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 5715
    :cond_0
    iget v0, p1, LObjects/CObject;->hoX:I

    iget v4, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v0, v4

    iget v4, p1, LObjects/CObject;->hoY:I

    iget v5, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v4, v5

    iget v5, p1, LObjects/CObject;->hoX:I

    iget v6, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v6

    iget v6, p1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v5, v6

    iget v6, p1, LObjects/CObject;->hoY:I

    iget v7, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v6, v7

    iget v7, p1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v6, v7

    invoke-virtual {p0, v0, v4, v5, v6}, LRunLoop/CRun;->quadran_In(IIII)I

    move-result v0

    .line 5717
    iget-object v4, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-byte v4, v4, LMovements/CRMvt;->rmWrapping:B

    and-int/2addr v4, v0

    if-eqz v4, :cond_5

    .line 5719
    iget-object v4, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean v4, v4, LMovements/CRMvt;->rmMoveFlag:Z

    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_1

    .line 5723
    iget-object v5, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v5, v5, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget v6, p1, LObjects/CObject;->hoX:I

    iget v7, p0, LRunLoop/CRun;->rhLevelSx:I

    add-int/2addr v6, v7

    invoke-virtual {v5, v6}, LMovements/CMove;->setXPosition(I)V

    goto :goto_0

    :cond_1
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_2

    .line 5727
    iget-object v5, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v5, v5, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget v6, p1, LObjects/CObject;->hoX:I

    iget v7, p0, LRunLoop/CRun;->rhLevelSx:I

    sub-int/2addr v6, v7

    invoke-virtual {v5, v6}, LMovements/CMove;->setXPosition(I)V

    :cond_2
    :goto_0
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_3

    .line 5731
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget v5, p1, LObjects/CObject;->hoY:I

    iget v6, p0, LRunLoop/CRun;->rhLevelSy:I

    add-int/2addr v5, v6

    invoke-virtual {v0, v5}, LMovements/CMove;->setYPosition(I)V

    goto :goto_1

    :cond_3
    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_4

    .line 5735
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    iget v5, p1, LObjects/CObject;->hoY:I

    iget v6, p0, LRunLoop/CRun;->rhLevelSy:I

    sub-int/2addr v5, v6

    invoke-virtual {v0, v5}, LMovements/CMove;->setYPosition(I)V

    .line 5739
    :cond_4
    :goto_1
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    if-eq v0, v2, :cond_5

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    const/16 v5, 0xe

    if-eq v0, v5, :cond_5

    .line 5740
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v4, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 5745
    :cond_5
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldX1:I

    iget-object v4, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldY1:I

    iget-object v5, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcOldX2:I

    iget-object v6, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v6, LObjects/CRCom;->rcOldY2:I

    invoke-virtual {p0, v0, v4, v5, v6}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result v0

    const/16 v4, 0xf

    if-eq v0, v4, :cond_6

    .line 5748
    iget v4, p1, LObjects/CObject;->hoX:I

    iget v5, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v4, v5

    iget v5, p1, LObjects/CObject;->hoY:I

    iget v6, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v6

    iget v6, p1, LObjects/CObject;->hoX:I

    iget v7, p1, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v6, v7

    iget v7, p1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v6, v7

    iget v7, p1, LObjects/CObject;->hoY:I

    iget v8, p1, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v7, v8

    iget v8, p1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v7, v8

    invoke-virtual {p0, v4, v5, v6, v7}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result v4

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr v0, v4

    if-eqz v0, :cond_6

    .line 5754
    iget-object v4, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-short v5, v4, LMovements/CRMvt;->rmEventFlags:S

    or-int/lit8 v5, v5, 0x2

    int-to-short v5, v5

    iput-short v5, v4, LMovements/CRMvt;->rmEventFlags:S

    .line 5755
    iget-object v4, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v0, v4, LEvents/CEventProgram;->rhCurParam0:I

    .line 5756
    iget-object v0, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/high16 v4, -0xc0000

    iget-short v5, p1, LObjects/CObject;->hoType:S

    and-int/2addr v5, v3

    or-int/2addr v4, v5

    invoke-virtual {v0, p1, v4}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 5763
    :cond_6
    iget-short v0, p1, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_8

    .line 5766
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMovementType:I

    if-ne v0, v2, :cond_7

    .line 5768
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    check-cast v0, LMovements/CMovePlatform;

    .line 5769
    invoke-virtual {v0}, LMovements/CMovePlatform;->mpHandle_Background()V

    goto :goto_2

    .line 5775
    :cond_7
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v7, v0, LObjects/CRCom;->rcAngle:F

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v0, LObjects/CRCom;->rcScaleY:F

    iget v10, p1, LObjects/CObject;->hoX:I

    iget v11, p1, LObjects/CObject;->hoY:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v4 .. v13}, LRunLoop/CRun;->colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I

    move-result v0

    if-eqz v0, :cond_8

    .line 5778
    iget-object v2, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v2, p1, v0}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 5785
    :cond_8
    :goto_2
    iget-short v0, p1, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    .line 5788
    iget-object v2, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-eqz v2, :cond_9

    .line 5789
    iget-object v0, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v0, v0, LRunLoop/CObjInfo;->oilColList:[S

    :cond_9
    move-object v12, v0

    .line 5790
    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v7, v0, LObjects/CRCom;->rcAngle:F

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v8, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v9, v0, LObjects/CRCom;->rcScaleY:F

    iget v10, p1, LObjects/CObject;->hoX:I

    iget v11, p1, LObjects/CObject;->hoY:I

    move-object v4, p0

    move-object v5, p1

    invoke-virtual/range {v4 .. v12}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 5794
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_3
    if-ge v1, v2, :cond_c

    .line 5797
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LObjects/CObject;

    .line 5798
    iget-short v5, v4, LObjects/CObject;->hoFlags:S

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_b

    .line 5801
    iget-short v5, p1, LObjects/CObject;->hoType:S

    .line 5804
    iget-short v6, p1, LObjects/CObject;->hoType:S

    iget-short v7, v4, LObjects/CObject;->hoType:S

    if-le v6, v7, :cond_a

    .line 5808
    iget-short v5, v4, LObjects/CObject;->hoType:S

    move v6, v5

    move-object v5, v4

    move-object v4, p1

    goto :goto_4

    :cond_a
    move v6, v5

    move-object v5, p1

    .line 5810
    :goto_4
    iget-object v7, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v8, v4, LObjects/CObject;->hoOi:S

    iput v8, v7, LEvents/CEventProgram;->rhCurParam0:I

    .line 5811
    iget-object v7, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v4, v4, LObjects/CObject;->hoNumber:S

    iput-short v4, v7, LEvents/CEventProgram;->rh1stObjectNumber:S

    .line 5812
    iget-object v4, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/high16 v7, -0xe0000

    and-int/2addr v6, v3

    or-int/2addr v6, v7

    invoke-virtual {v4, v5, v6}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_c
    return-void
.end method

.method public objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;
    .locals 18
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pHo",
            "newImg",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "newX",
            "newY",
            "oilColList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LObjects/CObject;",
            "SFFFII[S)",
            "Ljava/util/ArrayList<",
            "LObjects/CObject;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p8

    .line 5834
    iget-object v3, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 5837
    iget-short v4, v1, LObjects/CObject;->hoFlags:S

    and-int/lit8 v4, v4, 0x24

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_12

    .line 5840
    iget-object v4, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v4, v4, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v4, :cond_8

    if-eqz v2, :cond_4

    .line 5845
    iget-object v4, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    if-nez v4, :cond_0

    .line 5846
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    :cond_0
    const/4 v4, 0x1

    .line 5847
    :goto_0
    array-length v8, v2

    if-ge v4, v8, :cond_4

    .line 5849
    aget-short v8, v2, v4

    .line 5850
    iget-object v9, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v8, v9, v8

    .line 5851
    iget v9, v8, LRunLoop/CObjInfo;->oilNObjects:I

    if-eqz v9, :cond_3

    .line 5853
    iget-short v8, v8, LRunLoop/CObjInfo;->oilObject:S

    .line 5855
    :cond_1
    iget-object v9, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v8, v9, v8

    .line 5856
    iget v9, v8, LObjects/CObject;->hoOEFlags:I

    and-int/lit16 v9, v9, 0x230

    if-eqz v9, :cond_2

    iget-short v9, v8, LObjects/CObject;->hoFlags:S

    and-int/2addr v9, v7

    if-nez v9, :cond_2

    iget v9, v8, LObjects/CObject;->hoLayer:I

    iget v10, v1, LObjects/CObject;->hoLayer:I

    if-ne v9, v10, :cond_2

    .line 5859
    iget-object v9, v8, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v9, v9, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v9, :cond_2

    iget-short v9, v8, LObjects/CObject;->hoFlags:S

    and-int/2addr v9, v7

    if-nez v9, :cond_2

    .line 5860
    iget-object v9, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    iget-object v10, v8, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v10, v10, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5863
    :cond_2
    iget-short v8, v8, LObjects/CObject;->hoNumNext:S

    if-gez v8, :cond_1

    :cond_3
    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    :cond_4
    if-eqz v2, :cond_5

    .line 5870
    iget-object v4, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eqz v4, :cond_8

    .line 5872
    :cond_5
    iget-object v8, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v4, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v9, v4, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget v4, v0, LRunLoop/CRun;->rhWindowX:I

    sub-int v11, p6, v4

    iget v4, v0, LRunLoop/CRun;->rhWindowY:I

    sub-int v12, p7, v4

    const/16 v16, 0x0

    if-nez v2, :cond_6

    goto :goto_1

    :cond_6
    iget-object v6, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    :goto_1
    move-object/from16 v17, v6

    move/from16 v10, p2

    move/from16 v13, p3

    move/from16 v14, p4

    move/from16 v15, p5

    invoke-virtual/range {v8 .. v17}, LSprites/CSpriteGen;->spriteCol_TestSprite_All(LSprites/CSprite;SIIFFFILjava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v4

    .line 5873
    iget-object v6, v0, LRunLoop/CRun;->rhTempSprColList:Ljava/util/ArrayList;

    if-eqz v6, :cond_7

    .line 5874
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    :cond_7
    move-object v6, v4

    .line 5880
    :cond_8
    iget-short v4, v1, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v4, v4, 0x1000

    if-eqz v4, :cond_1c

    .line 5882
    iget-short v4, v1, LObjects/CObject;->hoFlags:S

    .line 5883
    iget-short v8, v1, LObjects/CObject;->hoFlags:S

    or-int/lit16 v8, v8, 0x2000

    int-to-short v8, v8

    iput-short v8, v1, LObjects/CObject;->hoFlags:S

    .line 5885
    iget v8, v1, LObjects/CObject;->hoImgXSpot:I

    sub-int v8, p6, v8

    .line 5886
    iget v9, v1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v9, v8

    .line 5887
    iget v10, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int v10, p7, v10

    .line 5888
    iget v11, v1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v11, v10

    if-eqz v2, :cond_d

    .line 5892
    :goto_2
    array-length v3, v2

    if-ge v7, v3, :cond_11

    .line 5894
    aget-short v3, v2, v7

    .line 5895
    iget-object v5, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v5, v3

    .line 5896
    iget v5, v3, LRunLoop/CObjInfo;->oilNObjects:I

    if-eqz v5, :cond_c

    .line 5898
    iget-short v3, v3, LRunLoop/CObjInfo;->oilObject:S

    .line 5900
    :cond_9
    iget-object v5, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v3, v5, v3

    .line 5901
    iget-short v5, v3, LObjects/CObject;->hoFlags:S

    and-int/lit16 v5, v5, 0x2025

    if-nez v5, :cond_b

    .line 5903
    iget v5, v3, LObjects/CObject;->hoX:I

    iget v12, v3, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v12

    if-gt v5, v9, :cond_b

    iget v5, v3, LObjects/CObject;->hoX:I

    iget v12, v3, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v12

    iget v12, v3, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v5, v12

    if-lt v5, v8, :cond_b

    iget v5, v3, LObjects/CObject;->hoY:I

    iget v12, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v12

    if-gt v5, v11, :cond_b

    iget v5, v3, LObjects/CObject;->hoY:I

    iget v12, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v12

    iget v12, v3, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v5, v12

    if-lt v5, v10, :cond_b

    if-nez v6, :cond_a

    .line 5909
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 5910
    :cond_a
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5914
    :cond_b
    iget-short v3, v3, LObjects/CObject;->hoNumNext:S

    if-gez v3, :cond_9

    :cond_c
    add-int/lit8 v7, v7, 0x2

    goto :goto_2

    .line 5921
    :cond_d
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 5922
    array-length v7, v3

    :goto_3
    if-ge v5, v7, :cond_11

    aget-object v12, v3, v5

    if-eqz v12, :cond_10

    add-int/lit8 v2, v2, -0x1

    .line 5926
    iget-short v13, v12, LObjects/CObject;->hoFlags:S

    and-int/lit16 v13, v13, 0x2025

    if-nez v13, :cond_f

    .line 5928
    iget v13, v12, LObjects/CObject;->hoX:I

    iget v14, v12, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v13, v14

    if-gt v13, v9, :cond_f

    iget v13, v12, LObjects/CObject;->hoX:I

    iget v14, v12, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v13, v14

    iget v14, v12, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v13, v14

    if-lt v13, v8, :cond_f

    iget v13, v12, LObjects/CObject;->hoY:I

    iget v14, v12, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v13, v14

    if-gt v13, v11, :cond_f

    iget v13, v12, LObjects/CObject;->hoY:I

    iget v14, v12, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v13, v14

    iget v14, v12, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v13, v14

    if-lt v13, v10, :cond_f

    if-nez v6, :cond_e

    .line 5935
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 5937
    :cond_e
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    if-nez v2, :cond_10

    goto :goto_4

    :cond_10
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 5947
    :cond_11
    :goto_4
    iput-short v4, v1, LObjects/CObject;->hoFlags:S

    goto/16 :goto_8

    .line 5955
    :cond_12
    iget-short v4, v1, LObjects/CObject;->hoFlags:S

    and-int/lit16 v4, v4, 0x2000

    if-nez v4, :cond_1c

    .line 5957
    iget-short v4, v1, LObjects/CObject;->hoFlags:S

    .line 5958
    iget-short v8, v1, LObjects/CObject;->hoFlags:S

    or-int/lit16 v8, v8, 0x2000

    int-to-short v8, v8

    iput-short v8, v1, LObjects/CObject;->hoFlags:S

    .line 5960
    iget v8, v1, LObjects/CObject;->hoImgXSpot:I

    sub-int v8, p6, v8

    .line 5961
    iget v9, v1, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v9, v8

    .line 5962
    iget v10, v1, LObjects/CObject;->hoImgYSpot:I

    sub-int v10, p7, v10

    .line 5963
    iget v11, v1, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v11, v10

    if-eqz v2, :cond_17

    .line 5967
    :goto_5
    array-length v3, v2

    if-ge v7, v3, :cond_1b

    .line 5969
    aget-short v3, v2, v7

    .line 5970
    iget-object v5, v0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v5, v3

    .line 5971
    iget v5, v3, LRunLoop/CObjInfo;->oilNObjects:I

    if-eqz v5, :cond_16

    .line 5973
    iget-short v3, v3, LRunLoop/CObjInfo;->oilObject:S

    .line 5975
    :cond_13
    iget-object v5, v0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v3, v5, v3

    .line 5976
    iget-short v5, v3, LObjects/CObject;->hoFlags:S

    and-int/lit16 v5, v5, 0x2001

    if-nez v5, :cond_15

    .line 5978
    iget-short v5, v3, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_15

    .line 5980
    iget v5, v3, LObjects/CObject;->hoX:I

    iget v12, v3, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v12

    if-gt v5, v9, :cond_15

    iget v5, v3, LObjects/CObject;->hoX:I

    iget v12, v3, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v5, v12

    iget v12, v3, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v5, v12

    if-lt v5, v8, :cond_15

    iget v5, v3, LObjects/CObject;->hoY:I

    iget v12, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v12

    if-gt v5, v11, :cond_15

    iget v5, v3, LObjects/CObject;->hoY:I

    iget v12, v3, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v5, v12

    iget v12, v3, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v5, v12

    if-lt v5, v10, :cond_15

    if-nez v6, :cond_14

    .line 5987
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 5989
    :cond_14
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5994
    :cond_15
    iget-short v3, v3, LObjects/CObject;->hoNumNext:S

    if-gez v3, :cond_13

    :cond_16
    add-int/lit8 v7, v7, 0x2

    goto :goto_5

    .line 6001
    :cond_17
    iget v2, v0, LRunLoop/CRun;->rhNObjects:I

    .line 6002
    array-length v7, v3

    :goto_6
    if-ge v5, v7, :cond_1b

    aget-object v12, v3, v5

    if-eqz v12, :cond_1a

    add-int/lit8 v2, v2, -0x1

    .line 6005
    iget-short v13, v12, LObjects/CObject;->hoFlags:S

    and-int/lit16 v13, v13, 0x2001

    if-nez v13, :cond_19

    .line 6007
    iget-short v13, v12, LObjects/CObject;->hoLimitFlags:S

    and-int/lit16 v13, v13, 0x100

    if-eqz v13, :cond_19

    .line 6009
    iget v13, v12, LObjects/CObject;->hoX:I

    iget v14, v12, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v13, v14

    if-gt v13, v9, :cond_19

    iget v13, v12, LObjects/CObject;->hoX:I

    iget v14, v12, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v13, v14

    iget v14, v12, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v13, v14

    if-lt v13, v8, :cond_19

    iget v13, v12, LObjects/CObject;->hoY:I

    iget v14, v12, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v13, v14

    if-gt v13, v11, :cond_19

    iget v13, v12, LObjects/CObject;->hoY:I

    iget v14, v12, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v13, v14

    iget v14, v12, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v13, v14

    if-lt v13, v10, :cond_19

    if-nez v6, :cond_18

    .line 6016
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 6018
    :cond_18
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    if-nez v2, :cond_1a

    goto :goto_7

    :cond_1a
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 6028
    :cond_1b
    :goto_7
    iput-short v4, v1, LObjects/CObject;->hoFlags:S

    :cond_1c
    :goto_8
    return-object v6
.end method

.method public ohRedrawLevel(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bRedrawTotalColMask"
        }
    .end annotation

    .line 3506
    iget-char v0, p0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 v0, v0, 0x4

    int-to-char v0, v0

    iput-char v0, p0, LRunLoop/CRun;->rh3Scrolling:C

    if-eqz p1, :cond_0

    or-int/lit8 p1, v0, 0x8

    int-to-char p1, p1

    .line 3509
    iput-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    :cond_0
    return-void
.end method

.method oi_Delete(LObjects/CObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 1905
    iget-object v0, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 1906
    iget v1, v0, LRunLoop/CObjInfo;->oilNObjects:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, LRunLoop/CObjInfo;->oilNObjects:I

    .line 1909
    iget-short v1, p1, LObjects/CObject;->hoNumPrev:S

    const/16 v2, -0x8000

    if-ltz v1, :cond_2

    .line 1911
    iget-object v0, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v1, p1, LObjects/CObject;->hoNumPrev:S

    aget-object v0, v0, v1

    .line 1912
    iget-short v1, p1, LObjects/CObject;->hoNumNext:S

    if-ltz v1, :cond_1

    .line 1915
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, p1, LObjects/CObject;->hoNumNext:S

    aget-object v1, v1, v2

    if-eqz v0, :cond_0

    .line 1918
    iget-short v2, p1, LObjects/CObject;->hoNumNext:S

    iput-short v2, v0, LObjects/CObject;->hoNumNext:S

    :cond_0
    if-eqz v1, :cond_4

    .line 1922
    iget-short p1, p1, LObjects/CObject;->hoNumPrev:S

    iput-short p1, v1, LObjects/CObject;->hoNumPrev:S

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_4

    .line 1929
    iput-short v2, v0, LObjects/CObject;->hoNumNext:S

    goto :goto_0

    .line 1936
    :cond_2
    iget-short v1, p1, LObjects/CObject;->hoNumNext:S

    if-ltz v1, :cond_3

    .line 1938
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, p1, LObjects/CObject;->hoNumNext:S

    aget-object v1, v1, v2

    if-eqz v1, :cond_4

    .line 1941
    iget-short p1, p1, LObjects/CObject;->hoNumPrev:S

    iput-short p1, v1, LObjects/CObject;->hoNumPrev:S

    .line 1942
    iget-short p1, v1, LObjects/CObject;->hoNumber:S

    iput-short p1, v0, LRunLoop/CObjInfo;->oilObject:S

    goto :goto_0

    .line 1948
    :cond_3
    iput-short v2, v0, LRunLoop/CObjInfo;->oilObject:S

    :cond_4
    :goto_0
    return-void
.end method

.method public oi_Insert(LObjects/CObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 1851
    iget-short v0, p1, LObjects/CObject;->hoOi:S

    const/4 v1, 0x0

    .line 1854
    :goto_0
    iget v2, p0, LRunLoop/CRun;->rhMaxOI:I

    if-ge v1, v2, :cond_1

    .line 1856
    iget-object v2, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v2, v2, v1

    iget-short v2, v2, LRunLoop/CObjInfo;->oilOi:S

    if-ne v2, v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1861
    :cond_1
    :goto_1
    iget-object v0, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v0, v0, v1

    .line 1863
    iget-short v2, v0, LRunLoop/CObjInfo;->oilObject:S

    const v3, 0x8000

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    .line 1866
    iget-short v2, p1, LObjects/CObject;->hoNumber:S

    iput-short v2, v0, LRunLoop/CObjInfo;->oilObject:S

    or-int/2addr v1, v3

    int-to-short v1, v1

    .line 1867
    iput-short v1, p1, LObjects/CObject;->hoNumPrev:S

    const/16 v1, -0x8000

    .line 1868
    iput-short v1, p1, LObjects/CObject;->hoNumNext:S

    goto :goto_2

    .line 1873
    :cond_2
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v0, LRunLoop/CObjInfo;->oilObject:S

    aget-object v1, v1, v2

    .line 1874
    iget-short v2, v1, LObjects/CObject;->hoNumPrev:S

    iput-short v2, p1, LObjects/CObject;->hoNumPrev:S

    .line 1875
    iget-short v2, p1, LObjects/CObject;->hoNumber:S

    iput-short v2, v1, LObjects/CObject;->hoNumPrev:S

    .line 1876
    iget-short v1, v1, LObjects/CObject;->hoNumber:S

    iput-short v1, p1, LObjects/CObject;->hoNumNext:S

    .line 1877
    iget-short v1, p1, LObjects/CObject;->hoNumber:S

    iput-short v1, v0, LRunLoop/CObjInfo;->oilObject:S

    .line 1881
    :goto_2
    iget v1, v0, LRunLoop/CObjInfo;->oilEvents:I

    iput v1, p1, LObjects/CObject;->hoEvents:I

    .line 1882
    iput-object v0, p1, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    .line 1883
    iget-short v1, v0, LRunLoop/CObjInfo;->oilLimitFlags:S

    iput-short v1, p1, LObjects/CObject;->hoLimitFlags:S

    .line 1884
    iget-short v1, p1, LObjects/CObject;->hoHFII:S

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    .line 1886
    iget-short v1, v0, LRunLoop/CObjInfo;->oilHFII:S

    iput-short v1, p1, LObjects/CObject;->hoHFII:S

    goto :goto_3

    .line 1890
    :cond_3
    iget-short v1, v0, LRunLoop/CObjInfo;->oilHFII:S

    if-ne v1, v2, :cond_4

    .line 1892
    iget-short p1, p1, LObjects/CObject;->hoHFII:S

    iput-short p1, v0, LRunLoop/CObjInfo;->oilHFII:S

    .line 1895
    :cond_4
    :goto_3
    iget p1, v0, LRunLoop/CObjInfo;->oilNObjects:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, LRunLoop/CObjInfo;->oilNObjects:I

    return-void
.end method

.method public pause()V
    .locals 7

    .line 1964
    iget v0, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-ne v0, v1, :cond_5

    const-string v0, "CRun: pause()"

    .line 1967
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1969
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->setFrameRate(I)V

    .line 1972
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, LRunLoop/CRun;->rh2PauseTimer:J

    .line 1976
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v0

    iget v2, p0, LRunLoop/CRun;->rhVBLOld:I

    sub-int/2addr v0, v2

    iput v0, p0, LRunLoop/CRun;->rh2PauseVbl:I

    .line 1980
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 1981
    iget-object v2, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 1982
    array-length v3, v2

    :goto_0
    if-ge v1, v3, :cond_4

    aget-object v4, v2, v1

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 1986
    iget-short v5, v4, LObjects/CObject;->hoType:S

    const/16 v6, 0x9

    if-ne v5, v6, :cond_1

    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v5, v5, LRuntime/MMFRuntime;->isOnPause:Z

    if-eqz v5, :cond_1

    .line 1987
    move-object v5, v4

    check-cast v5, LObjects/CCCA;

    .line 1988
    invoke-virtual {v5}, LObjects/CCCA;->pause()V

    .line 1990
    :cond_1
    iget-short v5, v4, LObjects/CObject;->hoType:S

    const/16 v6, 0x20

    if-lt v5, v6, :cond_2

    .line 1992
    check-cast v4, LObjects/CExtension;

    if-eqz v4, :cond_2

    .line 1993
    iget-object v5, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    if-eqz v5, :cond_2

    .line 1994
    iget-object v4, v4, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v4}, LExtensions/CRunExtension;->pauseRunObject()V

    :cond_2
    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2002
    :cond_4
    :goto_2
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short v0, v0, LApplication/CRunApp;->gaNewFlags:S

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_5

    .line 2003
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0}, LApplication/CSoundPlayer;->pause2()V

    :cond_5
    return-void
.end method

.method public pauseEOL()V
    .locals 1

    .line 1955
    iget v0, p0, LRunLoop/CRun;->rh4EventCount:I

    iput v0, p0, LRunLoop/CRun;->pauseEOLCount:I

    return-void
.end method

.method public prepareFrame()I
    .locals 7

    .line 747
    iget-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    or-int/lit8 v0, v0, 0x20

    int-to-short v0, v0

    iput-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    or-int/lit16 v0, v0, 0x200

    int-to-short v0, v0

    .line 748
    iput-short v0, p0, LRunLoop/CRun;->rhGameFlags:S

    const/4 v0, 0x0

    .line 751
    iput-short v0, p0, LRunLoop/CRun;->rh2CreationCount:S

    .line 758
    iget v1, p0, LRunLoop/CRun;->rhMaxOI:I

    new-array v1, v1, [LRunLoop/CObjInfo;

    iput-object v1, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    .line 759
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v1}, LOI/COIList;->getFirstOI()LOI/COI;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-eqz v1, :cond_5

    .line 761
    iget-short v4, v1, LOI/COI;->oiType:S

    const/4 v5, 0x2

    if-lt v4, v5, :cond_4

    .line 764
    iget-object v5, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    new-instance v6, LRunLoop/CObjInfo;

    invoke-direct {v6}, LRunLoop/CObjInfo;-><init>()V

    aput-object v6, v5, v2

    .line 765
    iget-object v5, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v2

    invoke-virtual {v5, v1}, LRunLoop/CObjInfo;->copyData(LOI/COI;)V

    .line 766
    iget-object v5, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v2

    int-to-short v6, v2

    iput-short v6, v5, LRunLoop/CObjInfo;->oilIndex:S

    .line 769
    iget-object v5, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v2

    const/4 v6, -0x1

    iput-short v6, v5, LRunLoop/CObjInfo;->oilHFII:S

    const/4 v5, 0x3

    if-eq v4, v5, :cond_0

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    .line 772
    :cond_0
    iget-object v4, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v4, v4, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v4}, LFrame/CLOList;->first_LevObj()LFrame/CLO;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_2

    .line 774
    iget-short v5, v4, LFrame/CLO;->loOiHandle:S

    iget-object v6, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v6, v6, v2

    iget-short v6, v6, LRunLoop/CObjInfo;->oilOi:S

    if-ne v5, v6, :cond_1

    .line 776
    iget-object v5, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v5, v5, v2

    iget-short v4, v4, LFrame/CLO;->loHandle:S

    iput-short v4, v5, LRunLoop/CObjInfo;->oilHFII:S

    goto :goto_2

    .line 772
    :cond_1
    iget-object v4, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v4, v4, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v4}, LFrame/CLOList;->next_LevObj()LFrame/CLO;

    move-result-object v4

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 784
    iget-object v1, v1, LOI/COI;->oiOC:LOI/COC;

    check-cast v1, LOI/CObjectCommon;

    .line 785
    iget v4, v1, LOI/CObjectCommon;->ocOEFlags:I

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_4

    iget-object v4, v1, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    if-eqz v4, :cond_4

    const/4 v4, 0x0

    .line 787
    :goto_3
    iget-object v5, v1, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget v5, v5, LMovements/CMoveDefList;->nMovements:I

    if-ge v4, v5, :cond_4

    .line 789
    iget-object v5, v1, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    iget-object v5, v5, LMovements/CMoveDefList;->moveList:[LMovements/CMoveDef;

    aget-object v5, v5, v4

    .line 790
    iget-short v6, v5, LMovements/CMoveDef;->mvType:S

    if-ne v6, v3, :cond_3

    .line 792
    iget-byte v6, p0, LRunLoop/CRun;->rhMouseUsed:B

    iget-short v5, v5, LMovements/CMoveDef;->mvControl:S

    sub-int/2addr v5, v3

    shl-int v5, v3, v5

    or-int/2addr v5, v6

    int-to-byte v5, v5

    iput-byte v5, p0, LRunLoop/CRun;->rhMouseUsed:B

    :cond_3
    add-int/lit8 v4, v4, 0x1

    int-to-short v4, v4

    goto :goto_3

    .line 759
    :cond_4
    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {v1}, LOI/COIList;->getNextOI()LOI/COI;

    move-result-object v1

    goto/16 :goto_0

    .line 805
    :cond_5
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    array-length v2, v1

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v2, :cond_7

    aget-object v5, v1, v4

    if-eqz v5, :cond_6

    .line 807
    iput v3, v5, LFrame/CLayer;->nZOrderMax:I

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_7
    return v0
.end method

.method public quadran_In(IIII)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    .line 6126
    iget v0, p0, LRunLoop/CRun;->rhLevelSx:I

    if-ge p1, v0, :cond_0

    const/16 p1, 0xd

    goto :goto_0

    :cond_0
    const/16 p1, 0xf

    .line 6130
    :goto_0
    iget v0, p0, LRunLoop/CRun;->rhLevelSy:I

    if-ge p2, v0, :cond_1

    and-int/lit8 p1, p1, -0x9

    :cond_1
    if-lez p3, :cond_2

    and-int/lit8 p1, p1, -0x2

    :cond_2
    if-lez p4, :cond_3

    and-int/lit8 p1, p1, -0x5

    .line 6142
    :cond_3
    iget-object p2, p0, LRunLoop/CRun;->Table_InOut:[S

    aget-short p1, p2, p1

    return p1
.end method

.method public quadran_Out(IIII)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-gez p2, :cond_1

    or-int/lit8 p1, p1, 0x4

    .line 6109
    :cond_1
    iget p2, p0, LRunLoop/CRun;->rhLevelSx:I

    if-le p3, p2, :cond_2

    or-int/lit8 p1, p1, 0x2

    .line 6113
    :cond_2
    iget p2, p0, LRunLoop/CRun;->rhLevelSy:I

    if-le p4, p2, :cond_3

    or-int/lit8 p1, p1, 0x8

    .line 6117
    :cond_3
    iget-object p2, p0, LRunLoop/CRun;->Table_InOut:[S

    aget-short p1, p2, p1

    return p1
.end method

.method public random(S)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "wMax"
        }
    .end annotation

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 6152
    iget v1, p0, LRunLoop/CRun;->rh3Graine:I

    mul-int/lit16 v1, v1, 0x7ab7

    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    .line 6154
    iput v1, p0, LRunLoop/CRun;->rh3Graine:I

    mul-int v1, v1, p1

    ushr-int/lit8 p1, v1, 0x10

    and-int/2addr p1, v0

    return p1
.end method

.method public razBackDrawRoutines()V
    .locals 1

    .line 5001
    iget-object v0, p0, LRunLoop/CRun;->rh4BackDrawRoutines:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 5003
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    return-void
.end method

.method public redrawLevel(I)V
    .locals 62
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    move-object/from16 v7, p0

    move/from16 v8, p1

    .line 2106
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leFlags:I

    const/16 v9, 0x20

    and-int/2addr v0, v9

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v0, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    and-int/lit8 v0, v8, 0x10

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    and-int/lit8 v1, v8, 0x40

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 2109
    :goto_2
    new-instance v13, LServices/CRect;

    invoke-direct {v13}, LServices/CRect;-><init>()V

    .line 2113
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-nez v2, :cond_3

    const/4 v14, 0x0

    goto :goto_3

    :cond_3
    move v14, v0

    .line 2118
    :goto_3
    iput v10, v13, LServices/CRect;->top:I

    iput v10, v13, LServices/CRect;->left:I

    .line 2119
    iget-object v0, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leEditWinWidth:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v13, LServices/CRect;->right:I

    .line 2120
    iget-object v0, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leEditWinHeight:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v13, LServices/CRect;->bottom:I

    .line 2121
    iget v0, v13, LServices/CRect;->right:I

    add-int/lit8 v15, v0, -0x1

    .line 2123
    iget v0, v13, LServices/CRect;->bottom:I

    add-int/lit8 v6, v0, -0x1

    and-int/lit16 v0, v8, 0x10c

    const/high16 v16, 0x40000

    const/high16 v17, 0x20000

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 2129
    :goto_4
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->nLayers:I

    if-ge v0, v2, :cond_6

    .line 2131
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v2, v2, v0

    .line 2132
    iget v3, v2, LFrame/CLayer;->dwOptions:I

    and-int v3, v3, v16

    if-eqz v3, :cond_4

    .line 2133
    invoke-virtual {v7, v0, v11}, LRunLoop/CRun;->f_ShowAllObjects(IZ)V

    .line 2134
    :cond_4
    iget v2, v2, LFrame/CLayer;->dwOptions:I

    and-int v2, v2, v17

    if-eqz v2, :cond_5

    .line 2135
    invoke-virtual {v7, v0, v10}, LRunLoop/CRun;->f_ShowAllObjects(IZ)V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 2143
    :cond_6
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v2, :cond_a

    aget-object v4, v0, v3

    if-eqz v4, :cond_9

    .line 2147
    iget v9, v4, LFrame/CLayer;->dwOptions:I

    and-int v9, v9, v17

    if-eqz v9, :cond_9

    .line 2150
    iget v9, v4, LFrame/CLayer;->nBkdLOs:I

    :goto_6
    if-ge v10, v9, :cond_9

    .line 2153
    iget-object v11, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v11, v11, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v5, v4, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v5, v10

    int-to-short v5, v5

    invoke-virtual {v11, v5}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v5

    .line 2156
    iget-object v11, v5, LFrame/CLO;->loSpr:[LSprites/CSprite;

    move-object/from16 v21, v0

    array-length v0, v11

    move/from16 v22, v2

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_8

    move/from16 v23, v0

    aget-object v0, v11, v2

    move-object/from16 v24, v4

    if-eqz v0, :cond_7

    .line 2158
    iget-object v4, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v4, v0}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    :cond_7
    add-int/lit8 v2, v2, 0x1

    move/from16 v0, v23

    move-object/from16 v4, v24

    goto :goto_7

    :cond_8
    move-object/from16 v24, v4

    .line 2161
    iget-object v0, v5, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v21

    move/from16 v2, v22

    const/4 v11, 0x1

    goto :goto_6

    :cond_9
    move-object/from16 v21, v0

    move/from16 v22, v2

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v21

    move/from16 v2, v22

    const/16 v9, 0x20

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto :goto_5

    :cond_a
    and-int/lit8 v0, v8, 0x4

    if-eqz v0, :cond_c

    and-int/lit16 v0, v8, 0x80

    if-eqz v0, :cond_b

    .line 2174
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3, v2}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    goto :goto_8

    :cond_b
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 2178
    :goto_8
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leX:I

    iget-object v4, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leY:I

    invoke-virtual {v7, v0, v4}, LRunLoop/CRun;->f_UpdateWindowPos(II)V

    .line 2181
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0, v2, v3, v2}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    :cond_c
    if-eqz v14, :cond_10

    .line 2187
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_f

    if-eqz v12, :cond_d

    .line 2190
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, LSprites/CColMask;->setOrigin(II)V

    goto :goto_9

    :cond_d
    const/4 v2, 0x0

    :goto_9
    and-int/lit8 v0, v8, 0x20

    if-nez v0, :cond_e

    .line 2193
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    invoke-virtual {v0, v2}, LSprites/CColMask;->fill(S)V

    goto :goto_a

    .line 2195
    :cond_e
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/16 v22, -0x7fff

    const/16 v23, -0x7fff

    const/16 v24, 0x7fff

    const/16 v25, 0x7fff

    const/16 v26, 0x0

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v26}, LSprites/CColMask;->fillRectangle(IIIII)V

    :cond_f
    :goto_a
    const/4 v0, 0x1

    goto :goto_b

    :cond_10
    const/4 v0, 0x0

    .line 2201
    :goto_b
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v9, v2, LApplication/CRunFrame;->leWidth:I

    .line 2202
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, v2, LApplication/CRunFrame;->leHeight:I

    if-eqz v1, :cond_11

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v11, 0x1

    goto :goto_c

    :cond_11
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v11, 0x0

    .line 2210
    :goto_c
    iget-object v3, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v3, v3, LApplication/CRunFrame;->nLayers:I

    if-ge v11, v3, :cond_6f

    .line 2212
    iget-object v3, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v3, v3, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v3, v3, v11

    .line 2215
    iget v4, v3, LFrame/CLayer;->x:I

    iget v5, v3, LFrame/CLayer;->dx:I

    add-int/2addr v4, v5

    iput v4, v3, LFrame/CLayer;->x:I

    .line 2216
    iget v4, v3, LFrame/CLayer;->y:I

    iget v5, v3, LFrame/CLayer;->dy:I

    add-int/2addr v4, v5

    iput v4, v3, LFrame/CLayer;->y:I

    const/4 v4, 0x0

    .line 2217
    iput v4, v3, LFrame/CLayer;->dx:I

    .line 2218
    iput v4, v3, LFrame/CLayer;->dy:I

    .line 2221
    iget v4, v3, LFrame/CLayer;->dwOptions:I

    and-int v4, v4, v16

    if-eqz v4, :cond_12

    .line 2222
    iget v4, v3, LFrame/CLayer;->dwOptions:I

    or-int/lit8 v4, v4, 0x10

    iput v4, v3, LFrame/CLayer;->dwOptions:I

    .line 2225
    :cond_12
    iget v4, v3, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v4, v4, 0x10

    if-nez v4, :cond_15

    if-nez v11, :cond_14

    if-nez v14, :cond_13

    goto :goto_d

    :cond_13
    const/4 v1, 0x1

    goto :goto_e

    :cond_14
    :goto_d
    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move/from16 v35, v15

    const/16 v8, 0x20

    const/16 v20, 0x0

    move v10, v6

    goto/16 :goto_3e

    .line 2241
    :cond_15
    :goto_e
    iget v4, v3, LFrame/CLayer;->dwOptions:I

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-eqz v4, :cond_16

    const/16 v23, 0x1

    goto :goto_f

    :cond_16
    const/16 v23, 0x0

    .line 2242
    :goto_f
    iget v4, v3, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_17

    const/16 v24, 0x1

    goto :goto_10

    :cond_17
    const/16 v24, 0x0

    :goto_10
    or-int v25, v23, v24

    .line 2244
    iget-object v4, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leX:I

    .line 2245
    iget-object v5, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leY:I

    move/from16 v26, v0

    .line 2248
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    const/16 v22, 0x3

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_19

    .line 2250
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    const/16 v19, 0x1

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_18

    int-to-float v0, v4

    .line 2251
    iget v4, v3, LFrame/CLayer;->xCoef:F

    mul-float v0, v0, v4

    float-to-int v4, v0

    .line 2252
    :cond_18
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    const/16 v21, 0x2

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_19

    int-to-float v0, v5

    .line 2253
    iget v5, v3, LFrame/CLayer;->yCoef:F

    mul-float v0, v0, v5

    float-to-int v5, v0

    .line 2257
    :cond_19
    iget v0, v3, LFrame/CLayer;->x:I

    add-int/2addr v4, v0

    .line 2258
    iget v0, v3, LFrame/CLayer;->y:I

    add-int/2addr v5, v0

    if-eqz v23, :cond_1a

    .line 2262
    rem-int/2addr v4, v9

    :cond_1a
    move/from16 v27, v4

    if-eqz v24, :cond_1b

    .line 2264
    rem-int/2addr v5, v10

    :cond_1b
    move/from16 v28, v5

    .line 2267
    invoke-virtual {v7, v11}, LRunLoop/CRun;->y_Ladder_Reset(I)V

    .line 2270
    iget v5, v3, LFrame/CLayer;->nBkdLOs:I

    .line 2274
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    and-int v0, v0, v17

    if-eqz v0, :cond_1c

    if-nez v11, :cond_1c

    const/16 v29, 0x1

    goto :goto_11

    :cond_1c
    move/from16 v29, v1

    .line 2282
    :goto_11
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    and-int v0, v0, v17

    if-eqz v0, :cond_1e

    if-nez v11, :cond_1d

    goto :goto_13

    :cond_1d
    move-object/from16 v33, v2

    :goto_12
    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move/from16 v35, v15

    const/16 v8, 0x20

    const/16 v20, 0x0

    move-object v9, v3

    goto/16 :goto_3c

    .line 2284
    :cond_1e
    :goto_13
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    const/4 v4, 0x4

    and-int/2addr v0, v4

    if-nez v0, :cond_1f

    const/16 v30, 0x1

    goto :goto_14

    :cond_1f
    const/16 v30, 0x0

    .line 2287
    :goto_14
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    and-int v0, v0, v16

    if-eqz v0, :cond_20

    .line 2288
    iget v0, v3, LFrame/CLayer;->dwOptions:I

    const v1, -0x40001

    and-int/2addr v0, v1

    iput v0, v3, LFrame/CLayer;->dwOptions:I

    :cond_20
    move-object v0, v2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v31, 0x0

    :goto_15
    if-ge v2, v5, :cond_6c

    .line 2296
    iget-object v4, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v4, v4, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    move-object/from16 v33, v0

    iget v0, v3, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v0, v2

    int-to-short v0, v0

    invoke-virtual {v4, v0}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v4

    .line 2297
    iget-short v0, v4, LFrame/CLO;->loType:S

    move/from16 v34, v2

    const/4 v2, 0x2

    if-ge v0, v2, :cond_21

    .line 2311
    iget v2, v4, LFrame/CLO;->loX:I

    sub-int v2, v2, v27

    iput v2, v13, LServices/CRect;->left:I

    .line 2312
    iget v2, v4, LFrame/CLO;->loY:I

    sub-int v2, v2, v28

    iput v2, v13, LServices/CRect;->top:I

    move-object/from16 v35, v3

    move/from16 v38, v5

    move-object/from16 v5, v33

    const/4 v2, 0x0

    const/16 v37, 0x0

    goto/16 :goto_16

    .line 2317
    :cond_21
    iget-object v2, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->OIList:LOI/COIList;

    move-object/from16 v35, v3

    iget-short v3, v4, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v2, v3}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v2

    if-eqz v2, :cond_68

    .line 2320
    iget-object v3, v2, LOI/COI;->oiOC:LOI/COC;

    if-nez v3, :cond_22

    goto/16 :goto_36

    .line 2326
    :cond_22
    iget-object v3, v2, LOI/COI;->oiOC:LOI/COC;

    move-object/from16 v36, v2

    .line 2327
    move-object v2, v3

    check-cast v2, LOI/CObjectCommon;

    .line 2329
    iget v2, v2, LOI/CObjectCommon;->ocOEFlags:I

    const/16 v21, 0x2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_67

    iget-short v2, v4, LFrame/CLO;->loHandle:S

    .line 2330
    invoke-virtual {v7, v2}, LRunLoop/CRun;->find_HeaderObject(S)LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_23

    move/from16 v32, v5

    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v52, v35

    const/16 v20, 0x0

    const/16 v38, 0x3

    move v9, v0

    move-object v0, v2

    move-object v2, v4

    move/from16 v35, v15

    goto/16 :goto_38

    :cond_23
    move-object/from16 v37, v3

    .line 2336
    iget v3, v2, LObjects/CObject;->hoX:I

    move/from16 v38, v5

    iget-object v5, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leX:I

    sub-int/2addr v3, v5

    iget v5, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v3, v5

    iput v3, v13, LServices/CRect;->left:I

    .line 2337
    iget v3, v2, LObjects/CObject;->hoY:I

    iget-object v5, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leY:I

    sub-int/2addr v3, v5

    iget v5, v2, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v3, v5

    iput v3, v13, LServices/CRect;->top:I

    move-object v5, v2

    move-object/from16 v2, v36

    :goto_16
    if-nez v12, :cond_25

    if-nez v25, :cond_25

    .line 2341
    iget v3, v13, LServices/CRect;->left:I

    add-int/lit8 v33, v15, 0x40

    const/16 v18, 0x20

    add-int/lit8 v8, v33, 0x20

    if-ge v3, v8, :cond_24

    iget v3, v13, LServices/CRect;->top:I

    add-int/lit8 v8, v6, 0x10

    if-lt v3, v8, :cond_25

    :cond_24
    move-object v2, v4

    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v52, v35

    move/from16 v32, v38

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/16 v20, 0x0

    const/16 v33, 0x0

    const/16 v38, 0x3

    move v9, v0

    move-object v0, v5

    goto :goto_18

    :cond_25
    const/4 v3, 0x2

    if-ge v0, v3, :cond_28

    .line 2351
    iget-object v2, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v3, v4, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v2, v3}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v2

    if-eqz v2, :cond_27

    .line 2352
    iget-object v3, v2, LOI/COI;->oiOC:LOI/COC;

    if-nez v3, :cond_26

    goto :goto_17

    .line 2354
    :cond_26
    iget-object v3, v2, LOI/COI;->oiOC:LOI/COC;

    .line 2355
    iget v8, v13, LServices/CRect;->left:I

    move/from16 v36, v0

    iget v0, v3, LOI/COC;->ocCx:I

    add-int/2addr v8, v0

    iput v8, v13, LServices/CRect;->right:I

    .line 2356
    iget v0, v13, LServices/CRect;->top:I

    iget v8, v3, LOI/COC;->ocCy:I

    add-int/2addr v0, v8

    iput v0, v13, LServices/CRect;->bottom:I

    .line 2357
    iget-short v0, v3, LOI/COC;->ocObstacleType:S

    .line 2358
    iget-short v8, v3, LOI/COC;->ocColMode:S

    move-object/from16 v61, v3

    move v3, v0

    move v0, v8

    move-object/from16 v8, v61

    goto :goto_1a

    :cond_27
    :goto_17
    move/from16 v36, v0

    move-object v2, v4

    move-object v0, v5

    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v52, v35

    move/from16 v9, v36

    move/from16 v32, v38

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/16 v20, 0x0

    const/16 v33, 0x0

    const/16 v38, 0x3

    :goto_18
    move/from16 v35, v15

    goto/16 :goto_39

    :cond_28
    move/from16 v36, v0

    .line 2364
    iget v0, v13, LServices/CRect;->left:I

    iget v3, v5, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v0, v3

    iput v0, v13, LServices/CRect;->right:I

    .line 2365
    iget v0, v13, LServices/CRect;->top:I

    iget v3, v5, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v0, v3

    iput v0, v13, LServices/CRect;->bottom:I

    .line 2366
    iget-object v0, v2, LOI/COI;->oiOC:LOI/COC;

    check-cast v0, LOI/CObjectCommon;

    .line 2367
    iget-short v3, v0, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v3, v3, 0x30

    const/4 v8, 0x4

    shr-int/2addr v3, v8

    .line 2368
    iget-short v0, v0, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v0, v8

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    goto :goto_19

    :cond_29
    const/4 v0, 0x0

    :goto_19
    move-object/from16 v8, v37

    :goto_1a
    if-eqz v25, :cond_43

    move/from16 v37, v6

    move/from16 v6, v31

    if-eqz v6, :cond_36

    move/from16 v31, v0

    const/4 v0, 0x1

    if-eq v6, v0, :cond_32

    const/4 v0, 0x2

    if-eq v6, v0, :cond_2f

    const/4 v0, 0x3

    if-eq v6, v0, :cond_2a

    move-object/from16 v39, v2

    const/4 v2, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x2

    goto/16 :goto_24

    .line 2477
    :cond_2a
    iget v0, v13, LServices/CRect;->left:I

    if-gez v0, :cond_2b

    .line 2480
    iget v0, v13, LServices/CRect;->left:I

    add-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->left:I

    .line 2481
    iget v0, v13, LServices/CRect;->right:I

    add-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->right:I

    goto :goto_1b

    .line 2483
    :cond_2b
    iget v0, v13, LServices/CRect;->right:I

    if-le v0, v9, :cond_2c

    .line 2486
    iget v0, v13, LServices/CRect;->left:I

    sub-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->left:I

    .line 2487
    iget v0, v13, LServices/CRect;->right:I

    sub-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->right:I

    .line 2489
    :cond_2c
    :goto_1b
    iget v0, v13, LServices/CRect;->top:I

    if-gez v0, :cond_2d

    .line 2492
    iget v0, v13, LServices/CRect;->top:I

    add-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->top:I

    .line 2493
    iget v0, v13, LServices/CRect;->bottom:I

    add-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->bottom:I

    goto :goto_1c

    .line 2495
    :cond_2d
    iget v0, v13, LServices/CRect;->bottom:I

    if-le v0, v10, :cond_2e

    .line 2498
    iget v0, v13, LServices/CRect;->top:I

    sub-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->top:I

    .line 2499
    iget v0, v13, LServices/CRect;->bottom:I

    sub-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->bottom:I

    :cond_2e
    :goto_1c
    and-int/lit8 v0, v1, -0x5

    goto :goto_1f

    .line 2451
    :cond_2f
    iget v0, v13, LServices/CRect;->top:I

    if-gez v0, :cond_30

    .line 2454
    iget v0, v13, LServices/CRect;->top:I

    add-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->top:I

    .line 2455
    iget v0, v13, LServices/CRect;->bottom:I

    add-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->bottom:I

    goto :goto_1d

    .line 2457
    :cond_30
    iget v0, v13, LServices/CRect;->bottom:I

    if-le v0, v10, :cond_31

    .line 2460
    iget v0, v13, LServices/CRect;->top:I

    sub-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->top:I

    .line 2461
    iget v0, v13, LServices/CRect;->bottom:I

    sub-int/2addr v0, v10

    iput v0, v13, LServices/CRect;->bottom:I

    :cond_31
    :goto_1d
    and-int/lit8 v0, v1, -0x3

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_35

    move/from16 v22, v0

    move-object/from16 v39, v2

    const/4 v2, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x2

    const/16 v33, 0x1

    goto/16 :goto_25

    .line 2425
    :cond_32
    iget v0, v13, LServices/CRect;->left:I

    if-gez v0, :cond_33

    .line 2428
    iget v0, v13, LServices/CRect;->left:I

    add-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->left:I

    .line 2429
    iget v0, v13, LServices/CRect;->right:I

    add-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->right:I

    goto :goto_1e

    .line 2431
    :cond_33
    iget v0, v13, LServices/CRect;->right:I

    if-le v0, v9, :cond_34

    .line 2434
    iget v0, v13, LServices/CRect;->left:I

    sub-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->left:I

    .line 2435
    iget v0, v13, LServices/CRect;->right:I

    sub-int/2addr v0, v9

    iput v0, v13, LServices/CRect;->right:I

    :cond_34
    :goto_1e
    and-int/lit8 v0, v1, -0x2

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_35

    :goto_1f
    move/from16 v22, v0

    move-object/from16 v39, v2

    const/4 v2, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x2

    const/16 v33, 0x2

    goto/16 :goto_25

    :cond_35
    move/from16 v22, v0

    move-object/from16 v39, v2

    const/4 v2, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x2

    const/16 v33, 0x0

    goto/16 :goto_25

    :cond_36
    move/from16 v31, v0

    if-eqz v23, :cond_3a

    .line 2379
    iget v0, v13, LServices/CRect;->left:I

    if-ltz v0, :cond_37

    iget v0, v13, LServices/CRect;->right:I

    if-le v0, v9, :cond_3a

    :cond_37
    if-eqz v24, :cond_39

    .line 2382
    iget v0, v13, LServices/CRect;->top:I

    if-ltz v0, :cond_38

    iget v0, v13, LServices/CRect;->bottom:I

    if-le v0, v10, :cond_39

    :cond_38
    or-int/lit8 v1, v1, 0x7

    const/4 v0, 0x3

    goto :goto_20

    :cond_39
    or-int/lit8 v1, v1, 0x1

    const/4 v0, 0x1

    goto :goto_20

    :cond_3a
    if-eqz v24, :cond_3c

    .line 2397
    iget v0, v13, LServices/CRect;->top:I

    if-ltz v0, :cond_3b

    iget v0, v13, LServices/CRect;->bottom:I

    if-le v0, v10, :cond_3c

    :cond_3b
    or-int/lit8 v1, v1, 0x2

    const/4 v0, 0x2

    goto :goto_20

    :cond_3c
    move v0, v6

    :goto_20
    and-int/lit8 v33, v1, 0x1

    if-nez v33, :cond_3d

    move/from16 v33, v0

    .line 2404
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/16 v19, 0x1

    aget-object v0, v0, v19

    if-eqz v0, :cond_3e

    .line 2406
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    move-object/from16 v39, v2

    iget-object v2, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v2, v2, v19

    invoke-virtual {v0, v2}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 2407
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v2, 0x0

    aput-object v2, v0, v19

    goto :goto_21

    :cond_3d
    move/from16 v33, v0

    :cond_3e
    move-object/from16 v39, v2

    :goto_21
    and-int/lit8 v0, v1, 0x2

    if-nez v0, :cond_3f

    .line 2409
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/16 v21, 0x2

    aget-object v0, v0, v21

    if-eqz v0, :cond_40

    .line 2411
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v2, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v2, v2, v21

    invoke-virtual {v0, v2}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 2412
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v2, 0x0

    aput-object v2, v0, v21

    goto :goto_22

    :cond_3f
    const/16 v21, 0x2

    :cond_40
    :goto_22
    and-int/lit8 v0, v1, 0x4

    if-nez v0, :cond_42

    .line 2414
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v2, 0x3

    aget-object v0, v0, v2

    if-eqz v0, :cond_41

    .line 2416
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    move/from16 v22, v1

    iget-object v1, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 2417
    iget-object v0, v4, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/16 v20, 0x0

    aput-object v20, v0, v2

    goto :goto_25

    :cond_41
    move/from16 v22, v1

    goto :goto_23

    :cond_42
    move/from16 v22, v1

    const/4 v2, 0x3

    :goto_23
    const/16 v20, 0x0

    goto :goto_25

    :cond_43
    move-object/from16 v39, v2

    move/from16 v37, v6

    move/from16 v6, v31

    const/4 v2, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x2

    move/from16 v31, v0

    :goto_24
    move/from16 v22, v1

    move/from16 v33, v6

    :goto_25
    if-ne v3, v2, :cond_44

    .line 2514
    iget v1, v13, LServices/CRect;->left:I

    iget v0, v13, LServices/CRect;->top:I

    move-object/from16 v40, v4

    iget v4, v13, LServices/CRect;->right:I

    move-object/from16 v41, v5

    iget v5, v13, LServices/CRect;->bottom:I

    move/from16 v31, v0

    move/from16 v50, v9

    move/from16 v9, v36

    move-object/from16 v0, p0

    move/from16 v36, v1

    move v1, v11

    move/from16 v51, v10

    move-object/from16 v10, v39

    const/16 v39, 0x3

    move/from16 v2, v36

    move-object/from16 v52, v35

    move-object/from16 v35, v10

    move v10, v3

    move/from16 v3, v31

    move/from16 v36, v6

    move-object/from16 v21, v40

    const/4 v6, 0x4

    move/from16 v32, v38

    move-object/from16 v53, v41

    const/16 v38, 0x3

    invoke-virtual/range {v0 .. v5}, LRunLoop/CRun;->y_Ladder_Add(IIIII)V

    const/16 v31, 0x1

    goto :goto_26

    :cond_44
    move-object/from16 v21, v4

    move-object/from16 v53, v5

    move/from16 v50, v9

    move/from16 v51, v10

    move-object/from16 v52, v35

    move/from16 v9, v36

    move/from16 v32, v38

    move-object/from16 v35, v39

    const/16 v38, 0x3

    move v10, v3

    move/from16 v36, v6

    const/4 v6, 0x4

    :goto_26
    if-nez v11, :cond_55

    if-eqz v14, :cond_55

    if-eq v10, v6, :cond_55

    if-nez v12, :cond_45

    .line 2519
    iget v0, v13, LServices/CRect;->right:I

    const/16 v1, -0x60

    if-lt v0, v1, :cond_55

    iget v0, v13, LServices/CRect;->bottom:I

    const/16 v1, -0x10

    if-lt v0, v1, :cond_55

    :cond_45
    if-eqz v12, :cond_46

    .line 2529
    iget v0, v13, LServices/CRect;->left:I

    add-int v0, v0, v27

    iput v0, v13, LServices/CRect;->left:I

    .line 2530
    iget v0, v13, LServices/CRect;->top:I

    add-int v0, v0, v28

    iput v0, v13, LServices/CRect;->top:I

    .line 2531
    iget v0, v13, LServices/CRect;->right:I

    add-int v0, v0, v27

    iput v0, v13, LServices/CRect;->right:I

    .line 2532
    iget v0, v13, LServices/CRect;->bottom:I

    add-int v0, v0, v28

    iput v0, v13, LServices/CRect;->bottom:I

    :cond_46
    const/4 v0, 0x1

    if-ne v10, v0, :cond_47

    const/4 v2, 0x0

    const/16 v44, 0x3

    goto :goto_27

    :cond_47
    move/from16 v2, v26

    const/16 v44, 0x0

    :goto_27
    if-nez v2, :cond_4c

    if-eqz v31, :cond_48

    .line 2549
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_4c

    .line 2550
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v1, v13, LServices/CRect;->left:I

    iget v3, v13, LServices/CRect;->top:I

    iget v4, v13, LServices/CRect;->right:I

    const/4 v5, 0x1

    add-int/lit8 v42, v4, -0x1

    iget v4, v13, LServices/CRect;->bottom:I

    add-int/lit8 v43, v4, -0x1

    move-object/from16 v39, v0

    move/from16 v40, v1

    move/from16 v41, v3

    invoke-virtual/range {v39 .. v44}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto/16 :goto_2a

    :cond_48
    const/4 v0, 0x2

    if-ge v9, v0, :cond_4a

    .line 2558
    move-object v1, v8

    check-cast v1, LOI/COCBackground;

    iget-short v1, v1, LOI/COCBackground;->ocImage:S

    .line 2559
    iget-object v3, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v3, v1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v54

    if-eqz v54, :cond_49

    const/16 v55, 0x0

    const/16 v56, 0x0

    const-wide/high16 v57, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v59, 0x3ff0000000000000L    # 1.0

    .line 2561
    invoke-virtual/range {v54 .. v60}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v5

    goto :goto_28

    :cond_49
    move-object/from16 v5, v20

    :goto_28
    move-object/from16 v1, v53

    goto :goto_29

    :cond_4a
    move-object/from16 v1, v53

    const/4 v3, 0x0

    .line 2565
    invoke-virtual {v1, v3}, LObjects/CObject;->getCollisionMask(I)LSprites/CMask;

    move-result-object v4

    move-object v5, v4

    .line 2568
    :goto_29
    iget-object v3, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v3, v3, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v3, :cond_4d

    if-nez v5, :cond_4b

    .line 2571
    iget-object v3, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v3, v3, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v4, v13, LServices/CRect;->left:I

    iget v6, v13, LServices/CRect;->top:I

    iget v0, v13, LServices/CRect;->right:I

    const/16 v19, 0x1

    add-int/lit8 v42, v0, -0x1

    iget v0, v13, LServices/CRect;->bottom:I

    add-int/lit8 v43, v0, -0x1

    move-object/from16 v39, v3

    move/from16 v40, v4

    move/from16 v41, v6

    invoke-virtual/range {v39 .. v44}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_2b

    .line 2573
    :cond_4b
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v3, v13, LServices/CRect;->left:I

    iget v4, v13, LServices/CRect;->top:I

    const/16 v43, 0x3

    move-object/from16 v39, v0

    move-object/from16 v40, v5

    move/from16 v41, v3

    move/from16 v42, v4

    invoke-virtual/range {v39 .. v44}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    goto :goto_2b

    :cond_4c
    :goto_2a
    move-object/from16 v1, v53

    move-object/from16 v5, v20

    :cond_4d
    :goto_2b
    const/4 v0, 0x2

    if-ne v10, v0, :cond_53

    if-eqz v31, :cond_4e

    .line 2584
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_52

    .line 2585
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v2, v13, LServices/CRect;->left:I

    iget v3, v13, LServices/CRect;->top:I

    iget v4, v13, LServices/CRect;->right:I

    const/4 v5, 0x1

    add-int/lit8 v42, v4, -0x1

    iget v4, v13, LServices/CRect;->top:I

    sget v6, LSprites/CColMask;->HEIGHT_PLATFORM:I

    add-int/2addr v4, v6

    iget v6, v13, LServices/CRect;->bottom:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v43, v4, -0x1

    const/16 v44, 0x2

    move-object/from16 v39, v0

    move/from16 v40, v2

    move/from16 v41, v3

    invoke-virtual/range {v39 .. v44}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_2d

    :cond_4e
    if-nez v5, :cond_50

    const/4 v0, 0x2

    if-ge v9, v0, :cond_4f

    .line 2593
    move-object v0, v8

    check-cast v0, LOI/COCBackground;

    iget-short v0, v0, LOI/COCBackground;->ocImage:S

    .line 2594
    iget-object v2, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v2, v0}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v39

    if-eqz v39, :cond_50

    const/16 v40, 0x0

    const/16 v41, 0x0

    const-wide/high16 v42, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v44, 0x3ff0000000000000L    # 1.0

    .line 2596
    invoke-virtual/range {v39 .. v45}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v0

    move-object v5, v0

    goto :goto_2c

    :cond_4f
    const/4 v0, 0x0

    .line 2600
    invoke-virtual {v1, v0}, LObjects/CObject;->getCollisionMask(I)LSprites/CMask;

    move-result-object v5

    .line 2603
    :cond_50
    :goto_2c
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_52

    if-nez v5, :cond_51

    .line 2606
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v2, v13, LServices/CRect;->left:I

    iget v3, v13, LServices/CRect;->top:I

    iget v4, v13, LServices/CRect;->right:I

    const/4 v5, 0x1

    add-int/lit8 v42, v4, -0x1

    iget v4, v13, LServices/CRect;->top:I

    sget v6, LSprites/CColMask;->HEIGHT_PLATFORM:I

    add-int/2addr v4, v6

    iget v6, v13, LServices/CRect;->bottom:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v43, v4, -0x1

    const/16 v44, 0x2

    move-object/from16 v39, v0

    move/from16 v40, v2

    move/from16 v41, v3

    invoke-virtual/range {v39 .. v44}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_2d

    .line 2608
    :cond_51
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    iget v2, v13, LServices/CRect;->left:I

    iget v3, v13, LServices/CRect;->top:I

    invoke-virtual {v0, v5, v2, v3}, LSprites/CColMask;->orPlatformMask(LSprites/CMask;II)V

    :cond_52
    :goto_2d
    const/4 v2, 0x0

    :cond_53
    if-eqz v12, :cond_54

    .line 2618
    iget v0, v13, LServices/CRect;->left:I

    sub-int v0, v0, v27

    iput v0, v13, LServices/CRect;->left:I

    .line 2619
    iget v0, v13, LServices/CRect;->top:I

    sub-int v0, v0, v28

    iput v0, v13, LServices/CRect;->top:I

    .line 2620
    iget v0, v13, LServices/CRect;->right:I

    sub-int v0, v0, v27

    iput v0, v13, LServices/CRect;->right:I

    .line 2621
    iget v0, v13, LServices/CRect;->bottom:I

    sub-int v0, v0, v28

    iput v0, v13, LServices/CRect;->bottom:I

    :cond_54
    move/from16 v26, v2

    goto :goto_2e

    :cond_55
    move-object/from16 v1, v53

    .line 2629
    :goto_2e
    iget v0, v13, LServices/CRect;->left:I

    if-gt v0, v15, :cond_66

    iget v0, v13, LServices/CRect;->top:I

    move/from16 v6, v37

    if-gt v0, v6, :cond_65

    iget v0, v13, LServices/CRect;->right:I

    if-ltz v0, :cond_65

    iget v0, v13, LServices/CRect;->bottom:I

    if-ltz v0, :cond_65

    if-gtz v11, :cond_57

    if-nez v29, :cond_56

    goto :goto_2f

    :cond_56
    move/from16 v37, v6

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v35, v15

    move-object/from16 v2, v21

    move/from16 v21, v14

    goto/16 :goto_35

    :cond_57
    :goto_2f
    const v0, 0x480008

    if-nez v30, :cond_58

    const v0, 0x480208

    :cond_58
    const/4 v2, 0x1

    if-eq v10, v2, :cond_5a

    const/4 v2, 0x2

    if-eq v10, v2, :cond_59

    :goto_30
    move-object/from16 v2, v21

    goto :goto_32

    :cond_59
    const v2, 0x20001

    goto :goto_31

    :cond_5a
    const v2, 0x10001

    :goto_31
    or-int/2addr v0, v2

    goto :goto_30

    .line 2652
    :goto_32
    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v3, v3, v33

    if-nez v3, :cond_60

    const/16 v3, 0xd

    const/4 v4, -0x1

    if-eqz v9, :cond_5e

    const/4 v5, 0x1

    if-eq v9, v5, :cond_5c

    if-eqz v1, :cond_5b

    .line 2682
    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    iget-object v4, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget v5, v13, LServices/CRect;->left:I

    iget v8, v13, LServices/CRect;->top:I

    iget v10, v13, LServices/CRect;->right:I

    move/from16 v21, v14

    iget v14, v13, LServices/CRect;->bottom:I

    move/from16 v31, v12

    iget-short v12, v2, LFrame/CLO;->loLayer:S

    mul-int/lit8 v35, v34, 0x4

    add-int v45, v35, v36

    const/16 v46, 0x0

    or-int/lit16 v0, v0, 0x100

    move-object/from16 v39, v4

    move/from16 v40, v5

    move/from16 v41, v8

    move/from16 v42, v10

    move/from16 v43, v14

    move/from16 v44, v12

    move/from16 v47, v0

    move-object/from16 v48, v1

    move-object/from16 v49, v1

    invoke-virtual/range {v39 .. v49}, LSprites/CSpriteGen;->addOwnerDrawSprite(IIIISIIILObjects/CObject;LSprites/IDrawable;)LSprites/CSprite;

    move-result-object v0

    aput-object v0, v3, v33

    goto :goto_33

    :cond_5b
    move/from16 v31, v12

    move/from16 v21, v14

    :goto_33
    move/from16 v37, v6

    :goto_34
    move/from16 v54, v11

    move/from16 v35, v15

    goto/16 :goto_35

    :cond_5c
    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v5, v35

    .line 2671
    iget v10, v5, LOI/COI;->oiInkEffect:I

    and-int/lit16 v10, v10, 0xfff

    if-ne v10, v3, :cond_5d

    .line 2672
    iget-object v3, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v8, v3, v5}, LOI/COC;->checkOrCreateEffectIfNeeded(LApplication/CRunApp;LOI/COI;)I

    move-result v4

    .line 2673
    :cond_5d
    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    iget-object v10, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget v12, v13, LServices/CRect;->left:I

    iget v14, v13, LServices/CRect;->top:I

    check-cast v8, LOI/COCBackground;

    iget-short v8, v8, LOI/COCBackground;->ocImage:S

    move/from16 v37, v6

    iget-short v6, v2, LFrame/CLO;->loLayer:S

    mul-int/lit8 v35, v34, 0x4

    add-int v44, v35, v36

    const/16 v45, 0x0

    move-object/from16 v39, v10

    move/from16 v40, v12

    move/from16 v41, v14

    move/from16 v42, v8

    move/from16 v43, v6

    move/from16 v46, v0

    move-object/from16 v47, v1

    invoke-virtual/range {v39 .. v47}, LSprites/CSpriteGen;->addSprite(IISSIIILObjects/CObject;)LSprites/CSprite;

    move-result-object v0

    aput-object v0, v3, v33

    .line 2674
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v3, v3, v33

    iget v6, v5, LOI/COI;->oiInkEffect:I

    iget v5, v5, LOI/COI;->oiInkEffectParam:I

    invoke-virtual {v0, v3, v6, v5, v4}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    goto :goto_34

    :cond_5e
    move/from16 v37, v6

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v5, v35

    .line 2660
    iget v6, v5, LOI/COI;->oiInkEffect:I

    and-int/lit16 v6, v6, 0xfff

    if-ne v6, v3, :cond_5f

    .line 2661
    iget-object v3, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v8, v3, v5}, LOI/COC;->checkOrCreateEffectIfNeeded(LApplication/CRunApp;LOI/COI;)I

    move-result v4

    .line 2662
    :cond_5f
    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    iget-object v6, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget v10, v13, LServices/CRect;->left:I

    iget v12, v13, LServices/CRect;->top:I

    iget v14, v13, LServices/CRect;->right:I

    move/from16 v35, v15

    iget v15, v13, LServices/CRect;->bottom:I

    move/from16 v54, v11

    iget-short v11, v2, LFrame/CLO;->loLayer:S

    mul-int/lit8 v39, v34, 0x4

    add-int v45, v39, v36

    const/16 v46, 0x0

    or-int/lit16 v0, v0, 0x100

    const/16 v48, 0x0

    move-object/from16 v39, v6

    move/from16 v40, v10

    move/from16 v41, v12

    move/from16 v42, v14

    move/from16 v43, v15

    move/from16 v44, v11

    move/from16 v47, v0

    move-object/from16 v49, v8

    invoke-virtual/range {v39 .. v49}, LSprites/CSpriteGen;->addOwnerDrawSprite(IIIISIIILObjects/CObject;LSprites/IDrawable;)LSprites/CSprite;

    move-result-object v0

    aput-object v0, v3, v33

    .line 2663
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v3, v3, v33

    iget v6, v5, LOI/COI;->oiInkEffect:I

    iget v5, v5, LOI/COI;->oiInkEffectParam:I

    invoke-virtual {v0, v3, v6, v5, v4}, LSprites/CSpriteGen;->modifSpriteEffect(LSprites/CSprite;III)V

    goto/16 :goto_35

    :cond_60
    move/from16 v37, v6

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move/from16 v35, v15

    if-eqz v9, :cond_62

    const/4 v0, 0x1

    if-eq v9, v0, :cond_61

    if-eqz v1, :cond_64

    .line 2714
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v40, v3, v33

    iget v3, v13, LServices/CRect;->left:I

    iget v4, v13, LServices/CRect;->top:I

    iget v5, v13, LServices/CRect;->right:I

    iget v6, v13, LServices/CRect;->bottom:I

    move-object/from16 v39, v0

    move/from16 v41, v3

    move/from16 v42, v4

    move/from16 v43, v5

    move/from16 v44, v6

    invoke-virtual/range {v39 .. v44}, LSprites/CSpriteGen;->modifOwnerDrawSprite(LSprites/CSprite;IIII)V

    goto :goto_35

    .line 2707
    :cond_61
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v3, v3, v33

    iget v4, v13, LServices/CRect;->left:I

    iget v5, v13, LServices/CRect;->top:I

    check-cast v8, LOI/COCBackground;

    iget-short v6, v8, LOI/COCBackground;->ocImage:S

    invoke-virtual {v0, v3, v4, v5, v6}, LSprites/CSpriteGen;->modifSprite(LSprites/CSprite;IIS)V

    goto :goto_35

    .line 2697
    :cond_62
    iget-object v0, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v0, v0, v33

    invoke-virtual {v0}, LSprites/CSprite;->getSpriteRect()LServices/CRect;

    move-result-object v0

    .line 2699
    iget v3, v13, LServices/CRect;->left:I

    iget v4, v0, LServices/CRect;->left:I

    if-ne v3, v4, :cond_63

    iget v3, v13, LServices/CRect;->top:I

    iget v4, v0, LServices/CRect;->top:I

    if-ne v3, v4, :cond_63

    iget v3, v13, LServices/CRect;->right:I

    iget v4, v0, LServices/CRect;->right:I

    if-ne v3, v4, :cond_63

    iget v3, v13, LServices/CRect;->bottom:I

    iget v0, v0, LServices/CRect;->bottom:I

    if-eq v3, v0, :cond_64

    .line 2700
    :cond_63
    iget-object v0, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v40, v3, v33

    iget v3, v13, LServices/CRect;->left:I

    iget v4, v13, LServices/CRect;->top:I

    iget v5, v13, LServices/CRect;->right:I

    iget v6, v13, LServices/CRect;->bottom:I

    move-object/from16 v39, v0

    move/from16 v41, v3

    move/from16 v42, v4

    move/from16 v43, v5

    move/from16 v44, v6

    invoke-virtual/range {v39 .. v44}, LSprites/CSpriteGen;->modifOwnerDrawSprite(LSprites/CSprite;IIII)V

    :cond_64
    :goto_35
    move-object v0, v1

    move/from16 v1, v22

    const/4 v3, 0x0

    goto :goto_39

    :cond_65
    move/from16 v37, v6

    :cond_66
    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v35, v15

    move-object/from16 v2, v21

    move/from16 v21, v14

    move-object v0, v1

    move/from16 v1, v22

    const/4 v3, 0x1

    goto :goto_39

    :cond_67
    move-object v2, v4

    move/from16 v32, v5

    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v52, v35

    const/16 v20, 0x0

    const/16 v38, 0x3

    move v9, v0

    move/from16 v35, v15

    goto :goto_37

    :cond_68
    :goto_36
    move-object v2, v4

    move/from16 v32, v5

    move/from16 v37, v6

    move/from16 v50, v9

    move/from16 v51, v10

    move/from16 v54, v11

    move/from16 v31, v12

    move/from16 v21, v14

    move-object/from16 v52, v35

    const/16 v20, 0x0

    const/16 v38, 0x3

    move v9, v0

    move/from16 v35, v15

    :goto_37
    move-object/from16 v0, v33

    :goto_38
    const/4 v1, 0x0

    const/4 v3, 0x1

    const/16 v33, 0x0

    :goto_39
    if-eqz v3, :cond_69

    .line 2727
    iget-object v3, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v3, v3, v33

    if-eqz v3, :cond_69

    const/16 v8, 0x20

    if-ge v9, v8, :cond_6a

    .line 2729
    iget-object v3, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v4, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v4, v4, v33

    invoke-virtual {v3, v4}, LSprites/CSpriteGen;->delSprite(LSprites/CSprite;)V

    .line 2730
    iget-object v2, v2, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aput-object v20, v2, v33

    goto :goto_3a

    :cond_69
    const/16 v8, 0x20

    :cond_6a
    :goto_3a
    if-eqz v1, :cond_6b

    add-int/lit8 v2, v34, -0x1

    goto :goto_3b

    :cond_6b
    move/from16 v2, v34

    :goto_3b
    const/4 v3, 0x1

    add-int/2addr v2, v3

    move/from16 v8, p1

    move/from16 v14, v21

    move/from16 v12, v31

    move/from16 v5, v32

    move/from16 v31, v33

    move/from16 v15, v35

    move/from16 v6, v37

    move/from16 v9, v50

    move/from16 v10, v51

    move-object/from16 v3, v52

    move/from16 v11, v54

    const/4 v4, 0x4

    goto/16 :goto_15

    :cond_6c
    move-object/from16 v33, v0

    goto/16 :goto_12

    .line 2744
    :goto_3c
    iget-object v0, v9, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v0, :cond_6d

    move-object/from16 v0, p0

    move-object v1, v9

    move/from16 v2, v54

    move/from16 v3, p1

    move/from16 v4, v35

    move/from16 v5, v37

    move/from16 v10, v37

    move/from16 v6, v26

    .line 2745
    invoke-virtual/range {v0 .. v6}, LRunLoop/CRun;->displayBkd2Layer(LFrame/CLayer;IIIIZ)V

    goto :goto_3d

    :cond_6d
    move/from16 v10, v37

    .line 2749
    :goto_3d
    iget v0, v9, LFrame/CLayer;->dwOptions:I

    and-int v0, v0, v17

    if-eqz v0, :cond_6e

    .line 2750
    iget v0, v9, LFrame/CLayer;->dwOptions:I

    const v1, -0x20011

    and-int/2addr v0, v1

    iput v0, v9, LFrame/CLayer;->dwOptions:I

    :cond_6e
    move/from16 v0, v26

    move/from16 v1, v29

    move-object/from16 v2, v33

    :goto_3e
    add-int/lit8 v11, v54, 0x1

    move/from16 v8, p1

    move v6, v10

    move/from16 v14, v21

    move/from16 v12, v31

    move/from16 v15, v35

    move/from16 v9, v50

    move/from16 v10, v51

    goto/16 :goto_c

    :cond_6f
    move/from16 v31, v12

    const/16 v38, 0x3

    if-eqz v31, :cond_72

    .line 2756
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 2758
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leX:I

    .line 2759
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leY:I

    .line 2761
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v3, v3, 0x3

    if-eqz v3, :cond_71

    .line 2763
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-eqz v3, :cond_70

    int-to-float v1, v1

    .line 2764
    iget v3, v0, LFrame/CLayer;->xCoef:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    .line 2765
    :cond_70
    iget v3, v0, LFrame/CLayer;->dwOptions:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    if-eqz v3, :cond_71

    int-to-float v2, v2

    .line 2766
    iget v3, v0, LFrame/CLayer;->yCoef:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 2770
    :cond_71
    iget v3, v0, LFrame/CLayer;->x:I

    add-int/2addr v1, v3

    .line 2771
    iget v0, v0, LFrame/CLayer;->y:I

    add-int/2addr v2, v0

    .line 2773
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_72

    .line 2774
    iget-object v0, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    invoke-virtual {v0, v1, v2}, LSprites/CColMask;->setOrigin(II)V

    :cond_72
    return-void
.end method

.method public reinitDisplay()V
    .locals 5

    .line 7193
    sget-boolean v0, LRuntime/SurfaceView;->hasSurface:Z

    if-eqz v0, :cond_0

    .line 7194
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->makeCurrentIfNecessary()V

    goto :goto_0

    .line 7197
    :cond_0
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    iget-object v0, v0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-nez v0, :cond_1

    const-string v0, "No Surface from pause ..."

    .line 7198
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 7201
    :cond_1
    :goto_0
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v0, :cond_2

    .line 7202
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {v0}, LApplication/CJoystick;->loadImages()V

    .line 7204
    :cond_2
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0}, LBanks/CImageBank;->load()V

    .line 7206
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    if-eqz v0, :cond_4

    .line 7209
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    if-eqz v4, :cond_3

    .line 7211
    invoke-virtual {v4}, LObjects/CObject;->reinitDisplay()V

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return-void
.end method

.method public resetFrameLayers(IZ)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "bDeleteFrame"
        }
    .end annotation

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    .line 1004
    iget-object p1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget p1, p1, LApplication/CRunFrame;->nLayers:I

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    :goto_0
    const/4 p2, 0x0

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_8

    .line 1014
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v1, v0

    .line 1020
    iget v2, v1, LFrame/CLayer;->nBkdLOs:I

    const/4 v3, 0x0

    :goto_2
    const/4 v4, 0x4

    const/4 v5, 0x0

    if-ge v3, v2, :cond_3

    .line 1023
    iget-object v6, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v6, v6, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v7, v1, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v7, v3

    int-to-short v7, v7

    invoke-virtual {v6, v7}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v6

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v4, :cond_2

    .line 1028
    iget-object v8, v6, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v8, v8, v7

    if-eqz v8, :cond_1

    .line 1030
    iget-object v8, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v9, v6, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aget-object v9, v9, v7

    invoke-virtual {v8, v9}, LSprites/CSpriteGen;->delSpriteFast(LSprites/CSprite;)V

    .line 1031
    iget-object v8, v6, LFrame/CLO;->loSpr:[LSprites/CSprite;

    aput-object v5, v8, v7

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1036
    :cond_3
    iget-object v2, v1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v2, :cond_6

    .line 1038
    iget-object v2, v1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_6

    .line 1041
    iget-object v6, v1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LRunLoop/CBkd2;

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v4, :cond_5

    .line 1045
    iget-object v8, v6, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v8, v8, v7

    if-eqz v8, :cond_4

    .line 1047
    iget-object v8, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v9, v6, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aget-object v9, v9, v7

    invoke-virtual {v8, v9}, LSprites/CSpriteGen;->delSpriteFast(LSprites/CSprite;)V

    .line 1048
    iget-object v8, v6, LRunLoop/CBkd2;->pSpr:[LSprites/CSprite;

    aput-object v5, v8, v7

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 1055
    :cond_6
    iget v2, v1, LFrame/CLayer;->backUp_dwOptions:I

    iput v2, v1, LFrame/CLayer;->dwOptions:I

    .line 1056
    iget v2, v1, LFrame/CLayer;->backUp_xCoef:F

    iput v2, v1, LFrame/CLayer;->xCoef:F

    .line 1057
    iget v2, v1, LFrame/CLayer;->backUp_yCoef:F

    iput v2, v1, LFrame/CLayer;->yCoef:F

    .line 1058
    iget v2, v1, LFrame/CLayer;->backUp_nBkdLOs:I

    iput v2, v1, LFrame/CLayer;->nBkdLOs:I

    .line 1059
    iget v2, v1, LFrame/CLayer;->backUp_nFirstLOIndex:I

    iput v2, v1, LFrame/CLayer;->nFirstLOIndex:I

    .line 1062
    iput p2, v1, LFrame/CLayer;->dy:I

    iput p2, v1, LFrame/CLayer;->dx:I

    iput p2, v1, LFrame/CLayer;->y:I

    iput p2, v1, LFrame/CLayer;->x:I

    .line 1065
    iput-object v5, v1, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    .line 1068
    iput-object v5, v1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    .line 1071
    iget-object v2, v1, LFrame/CLayer;->m_loZones:LServices/CArrayList;

    if-eqz v2, :cond_7

    .line 1072
    iget-object v2, v1, LFrame/CLayer;->m_loZones:LServices/CArrayList;

    invoke-virtual {v2}, LServices/CArrayList;->clear()V

    .line 1073
    :cond_7
    iput-object v5, v1, LFrame/CLayer;->m_loZones:LServices/CArrayList;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_8
    return-void
.end method

.method public resume()V
    .locals 8

    .line 2013
    iget v0, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-eqz v0, :cond_7

    add-int/lit8 v0, v0, -0x1

    .line 2015
    iput v0, p0, LRunLoop/CRun;->rh2PauseCompteur:I

    if-nez v0, :cond_7

    const-string v0, "CRun: resume()"

    .line 2018
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 2024
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaFrameRate:I

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->setFrameRate(I)V

    .line 2028
    iget v0, p0, LRunLoop/CRun;->rhNObjects:I

    .line 2029
    iget-object v1, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 2030
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 2034
    iget-short v6, v5, LObjects/CObject;->hoType:S

    const/16 v7, 0x9

    if-ne v6, v7, :cond_1

    .line 2035
    move-object v6, v5

    check-cast v6, LObjects/CCCA;

    .line 2036
    invoke-virtual {v6}, LObjects/CCCA;->resume()V

    .line 2038
    :cond_1
    iget-short v6, v5, LObjects/CObject;->hoType:S

    const/16 v7, 0x20

    if-lt v6, v7, :cond_2

    .line 2040
    check-cast v5, LObjects/CExtension;

    if-eqz v5, :cond_2

    .line 2041
    iget-object v6, v5, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    if-eqz v6, :cond_2

    .line 2042
    iget-object v5, v5, LObjects/CExtension;->ext:LExtensions/CRunExtension;

    invoke-virtual {v5}, LExtensions/CRunExtension;->continueRunObject()V

    :cond_2
    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2050
    :cond_4
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2051
    iget-wide v4, p0, LRunLoop/CRun;->rh2PauseTimer:J

    sub-long/2addr v0, v4

    .line 2052
    iget-wide v4, p0, LRunLoop/CRun;->rhTimerOld:J

    add-long/2addr v4, v0

    iput-wide v4, p0, LRunLoop/CRun;->rhTimerOld:J

    .line 2056
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->newGetCptVbl()I

    move-result v0

    iget v1, p0, LRunLoop/CRun;->rh2PauseVbl:I

    sub-int/2addr v0, v1

    iput v0, p0, LRunLoop/CRun;->rhVBLOld:I

    .line 2057
    iput v3, p0, LRunLoop/CRun;->rh4PauseKey:I

    .line 2061
    iget v0, p0, LRunLoop/CRun;->returnPausedEvent:I

    if-nez v0, :cond_5

    .line 2062
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0}, LApplication/CSoundPlayer;->resume2()V

    .line 2063
    :cond_5
    iput-boolean v3, p0, LRunLoop/CRun;->bPaused:Z

    .line 2067
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v0, :cond_7

    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    iget-object v0, v0, LApplication/CJoystick;->joyBack:LApplication/CJoystick$CJoystickImage;

    if-eqz v0, :cond_6

    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    iget-object v0, v0, LApplication/CJoystick;->joyFront:LApplication/CJoystick$CJoystickImage;

    if-nez v0, :cond_7

    .line 2069
    :cond_6
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {v0}, LApplication/CJoystick;->loadImages()V

    :cond_7
    return-void
.end method

.method public saveGlobalObjectsData()V
    .locals 15

    .line 1124
    iget-object v0, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_d

    .line 1127
    iget-object v3, p0, LRunLoop/CRun;->rhOiList:[LRunLoop/CObjInfo;

    aget-object v3, v3, v2

    .line 1130
    iget-short v4, v3, LRunLoop/CObjInfo;->oilObject:S

    .line 1131
    iget-short v5, v3, LRunLoop/CObjInfo;->oilOi:S

    const/16 v6, 0x7fff

    if-eq v5, v6, :cond_c

    const v5, 0x8000

    and-int v6, v4, v5

    if-nez v6, :cond_c

    .line 1133
    iget-object v6, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v7, v3, LRunLoop/CObjInfo;->oilOi:S

    invoke-virtual {v6, v7}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v6

    .line 1136
    iget-short v6, v6, LOI/COI;->oiFlags:S

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_c

    .line 1138
    iget-object v6, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v6, v6, v4

    .line 1141
    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    const/4 v8, 0x7

    const/4 v9, 0x3

    if-eq v7, v9, :cond_0

    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    if-eq v7, v8, :cond_0

    iget-object v6, v6, LObjects/CObject;->rov:LValues/CRVal;

    if-nez v6, :cond_0

    goto/16 :goto_7

    .line 1147
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, LRunLoop/CObjInfo;->oilName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "::"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v7, v3, LRunLoop/CObjInfo;->oilType:S

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1149
    iget-object v7, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    if-nez v7, :cond_1

    .line 1151
    iget-object v7, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iput-object v10, v7, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    .line 1157
    :cond_1
    iget-object v7, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    move-object v12, v10

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v7, :cond_3

    .line 1160
    iget-object v12, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v12, v12, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LRunLoop/CSaveGlobal;

    .line 1161
    iget-object v13, v12, LRunLoop/CSaveGlobal;->name:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    :goto_2
    if-nez v7, :cond_4

    .line 1169
    new-instance v12, LRunLoop/CSaveGlobal;

    invoke-direct {v12}, LRunLoop/CSaveGlobal;-><init>()V

    .line 1170
    iput-object v6, v12, LRunLoop/CSaveGlobal;->name:Ljava/lang/String;

    .line 1171
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v12, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    .line 1172
    iget-object v6, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->adGO:Ljava/util/ArrayList;

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1176
    :cond_4
    iget-object v6, v12, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 1183
    :cond_5
    :goto_3
    iget-object v6, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v6, v4

    .line 1186
    iget-short v6, v3, LRunLoop/CObjInfo;->oilType:S

    if-ne v6, v9, :cond_6

    .line 1188
    move-object v6, v4

    check-cast v6, LObjects/CText;

    .line 1189
    new-instance v7, LRunLoop/CSaveGlobalText;

    invoke-direct {v7}, LRunLoop/CSaveGlobalText;-><init>()V

    .line 1190
    iget-object v11, v6, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    iput-object v11, v7, LRunLoop/CSaveGlobalText;->text:Ljava/lang/String;

    .line 1191
    iget v6, v6, LObjects/CText;->rsMini:I

    iput v6, v7, LRunLoop/CSaveGlobalText;->rsMini:I

    .line 1192
    iget-object v6, v12, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 1194
    :cond_6
    iget-short v6, v3, LRunLoop/CObjInfo;->oilType:S

    if-ne v6, v8, :cond_7

    .line 1196
    move-object v6, v4

    check-cast v6, LObjects/CCounter;

    .line 1197
    new-instance v7, LRunLoop/CSaveGlobalCounter;

    invoke-direct {v7}, LRunLoop/CSaveGlobalCounter;-><init>()V

    .line 1198
    new-instance v11, LExpressions/CValue;

    iget-object v13, v6, LObjects/CCounter;->rsValue:LExpressions/CValue;

    invoke-direct {v11, v13}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    iput-object v11, v7, LRunLoop/CSaveGlobalCounter;->value:LExpressions/CValue;

    .line 1199
    iget v11, v6, LObjects/CCounter;->rsMini:I

    iput v11, v7, LRunLoop/CSaveGlobalCounter;->rsMini:I

    .line 1200
    iget v11, v6, LObjects/CCounter;->rsMaxi:I

    iput v11, v7, LRunLoop/CSaveGlobalCounter;->rsMaxi:I

    .line 1201
    iget-wide v13, v6, LObjects/CCounter;->rsMiniDouble:D

    iput-wide v13, v7, LRunLoop/CSaveGlobalCounter;->rsMiniDouble:D

    .line 1202
    iget-wide v13, v6, LObjects/CCounter;->rsMaxiDouble:D

    iput-wide v13, v7, LRunLoop/CSaveGlobalCounter;->rsMaxiDouble:D

    .line 1203
    iget-object v6, v12, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6

    .line 1207
    :cond_7
    new-instance v6, LRunLoop/CSaveGlobalValues;

    invoke-direct {v6}, LRunLoop/CSaveGlobalValues;-><init>()V

    .line 1208
    iget-object v7, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v7, v7, LValues/CRVal;->rvNumberOfValues:I

    iput v7, v6, LRunLoop/CSaveGlobalValues;->rvNumberOfValues:I

    .line 1209
    iget-object v7, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v7, v7, LValues/CRVal;->rvValueFlags:I

    iput v7, v6, LRunLoop/CSaveGlobalValues;->flags:I

    .line 1210
    iget-object v7, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v7, v7, LValues/CRVal;->rvNumberOfValues:I

    new-array v7, v7, [LExpressions/CValue;

    iput-object v7, v6, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    const/4 v7, 0x0

    .line 1211
    :goto_4
    iget-object v11, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v11, v11, LValues/CRVal;->rvNumberOfValues:I

    if-ge v7, v11, :cond_9

    .line 1213
    iget-object v11, v6, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    aput-object v10, v11, v7

    .line 1214
    iget-object v11, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v11, v11, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aget-object v11, v11, v7

    if-eqz v11, :cond_8

    .line 1216
    iget-object v11, v6, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    new-instance v13, LExpressions/CValue;

    iget-object v14, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v14, v14, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aget-object v14, v14, v7

    invoke-direct {v13, v14}, LExpressions/CValue;-><init>(LExpressions/CValue;)V

    aput-object v13, v11, v7

    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 1219
    :cond_9
    iget-object v7, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v7, v7, LValues/CRVal;->rvNumberOfStrings:I

    iput v7, v6, LRunLoop/CSaveGlobalValues;->rvNumberOfStrings:I

    .line 1220
    iget-object v7, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v7, v7, LValues/CRVal;->rvNumberOfStrings:I

    new-array v7, v7, [Ljava/lang/String;

    iput-object v7, v6, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    const/4 v7, 0x0

    .line 1221
    :goto_5
    iget-object v11, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget v11, v11, LValues/CRVal;->rvNumberOfStrings:I

    if-ge v7, v11, :cond_b

    .line 1223
    iget-object v11, v6, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    aput-object v10, v11, v7

    .line 1224
    iget-object v11, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v11, v11, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    aget-object v11, v11, v7

    if-eqz v11, :cond_a

    .line 1226
    iget-object v11, v6, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    new-instance v13, Ljava/lang/String;

    iget-object v14, v4, LObjects/CObject;->rov:LValues/CRVal;

    iget-object v14, v14, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    aget-object v14, v14, v7

    invoke-direct {v13, v14}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    aput-object v13, v11, v7

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 1229
    :cond_b
    iget-object v7, v12, LRunLoop/CSaveGlobal;->objects:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1233
    :goto_6
    iget-short v4, v4, LObjects/CObject;->hoNumNext:S

    and-int v6, v4, v5

    if-eqz v6, :cond_5

    :cond_c
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method public scaleX(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    return p1
.end method

.method public scaleY(I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    return p1
.end method

.method public screen_Update()V
    .locals 10

    .line 3054
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    if-eqz v0, :cond_d

    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    if-eqz v0, :cond_d

    sget-boolean v0, LRuntime/SurfaceView;->hasSurface:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 3057
    :cond_0
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_1

    .line 3058
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaBorderColour:I

    invoke-virtual {v0, v1}, LOpenGL/GLRenderer;->clear(I)V

    .line 3061
    :cond_1
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    if-eqz v0, :cond_2

    .line 3062
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leBackground:I

    goto :goto_0

    .line 3064
    :cond_2
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaBorderColour:I

    :goto_0
    move v6, v0

    .line 3066
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v0

    .line 3068
    :try_start_0
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v4, v4, LApplication/CRunApp;->gaCxWin:I

    iget-object v5, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->gaCyWin:I

    const/4 v7, 0x1

    .line 3069
    iget-object v8, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v8, v8, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v8, v8, LApplication/CRunFrame;->leFlags:I

    and-int/lit16 v8, v8, 0x800

    const/4 v9, 0x0

    if-eqz v8, :cond_3

    const/16 v8, 0x80

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    .line 3068
    :goto_1
    invoke-virtual/range {v1 .. v8}, LOpenGL/GLRenderer;->fillZone(IIIIIII)V

    .line 3070
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3071
    iget-char v0, p0, LRunLoop/CRun;->rh3Scrolling:C

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_7

    .line 3076
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leX:I

    iget v2, p0, LRunLoop/CRun;->rh3DisplayX:I

    if-ne v0, v2, :cond_4

    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leY:I

    iget v2, p0, LRunLoop/CRun;->rh3DisplayY:I

    if-eq v0, v2, :cond_5

    .line 3077
    :cond_4
    invoke-virtual {p0}, LRunLoop/CRun;->updateScrollLevelPos()V

    :cond_5
    const/16 v0, 0x84

    .line 3081
    iget-char v2, p0, LRunLoop/CRun;->rh3Scrolling:C

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_6

    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_6

    const/16 v0, 0x94

    .line 3085
    :cond_6
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    .line 3087
    iget v0, p0, LRunLoop/CRun;->rhWindowX:I

    iput v0, p0, LRunLoop/CRun;->rh3DisplayX:I

    .line 3088
    iget v0, p0, LRunLoop/CRun;->rhWindowY:I

    iput v0, p0, LRunLoop/CRun;->rh3DisplayY:I

    goto :goto_2

    :cond_7
    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    .line 3093
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leX:I

    iget v2, p0, LRunLoop/CRun;->rh3DisplayX:I

    if-ne v0, v2, :cond_8

    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leY:I

    iget v2, p0, LRunLoop/CRun;->rh3DisplayY:I

    if-eq v0, v2, :cond_a

    .line 3096
    :cond_8
    invoke-virtual {p0}, LRunLoop/CRun;->scrollLevel()V

    goto :goto_2

    :cond_9
    const/16 v0, 0x86

    .line 3102
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    .line 3106
    :cond_a
    :goto_2
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0}, LSprites/CSpriteGen;->spriteClear()V

    .line 3107
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0}, LSprites/CSpriteGen;->spriteUpdate()V

    .line 3108
    iget-object v0, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    invoke-virtual {v0}, LSprites/CSpriteGen;->spriteDraw()V

    .line 3110
    iput-char v9, p0, LRunLoop/CRun;->rh3Scrolling:C

    .line 3112
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-nez v0, :cond_c

    .line 3114
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v0

    .line 3116
    :try_start_1
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v2}, LOpenGL/GLRenderer;->drawJoystick()V

    .line 3117
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3122
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->swapBuffers()Z

    move-result v0

    if-nez v0, :cond_c

    .line 3123
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    iget v0, v0, LRuntime/SurfaceView;->eglError:I

    const/16 v2, 0x300e

    if-eq v0, v2, :cond_b

    goto :goto_3

    .line 3128
    :cond_b
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_c

    .line 3129
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    sget-object v2, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0, v2}, LRuntime/MainView;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 3130
    sput-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    .line 3131
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {v0, v1}, LApplication/CRunApp;->setSurfaceEnabled(Z)V

    goto :goto_3

    :catchall_0
    move-exception v1

    .line 3117
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    :cond_c
    :goto_3
    return-void

    :catchall_1
    move-exception v1

    .line 3070
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1

    :cond_d
    :goto_4
    return-void
.end method

.method public scrollLayers()V
    .locals 0

    .line 2782
    invoke-virtual {p0}, LRunLoop/CRun;->scrollLevel()V

    return-void
.end method

.method scrollLevel()V
    .locals 14

    .line 2795
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leEditWinWidth:I

    .line 2796
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leEditWinHeight:I

    .line 2801
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->nLayers:I

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-lez v2, :cond_0

    .line 2803
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v2, v2, v4

    .line 2804
    iget v5, v2, LFrame/CLayer;->xCoef:F

    .line 2805
    iget v2, v2, LFrame/CLayer;->yCoef:F

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    .line 2808
    :goto_0
    iget-object v6, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v6, v6, LApplication/CRunFrame;->leLastScrlX:I

    .line 2809
    iget v7, p0, LRunLoop/CRun;->rh3DisplayX:I

    cmpl-float v8, v5, v3

    if-eqz v8, :cond_1

    int-to-float v6, v6

    mul-float v6, v6, v5

    float-to-int v6, v6

    int-to-float v8, v7

    mul-float v8, v8, v5

    float-to-int v5, v8

    goto :goto_1

    :cond_1
    move v5, v7

    :goto_1
    if-ge v5, v6, :cond_2

    sub-int/2addr v6, v5

    .line 2821
    iget-object v5, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v7, v5, LApplication/CRunFrame;->leLastScrlX:I

    const/4 v5, 0x0

    goto :goto_2

    :cond_2
    sub-int/2addr v5, v6

    if-eqz v5, :cond_3

    .line 2829
    iget-object v6, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v7, v6, LApplication/CRunFrame;->leLastScrlX:I

    :cond_3
    const/4 v6, 0x0

    .line 2833
    :goto_2
    iget-object v7, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v7, v7, LApplication/CRunFrame;->leLastScrlY:I

    .line 2834
    iget v8, p0, LRunLoop/CRun;->rh3DisplayY:I

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_4

    int-to-float v3, v7

    mul-float v3, v3, v2

    float-to-int v7, v3

    int-to-float v3, v8

    mul-float v3, v3, v2

    float-to-int v2, v3

    goto :goto_3

    :cond_4
    move v2, v8

    :goto_3
    if-ge v2, v7, :cond_5

    sub-int/2addr v7, v2

    .line 2847
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v8, v2, LApplication/CRunFrame;->leLastScrlY:I

    const/4 v2, 0x0

    goto :goto_4

    :cond_5
    sub-int/2addr v2, v7

    if-eqz v2, :cond_6

    .line 2856
    iget-object v3, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v8, v3, LApplication/CRunFrame;->leLastScrlY:I

    :cond_6
    const/4 v7, 0x0

    :goto_4
    sub-int v3, v0, v5

    sub-int/2addr v3, v6

    sub-int v8, v1, v2

    sub-int/2addr v8, v7

    .line 2866
    iget-object v9, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, p0, LRunLoop/CRun;->rh3DisplayX:I

    iput v10, v9, LApplication/CRunFrame;->leX:I

    .line 2867
    iget-object v9, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, p0, LRunLoop/CRun;->rh3DisplayY:I

    iput v10, v9, LApplication/CRunFrame;->leY:I

    .line 2870
    iget-object v9, p0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-virtual {v9, v10, v11, v10}, LSprites/CSpriteGen;->activeSprite(LSprites/CSprite;ILServices/CRect;)V

    const/4 v9, 0x0

    .line 2873
    :goto_5
    iget-object v10, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, v10, LApplication/CRunFrame;->nLayers:I

    if-ge v9, v10, :cond_9

    .line 2875
    iget-object v10, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v10, v10, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v10, v10, v9

    .line 2876
    iget v12, v10, LFrame/CLayer;->dwOptions:I

    const/high16 v13, 0x40000

    and-int/2addr v12, v13

    if-eqz v12, :cond_7

    .line 2878
    invoke-virtual {p0, v9, v11}, LRunLoop/CRun;->f_ShowAllObjects(IZ)V

    .line 2880
    :cond_7
    iget v10, v10, LFrame/CLayer;->dwOptions:I

    const/high16 v12, 0x20000

    and-int/2addr v10, v12

    if-eqz v10, :cond_8

    .line 2882
    invoke-virtual {p0, v9, v4}, LRunLoop/CRun;->f_ShowAllObjects(IZ)V

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 2886
    :cond_9
    iget-object v9, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v9, v9, LApplication/CRunFrame;->leX:I

    iget-object v10, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v10, v10, LApplication/CRunFrame;->leY:I

    invoke-virtual {p0, v9, v10}, LRunLoop/CRun;->f_UpdateWindowPos(II)V

    .line 2891
    div-int/lit8 v9, v0, 0x4

    if-le v3, v9, :cond_b

    div-int/lit8 v9, v1, 0x4

    if-le v8, v9, :cond_b

    if-ne v3, v0, :cond_a

    if-ne v8, v1, :cond_a

    const/4 v0, 0x1

    const/4 v1, 0x1

    goto :goto_7

    :cond_a
    if-lez v3, :cond_b

    if-lez v8, :cond_b

    const/4 v0, 0x1

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    const/4 v1, 0x0

    :goto_7
    if-nez v0, :cond_c

    const/4 v0, 0x2

    .line 2911
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    goto :goto_d

    :cond_c
    const/16 v0, 0x22

    const/16 v3, 0x12

    if-nez v5, :cond_e

    if-eqz v6, :cond_d

    goto :goto_8

    :cond_d
    const/4 v5, 0x0

    goto :goto_a

    :cond_e
    :goto_8
    if-eqz v1, :cond_f

    .line 2924
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    goto :goto_9

    .line 2928
    :cond_f
    invoke-virtual {p0, v3}, LRunLoop/CRun;->redrawLevel(I)V

    :goto_9
    const/4 v5, 0x1

    :goto_a
    if-nez v2, :cond_11

    if-eqz v7, :cond_10

    goto :goto_b

    :cond_10
    move v11, v5

    goto :goto_c

    :cond_11
    :goto_b
    if-eqz v1, :cond_12

    .line 2939
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    goto :goto_c

    .line 2943
    :cond_12
    invoke-virtual {p0, v3}, LRunLoop/CRun;->redrawLevel(I)V

    :goto_c
    if-nez v11, :cond_14

    .line 2950
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-lez v0, :cond_14

    .line 2952
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v0, v0, v4

    iget v0, v0, LFrame/CLayer;->dwOptions:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_13

    .line 2954
    invoke-virtual {p0, v3}, LRunLoop/CRun;->redrawLevel(I)V

    goto :goto_d

    :cond_13
    const/16 v0, 0x52

    .line 2958
    invoke-virtual {p0, v0}, LRunLoop/CRun;->redrawLevel(I)V

    :cond_14
    :goto_d
    return-void
.end method

.method public setDisplay(IIII)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "nLayer",
            "flags"
        }
    .end annotation

    .line 3421
    iget v0, p0, LRunLoop/CRun;->rh3WindowSx:I

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    .line 3422
    iget v0, p0, LRunLoop/CRun;->rh3WindowSy:I

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v0, -0x1

    if-eq p3, v0, :cond_1

    .line 3428
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-ge p3, v0, :cond_1

    .line 3430
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p3, v0, p3

    .line 3431
    iget v0, p3, LFrame/CLayer;->xCoef:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 3433
    iget v0, p0, LRunLoop/CRun;->rhWindowX:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 3434
    iget v0, p3, LFrame/CLayer;->xCoef:F

    div-float/2addr p1, v0

    .line 3435
    iget v0, p0, LRunLoop/CRun;->rhWindowX:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    .line 3437
    :cond_0
    iget v0, p3, LFrame/CLayer;->yCoef:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 3439
    iget v0, p0, LRunLoop/CRun;->rhWindowY:I

    int-to-float v0, v0

    sub-float/2addr p2, v0

    .line 3440
    iget p3, p3, LFrame/CLayer;->yCoef:F

    div-float/2addr p2, p3

    .line 3441
    iget p3, p0, LRunLoop/CRun;->rhWindowY:I

    int-to-float p3, p3

    add-float/2addr p2, p3

    :cond_1
    float-to-int p1, p1

    float-to-int p2, p2

    const/4 p3, 0x0

    if-gez p1, :cond_2

    const/4 p1, 0x0

    :cond_2
    if-gez p2, :cond_3

    const/4 p2, 0x0

    .line 3459
    :cond_3
    iget v0, p0, LRunLoop/CRun;->rh3WindowSx:I

    add-int v1, p1, v0

    .line 3460
    iget v2, p0, LRunLoop/CRun;->rh3WindowSy:I

    add-int v3, p2, v2

    .line 3461
    iget v4, p0, LRunLoop/CRun;->rhLevelSx:I

    if-le v1, v4, :cond_5

    sub-int/2addr v4, v0

    if-gez v4, :cond_4

    const/4 p1, 0x0

    goto :goto_0

    :cond_4
    move p1, v4

    .line 3470
    :cond_5
    :goto_0
    iget v0, p0, LRunLoop/CRun;->rhLevelSy:I

    if-le v3, v0, :cond_7

    sub-int/2addr v0, v2

    if-gez v0, :cond_6

    goto :goto_1

    :cond_6
    move p3, v0

    :goto_1
    move p2, p3

    :cond_7
    and-int/lit8 p3, p4, 0x1

    if-eqz p3, :cond_8

    .line 3484
    iget p3, p0, LRunLoop/CRun;->rhWindowX:I

    if-eq p1, p3, :cond_8

    .line 3486
    iput p1, p0, LRunLoop/CRun;->rh3DisplayX:I

    .line 3487
    iget-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 p1, p1, 0x1

    int-to-char p1, p1

    iput-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    :cond_8
    and-int/lit8 p1, p4, 0x2

    if-eqz p1, :cond_9

    .line 3492
    iget p1, p0, LRunLoop/CRun;->rhWindowY:I

    if-eq p2, p1, :cond_9

    .line 3494
    iput p2, p0, LRunLoop/CRun;->rh3DisplayY:I

    .line 3495
    iget-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 p1, p1, 0x1

    int-to-char p1, p1

    iput-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    .line 3498
    :cond_9
    iget-char p1, p0, LRunLoop/CRun;->rh3Scrolling:C

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_a

    .line 3499
    iget-object p1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p2, p1, LApplication/CRunApp;->nWindowUpdate:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, LApplication/CRunApp;->nWindowUpdate:I

    :cond_a
    return-void
.end method

.method public setFrameRate(I)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v0, 0x3e8

    if-gt p1, v0, :cond_1

    .line 7157
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    .line 7158
    :goto_0
    iget-object v1, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v1, :cond_0

    .line 7160
    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    goto :goto_0

    .line 7164
    :cond_0
    iput p1, v0, LApplication/CRunApp;->gaFrameRate:I

    .line 7167
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget v3, p0, LRunLoop/CRun;->rhVBLOld:I

    int-to-double v3, v3

    const-wide v5, 0x408f400000000000L    # 1000.0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    iget v5, v0, LApplication/CRunApp;->gaFrameRate:I

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    double-to-int v3, v3

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, v0, LApplication/CRunApp;->refTime:J

    .line 7169
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->setFrameRate(I)V

    :cond_1
    return-void
.end method

.method public transitionDrawFrame()V
    .locals 1

    .line 3043
    iget-char v0, p0, LRunLoop/CRun;->rh3Scrolling:C

    or-int/lit8 v0, v0, 0x2

    int-to-char v0, v0

    iput-char v0, p0, LRunLoop/CRun;->rh3Scrolling:C

    .line 3044
    invoke-virtual {p0}, LRunLoop/CRun;->screen_Update()V

    return-void
.end method

.method public txtDisplay(LEvents/CEvent;SI)I
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pe",
            "oi",
            "txtNumber"
        }
    .end annotation

    move-object v9, p0

    move-object v0, p1

    move/from16 v10, p3

    .line 6743
    iget-object v0, v0, LEvents/CEvent;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_CREATE;

    .line 6744
    new-instance v2, LParams/CPositionInfo;

    invoke-direct {v2}, LParams/CPositionInfo;-><init>()V

    const/16 v3, 0x10

    .line 6745
    invoke-virtual {v0, p0, v3, v2}, LParams/PARAM_CREATE;->read_Position(LRunLoop/CRun;ILParams/CPositionInfo;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 6749
    iget-object v0, v9, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    .line 6750
    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v4, v3, :cond_4

    aget-object v7, v0, v4

    if-nez v7, :cond_0

    move v11, p2

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 6755
    iget-short v8, v7, LObjects/CObject;->hoType:S

    const/4 v11, 0x3

    if-ne v8, v11, :cond_1

    iget-short v8, v7, LObjects/CObject;->hoOi:S

    move v11, p2

    if-ne v8, v11, :cond_2

    iget v8, v7, LObjects/CObject;->hoX:I

    iget v12, v2, LParams/CPositionInfo;->x:I

    if-ne v8, v12, :cond_2

    iget v8, v7, LObjects/CObject;->hoY:I

    iget v12, v2, LParams/CPositionInfo;->y:I

    if-ne v8, v12, :cond_2

    .line 6758
    iget-object v0, v7, LObjects/CObject;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->obShow()V

    .line 6759
    iget-short v0, v7, LObjects/CObject;->hoFlags:S

    and-int/lit16 v0, v0, -0x2001

    int-to-short v0, v0

    iput-short v0, v7, LObjects/CObject;->hoFlags:S

    .line 6760
    move-object v0, v7

    check-cast v0, LObjects/CText;

    const/4 v2, -0x2

    .line 6761
    iput v2, v0, LObjects/CText;->rsMini:I

    .line 6762
    invoke-virtual {v0, v10}, LObjects/CText;->txtChange(I)Z

    .line 6763
    iget-object v0, v7, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v6, v0, LObjects/CRCom;->rcChanged:Z

    .line 6764
    invoke-virtual {v7}, LObjects/CObject;->display()V

    .line 6765
    iget-object v0, v7, LObjects/CObject;->ros:LSprites/CRSpr;

    iput v1, v0, LSprites/CRSpr;->rsFlash:I

    .line 6766
    iget-object v0, v7, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short v1, v0, LSprites/CRSpr;->rsFlags:S

    or-int/lit8 v1, v1, 0x20

    int-to-short v1, v1

    iput-short v1, v0, LSprites/CRSpr;->rsFlags:S

    .line 6767
    iget-short v0, v7, LObjects/CObject;->hoNumber:S

    return v0

    :cond_1
    move v11, p2

    .line 6769
    :cond_2
    iget v7, v9, LRunLoop/CRun;->rhNObjects:I

    if-lt v5, v7, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    move v11, p2

    :goto_2
    const/4 v1, -0x1

    .line 6773
    iget v3, v2, LParams/CPositionInfo;->x:I

    iget v4, v2, LParams/CPositionInfo;->y:I

    const/4 v5, 0x0

    const/4 v7, 0x0

    iget-object v0, v9, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    add-int/lit8 v8, v0, -0x1

    const/4 v12, -0x1

    move-object v0, p0

    move v2, p2

    move v6, v7

    move v7, v8

    move v8, v12

    invoke-virtual/range {v0 .. v8}, LRunLoop/CRun;->f_CreateObject(SSIIISII)I

    move-result v0

    if-ltz v0, :cond_5

    .line 6777
    iget-object v1, v9, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v1, v1, v0

    check-cast v1, LObjects/CText;

    invoke-virtual {v1, v10}, LObjects/CText;->txtChange(I)Z

    return v0

    :cond_5
    const/4 v0, -0x1

    return v0
.end method

.method public txtDoDisplay(LEvents/CEvent;I)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pe",
            "txtNumber"
        }
    .end annotation

    .line 6787
    iget-short v0, p1, LEvents/CEvent;->evtOiList:S

    if-ltz v0, :cond_0

    .line 6789
    iget-short v0, p1, LEvents/CEvent;->evtOi:S

    invoke-virtual {p0, p1, v0, p2}, LRunLoop/CRun;->txtDisplay(LEvents/CEvent;SI)I

    move-result p1

    return p1

    .line 6793
    :cond_0
    iget-short v0, p1, LEvents/CEvent;->evtOiList:S

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v1

    .line 6797
    :cond_1
    iget-short v0, p1, LEvents/CEvent;->evtOiList:S

    and-int/lit16 v0, v0, 0x7fff

    .line 6798
    iget-object v2, p0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v2, v2, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    aget-object v0, v2, v0

    const/4 v2, 0x0

    .line 6800
    :goto_0
    iget-object v3, v0, LEvents/CQualToOiList;->qoiList:[S

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 6802
    iget-object v3, v0, LEvents/CQualToOiList;->qoiList:[S

    aget-short v3, v3, v2

    invoke-virtual {p0, p1, v3, p2}, LRunLoop/CRun;->txtDisplay(LEvents/CEvent;SI)I

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_2
    return v1
.end method

.method public updateBckgEffectTexture()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2079
    :goto_0
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->nLayers:I

    if-ge v1, v2, :cond_2

    .line 2081
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v2, v2, v1

    .line 2082
    iget v3, v2, LFrame/CLayer;->nBkdLOs:I

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_1

    .line 2085
    iget-object v5, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v5, v5, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v6, v2, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v6, v4

    int-to-short v6, v6

    invoke-virtual {v5, v6}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v5

    .line 2086
    iget-object v6, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v5, v5, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v6, v5}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2087
    iget-object v6, v5, LOI/COI;->oiOC:LOI/COC;

    if-eqz v6, :cond_0

    iget-object v6, v5, LOI/COI;->oiOC:LOI/COC;

    iget-object v6, v6, LOI/COC;->ocEffect:LObjects/CEffectEx;

    if-eqz v6, :cond_0

    .line 2089
    iget-object v6, v5, LOI/COI;->oiOC:LOI/COC;

    iget-object v6, v6, LOI/COC;->ocEffect:LObjects/CEffectEx;

    invoke-virtual {v6}, LObjects/CEffectEx;->updateParamTexture()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 2090
    iget-object v5, v5, LOI/COI;->oiOC:LOI/COC;

    iget-object v5, v5, LOI/COC;->ocEffect:LObjects/CEffectEx;

    invoke-virtual {v5}, LObjects/CEffectEx;->refreshParamSurface()Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public updateFrameDimensions(II)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    if-lez p1, :cond_1

    .line 5015
    iput p1, p0, LRunLoop/CRun;->rhLevelSx:I

    .line 5016
    iput p1, p0, LRunLoop/CRun;->rh3WindowSx:I

    add-int/lit16 v0, p1, 0x1e0

    .line 5017
    iput v0, p0, LRunLoop/CRun;->rh3XMaximumKill:I

    .line 5019
    iget v1, p0, LRunLoop/CRun;->rhWindowX:I

    add-int/lit8 v2, p1, 0x40

    add-int/2addr v1, v2

    if-le v1, p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 5025
    :goto_0
    iput v0, p0, LRunLoop/CRun;->rh3XMaximum:I

    :cond_1
    if-lez p2, :cond_3

    .line 5029
    iput p2, p0, LRunLoop/CRun;->rhLevelSy:I

    .line 5030
    iput p2, p0, LRunLoop/CRun;->rh3WindowSy:I

    add-int/lit16 p1, p2, 0x12c

    .line 5031
    iput p1, p0, LRunLoop/CRun;->rh3YMaximumKill:I

    .line 5033
    iget v0, p0, LRunLoop/CRun;->rhWindowY:I

    add-int/lit8 v1, p2, 0x10

    add-int/2addr v0, v1

    if-le v0, p2, :cond_2

    goto :goto_1

    :cond_2
    move p1, v0

    .line 5039
    :goto_1
    iput p1, p0, LRunLoop/CRun;->rh3YMaximum:I

    :cond_3
    return-void
.end method

.method public updateScrollLevelPos()V
    .locals 9

    .line 2973
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    const/high16 v1, 0x3f800000    # 1.0f

    if-lez v0, :cond_0

    .line 2975
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 2976
    iget v1, v0, LFrame/CLayer;->xCoef:F

    .line 2977
    iget v0, v0, LFrame/CLayer;->yCoef:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2980
    :goto_0
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v2, v2, LApplication/CRunFrame;->leLastScrlX:I

    .line 2981
    iget v3, p0, LRunLoop/CRun;->rh3DisplayX:I

    float-to-double v4, v1

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v8, v4, v6

    if-eqz v8, :cond_1

    int-to-float v2, v2

    mul-float v2, v2, v1

    float-to-int v2, v2

    int-to-float v4, v3

    mul-float v4, v4, v1

    float-to-int v1, v4

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    if-ge v1, v2, :cond_2

    .line 2993
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v3, v1, LApplication/CRunFrame;->leLastScrlX:I

    goto :goto_2

    :cond_2
    sub-int/2addr v1, v2

    if-eqz v1, :cond_3

    .line 3001
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v3, v1, LApplication/CRunFrame;->leLastScrlX:I

    .line 3005
    :cond_3
    :goto_2
    iget-object v1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, v1, LApplication/CRunFrame;->leLastScrlY:I

    .line 3006
    iget v2, p0, LRunLoop/CRun;->rh3DisplayY:I

    float-to-double v3, v0

    cmpl-double v5, v3, v6

    if-eqz v5, :cond_4

    int-to-float v1, v1

    mul-float v1, v1, v0

    float-to-int v1, v1

    int-to-float v3, v2

    mul-float v3, v3, v0

    float-to-int v0, v3

    goto :goto_3

    :cond_4
    move v0, v2

    :goto_3
    if-ge v0, v1, :cond_5

    .line 3019
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v2, v0, LApplication/CRunFrame;->leLastScrlY:I

    goto :goto_4

    :cond_5
    sub-int/2addr v0, v1

    if-eqz v0, :cond_6

    .line 3028
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v2, v0, LApplication/CRunFrame;->leLastScrlY:I

    .line 3033
    :cond_6
    :goto_4
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, p0, LRunLoop/CRun;->rh3DisplayX:I

    iput v1, v0, LApplication/CRunFrame;->leX:I

    .line 3034
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v1, p0, LRunLoop/CRun;->rh3DisplayY:I

    iput v1, v0, LApplication/CRunFrame;->leY:I

    .line 3038
    iget-object v0, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v0}, LApplication/CRunApp;->updateWindowPos()V

    return-void
.end method

.method public update_PlayerObjects(ISI)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "joueur",
            "type",
            "value"
        }
    .end annotation

    const/4 v0, 0x1

    add-int/2addr p1, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 6563
    :goto_0
    iget v3, p0, LRunLoop/CRun;->rhNObjects:I

    if-ge v1, v3, :cond_5

    .line 6565
    :goto_1
    iget-object v3, p0, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v4, v3, v2

    if-nez v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 6569
    :cond_0
    aget-object v3, v3, v2

    .line 6570
    iget-short v4, v3, LObjects/CObject;->hoType:S

    if-ne v4, p2, :cond_4

    const/4 v4, 0x5

    if-eq p2, v4, :cond_2

    const/4 v4, 0x6

    if-eq p2, v4, :cond_1

    goto :goto_2

    .line 6582
    :cond_1
    move-object v4, v3

    check-cast v4, LObjects/CLives;

    .line 6583
    iget-short v5, v4, LObjects/CLives;->rsPlayer:S

    if-ne v5, p1, :cond_3

    .line 6585
    iget-object v4, v4, LObjects/CLives;->rsValue:LExpressions/CValue;

    invoke-virtual {v4, p3}, LExpressions/CValue;->forceInt(I)V

    goto :goto_2

    .line 6575
    :cond_2
    move-object v4, v3

    check-cast v4, LObjects/CScore;

    .line 6576
    iget-short v5, v4, LObjects/CScore;->rsPlayer:S

    if-ne v5, p1, :cond_3

    .line 6578
    iget-object v4, v4, LObjects/CScore;->rsValue:LExpressions/CValue;

    invoke-virtual {v4, p3}, LExpressions/CValue;->forceInt(I)V

    .line 6589
    :cond_3
    :goto_2
    iget-object v4, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, v4, LObjects/CRCom;->rcChanged:Z

    .line 6590
    invoke-virtual {v3}, LObjects/CObject;->modif()V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public y_GetLadderAt(III)LServices/CRect;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "x",
            "y"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 3586
    iget-object p1, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget p1, p1, LApplication/CRunFrame;->nLayers:I

    move v1, p1

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, p1, 0x1

    :goto_0
    if-ge p1, v1, :cond_3

    .line 3596
    iget-object v2, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v2, v2, p1

    .line 3598
    iget-object v3, v2, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    if-eqz v3, :cond_2

    .line 3602
    iget-object v3, v2, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_2

    .line 3605
    iget-object v5, v2, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LServices/CRect;

    .line 3606
    iget v6, v5, LServices/CRect;->left:I

    if-lt p2, v6, :cond_1

    .line 3608
    iget v6, v5, LServices/CRect;->top:I

    if-lt p3, v6, :cond_1

    .line 3610
    iget v6, v5, LServices/CRect;->right:I

    if-ge p2, v6, :cond_1

    .line 3612
    iget v6, v5, LServices/CRect;->bottom:I

    if-ge p3, v6, :cond_1

    return-object v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public y_GetLadderAt_Absolute(III)LServices/CRect;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "x",
            "y"
        }
    .end annotation

    .line 3627
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leX:I

    sub-int/2addr p2, v0

    .line 3628
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->leY:I

    sub-int/2addr p3, v0

    .line 3630
    invoke-virtual {p0, p1, p2, p3}, LRunLoop/CRun;->y_GetLadderAt(III)LServices/CRect;

    move-result-object p1

    return-object p1
.end method

.method public y_InitLevel()V
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 710
    invoke-virtual {p0, v0, v1}, LRunLoop/CRun;->resetFrameLayers(IZ)V

    return-void
.end method

.method public y_KillLevel(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bLeaveSamples"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 984
    invoke-virtual {p0, v0, v1}, LRunLoop/CRun;->resetFrameLayers(IZ)V

    if-nez p1, :cond_0

    .line 989
    iget-object p1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short p1, p1, LApplication/CRunApp;->gaNewFlags:S

    and-int/lit8 p1, p1, 0x1

    if-nez p1, :cond_0

    .line 991
    iget-object p1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    invoke-virtual {p1}, LApplication/CSoundPlayer;->stopAllSounds()V

    .line 992
    iget-object p1, p0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->musicPlayer:LApplication/CMusicPlayer;

    invoke-virtual {p1}, LApplication/CMusicPlayer;->stopAllMusics()V

    :cond_0
    return-void
.end method

.method public y_Ladder_Add(IIIII)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 3530
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-ge p1, v0, :cond_1

    .line 3532
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, v0, p1

    .line 3534
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 3535
    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LServices/CRect;->left:I

    .line 3536
    invoke-static {p3, p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LServices/CRect;->top:I

    .line 3537
    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, v0, LServices/CRect;->right:I

    .line 3538
    invoke-static {p3, p5}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, v0, LServices/CRect;->bottom:I

    .line 3540
    iget-object p2, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    if-nez p2, :cond_0

    .line 3542
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    .line 3544
    :cond_0
    iget-object p1, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public y_Ladder_Reset(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "nLayer"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 3520
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-ge p1, v0, :cond_0

    .line 3522
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    .line 3523
    iput-object v0, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    :cond_0
    return-void
.end method

.method public y_Ladder_Sub(IIIII)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nLayer",
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 3551
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v0, v0, LApplication/CRunFrame;->nLayers:I

    if-ge p1, v0, :cond_1

    .line 3553
    iget-object v0, p0, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v0, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p1, v0, p1

    .line 3554
    iget-object v0, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 3556
    new-instance v0, LServices/CRect;

    invoke-direct {v0}, LServices/CRect;-><init>()V

    .line 3557
    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LServices/CRect;->left:I

    .line 3558
    invoke-static {p3, p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, LServices/CRect;->top:I

    .line 3559
    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, v0, LServices/CRect;->right:I

    .line 3560
    invoke-static {p3, p5}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, v0, LServices/CRect;->bottom:I

    .line 3564
    iget-object p2, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_1

    .line 3567
    iget-object p4, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, LServices/CRect;

    .line 3568
    invoke-virtual {p4, v0}, LServices/CRect;->intersectRect(LServices/CRect;)Z

    move-result p4

    const/4 p5, 0x1

    if-ne p4, p5, :cond_0

    .line 3570
    iget-object p2, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 3571
    iget-object p2, p1, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p3, p3, -0x1

    :cond_0
    add-int/2addr p3, p5

    goto :goto_0

    :cond_1
    return-void
.end method
