.class public LMovements/CMovePath;
.super LMovements/CMove;
.source "CMovePath.java"


# instance fields
.field public MT_Calculs:I

.field public MT_Cosinus:I

.field public MT_Direction:Z

.field MT_FlagBranch:Z

.field public MT_GotoNode:Ljava/lang/String;

.field public MT_Longueur:I

.field public MT_MoveNumber:I

.field public MT_Movement:LMovements/CMoveDefPath;

.field public MT_Pause:I

.field public MT_Sinus:I

.field public MT_Speed:I

.field public MT_XDest:I

.field public MT_XOrigin:I

.field public MT_XStart:I

.field public MT_YDest:I

.field public MT_YOrigin:I

.field public MT_YStart:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 47
    iput-boolean v0, p0, LMovements/CMovePath;->MT_FlagBranch:Z

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 0

    return-void
.end method

.method freeMTNode()V
    .locals 1

    const/4 v0, 0x0

    .line 504
    iput-object v0, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    return-void
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ho",
            "mvPtr"
        }
    .end annotation

    .line 56
    iput-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    .line 58
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefPath;

    .line 60
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iput v0, p0, LMovements/CMovePath;->MT_XStart:I

    .line 61
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iput v0, p0, LMovements/CMovePath;->MT_YStart:I

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 64
    iput v0, p0, LMovements/CMovePath;->MT_Pause:I

    .line 65
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput v0, v1, LObjects/CObject;->hoMark1:I

    .line 67
    iput-object p1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    .line 68
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefPath;->mtMinSpeed:S

    iput v2, v1, LObjects/CRCom;->rcMinSpeed:I

    .line 69
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p1, p1, LMovements/CMoveDefPath;->mtMaxSpeed:S

    iput p1, v1, LObjects/CRCom;->rcMaxSpeed:I

    .line 70
    iput v0, p0, LMovements/CMovePath;->MT_Calculs:I

    const/4 p1, 0x0

    .line 71
    iput-object p1, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    .line 72
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtGoAvant(I)V

    .line 73
    invoke-virtual {p0, p2}, LMovements/CMovePath;->moveAtStart(LMovements/CMoveDef;)V

    .line 74
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p2, p0, LMovements/CMovePath;->MT_Speed:I

    iput p2, p1, LObjects/CRCom;->rcSpeed:I

    .line 75
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    .line 77
    iget-object p1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-short p1, p1, LMovements/CMoveDefPath;->mtNumber:S

    if-nez p1, :cond_0

    .line 79
    invoke-virtual {p0}, LMovements/CMovePath;->stop()V

    :cond_0
    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()V
    .locals 7

    .line 92
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CObject;->hoMark1:I

    .line 96
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v2, 0x1

    iput v2, v0, LObjects/CRCom;->rcAnim:I

    .line 97
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 102
    :cond_0
    iget v0, p0, LMovements/CMovePath;->MT_Speed:I

    if-nez v0, :cond_3

    .line 104
    iget v0, p0, LMovements/CMovePath;->MT_Pause:I

    if-nez v0, :cond_1

    .line 107
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 108
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    return-void

    .line 111
    :cond_1
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhTimerDelta:I

    sub-int/2addr v0, v3

    if-lez v0, :cond_2

    .line 115
    iput v0, p0, LMovements/CMovePath;->MT_Pause:I

    .line 116
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 117
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    return-void

    .line 120
    :cond_2
    iput v1, p0, LMovements/CMovePath;->MT_Pause:I

    .line 122
    iget v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, LMovements/CMovePath;->MT_Speed:I

    .line 123
    iput v1, p0, LMovements/CMovePath;->rmStopSpeed:I

    .line 125
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, p0, LMovements/CMovePath;->MT_Speed:I

    iput v3, v0, LObjects/CRCom;->rcSpeed:I

    :cond_3
    const/16 v0, 0x100

    .line 131
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v3, v3, LApplication/CRunFrame;->leFlags:I

    const v4, 0x8000

    and-int/2addr v3, v4

    if-eqz v3, :cond_4

    const-wide/high16 v3, 0x4070000000000000L    # 256.0

    .line 133
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v5, v0, LRunLoop/CRun;->rh4MvtTimerCoef:D

    mul-double v5, v5, v3

    double-to-int v0, v5

    .line 140
    :cond_4
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    int-to-short v4, v0

    iput-short v4, v3, LRunLoop/CRun;->rhMT_VBLCount:S

    .line 145
    :cond_5
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    int-to-short v4, v0

    iput-short v4, v3, LRunLoop/CRun;->rhMT_VBLStep:S

    .line 146
    iget v3, p0, LMovements/CMovePath;->MT_Speed:I

    mul-int v0, v0, v3

    shl-int/lit8 v0, v0, 0x5

    const/high16 v4, 0x80000

    if-gt v0, v4, :cond_6

    const v3, 0x7fffff

    and-int/2addr v0, v3

    .line 151
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iput v0, v3, LRunLoop/CRun;->rhMT_MoveStep:I

    goto :goto_0

    :cond_6
    const/16 v0, 0x4000

    .line 156
    div-int/2addr v0, v3

    .line 157
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    int-to-short v5, v0

    iput-short v5, v3, LRunLoop/CRun;->rhMT_VBLStep:S

    .line 158
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iput v4, v3, LRunLoop/CRun;->rhMT_MoveStep:I

    .line 163
    :goto_0
    iput-boolean v1, p0, LMovements/CMovePath;->MT_FlagBranch:Z

    .line 164
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhMT_MoveStep:I

    invoke-virtual {p0, v3}, LMovements/CMovePath;->mtMove(I)Z

    move-result v3

    if-ne v3, v2, :cond_7

    .line 165
    iget-boolean v3, p0, LMovements/CMovePath;->MT_FlagBranch:Z

    if-nez v3, :cond_7

    goto :goto_1

    .line 170
    :cond_7
    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v3, v3, LRunLoop/CRun;->rhMT_VBLCount:S

    iget-object v4, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v4, v4, LRunLoop/CRun;->rhMT_VBLStep:S

    if-ne v3, v4, :cond_8

    :goto_1
    const/4 v3, 0x1

    goto :goto_2

    .line 175
    :cond_8
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    iget-object v3, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v3, v3, LRunLoop/CRun;->rhMT_VBLStep:S

    if-le v0, v3, :cond_9

    .line 177
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v3, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    iget-object v4, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v4, v4, LRunLoop/CRun;->rhMT_VBLStep:S

    sub-int/2addr v3, v4

    int-to-short v3, v3

    iput-short v3, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    .line 178
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    const/4 v3, 0x0

    goto :goto_2

    .line 181
    :cond_9
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v0, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    iget v3, p0, LMovements/CMovePath;->MT_Speed:I

    mul-int v0, v0, v3

    shl-int/lit8 v0, v0, 0x5

    .line 183
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtMove(I)Z

    goto :goto_1

    :goto_2
    if-eqz v3, :cond_5

    return-void
.end method

.method public mtBranchNode(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pName"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 466
    :goto_0
    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-short v2, v2, LMovements/CMoveDefPath;->mtNumber:S

    if-ge v1, v2, :cond_3

    .line 468
    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v2, v2, v1

    iget-object v2, v2, LMovements/CPathStep;->mdName:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 470
    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v2, v2, v1

    iget-object v2, v2, LMovements/CPathStep;->mdName:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_2

    .line 472
    iget-boolean p1, p0, LMovements/CMovePath;->MT_Direction:Z

    if-nez p1, :cond_0

    .line 475
    invoke-virtual {p0, v1}, LMovements/CMovePath;->mtGoAvant(I)V

    .line 476
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLoopCount:I

    iput v2, p1, LObjects/CObject;->hoMark1:I

    .line 477
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v2, v1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    iput-object v1, p1, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 478
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoMark2:I

    .line 479
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    goto :goto_1

    :cond_0
    if-lez v1, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 486
    invoke-virtual {p0, v1}, LMovements/CMovePath;->mtGoArriere(I)V

    .line 487
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLoopCount:I

    iput v2, p1, LObjects/CObject;->hoMark1:I

    .line 488
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v2, v1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    iput-object v1, p1, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 489
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoMark2:I

    .line 490
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 493
    :cond_1
    :goto_1
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method mtBranche()V
    .locals 2

    .line 397
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    iget v1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    aget-object v0, v0, v1

    iget-short v0, v0, LMovements/CPathStep;->mdLength:S

    iput v0, p0, LMovements/CMovePath;->MT_Longueur:I

    .line 398
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    iget v1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    aget-object v0, v0, v1

    iget-byte v0, v0, LMovements/CPathStep;->mdSpeed:B

    .line 401
    iget v1, p0, LMovements/CMovePath;->MT_Pause:I

    if-eqz v1, :cond_0

    mul-int/lit8 v1, v1, 0x14

    .line 404
    iput v1, p0, LMovements/CMovePath;->MT_Pause:I

    const v1, 0x8000

    or-int/2addr v0, v1

    .line 406
    iput v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    .line 408
    :cond_0
    iget v1, p0, LMovements/CMovePath;->rmStopSpeed:I

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    .line 412
    :cond_1
    iget v1, p0, LMovements/CMovePath;->MT_Speed:I

    if-ne v0, v1, :cond_2

    if-eqz v0, :cond_3

    :cond_2
    and-int/lit16 v0, v0, 0xff

    .line 414
    iput v0, p0, LMovements/CMovePath;->MT_Speed:I

    .line 415
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 416
    iput-boolean v1, p0, LMovements/CMovePath;->MT_FlagBranch:Z

    .line 418
    :cond_3
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, p0, LMovements/CMovePath;->MT_Speed:I

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    return-void
.end method

.method mtGoArriere(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "number"
        }
    .end annotation

    .line 373
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    .line 375
    invoke-virtual {p0}, LMovements/CMovePath;->stop()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 378
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 379
    iput p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    .line 380
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-short v0, v0, LMovements/CPathStep;->mdCosinus:S

    neg-int v0, v0

    iput v0, p0, LMovements/CMovePath;->MT_Cosinus:I

    .line 381
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-short v0, v0, LMovements/CPathStep;->mdSinus:S

    neg-int v0, v0

    iput v0, p0, LMovements/CMovePath;->MT_Sinus:I

    .line 382
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iput v0, p0, LMovements/CMovePath;->MT_XOrigin:I

    .line 383
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iput v0, p0, LMovements/CMovePath;->MT_YOrigin:I

    .line 384
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-short v1, v1, LMovements/CPathStep;->mdDx:S

    sub-int/2addr v0, v1

    iput v0, p0, LMovements/CMovePath;->MT_XDest:I

    .line 385
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-short v1, v1, LMovements/CPathStep;->mdDy:S

    sub-int/2addr v0, v1

    iput v0, p0, LMovements/CMovePath;->MT_YDest:I

    .line 386
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object p1, v0, p1

    iget-byte p1, p1, LMovements/CPathStep;->mdDir:B

    add-int/lit8 p1, p1, 0x10

    and-int/lit8 p1, p1, 0x1f

    .line 389
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcDir:I

    .line 390
    invoke-virtual {p0}, LMovements/CMovePath;->mtBranche()V

    :goto_0
    return-void
.end method

.method mtGoAvant(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "number"
        }
    .end annotation

    .line 350
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    .line 352
    invoke-virtual {p0}, LMovements/CMovePath;->stop()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 355
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 356
    iput p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    .line 357
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-short v0, v0, LMovements/CPathStep;->mdPause:S

    iput v0, p0, LMovements/CMovePath;->MT_Pause:I

    .line 358
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-short v0, v0, LMovements/CPathStep;->mdCosinus:S

    iput v0, p0, LMovements/CMovePath;->MT_Cosinus:I

    .line 359
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-short v0, v0, LMovements/CPathStep;->mdSinus:S

    iput v0, p0, LMovements/CMovePath;->MT_Sinus:I

    .line 360
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iput v0, p0, LMovements/CMovePath;->MT_XOrigin:I

    .line 361
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iput v0, p0, LMovements/CMovePath;->MT_YOrigin:I

    .line 362
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-short v1, v1, LMovements/CPathStep;->mdDx:S

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMovePath;->MT_XDest:I

    .line 363
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-short v1, v1, LMovements/CPathStep;->mdDy:S

    add-int/2addr v0, v1

    iput v0, p0, LMovements/CMovePath;->MT_YDest:I

    .line 364
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object p1, v1, p1

    iget-byte p1, p1, LMovements/CPathStep;->mdDir:B

    iput p1, v0, LObjects/CRCom;->rcDir:I

    .line 365
    invoke-virtual {p0}, LMovements/CMovePath;->mtBranche()V

    :goto_0
    return-void
.end method

.method public mtGotoNode(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pName"
        }
    .end annotation

    const/4 v0, 0x0

    .line 511
    :goto_0
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-short v1, v1, LMovements/CMoveDefPath;->mtNumber:S

    if-ge v0, v1, :cond_d

    .line 513
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, v0

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    if-eqz v1, :cond_c

    .line 515
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, v0

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_c

    .line 517
    iget v1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    if-ne v0, v1, :cond_0

    .line 519
    iget v1, p0, LMovements/CMovePath;->MT_Calculs:I

    if-nez v1, :cond_0

    return-void

    .line 523
    :cond_0
    invoke-virtual {p0}, LMovements/CMovePath;->freeMTNode()V

    .line 524
    iput-object p1, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    .line 526
    iget-boolean p1, p0, LMovements/CMovePath;->MT_Direction:Z

    const v1, 0x8000

    if-nez p1, :cond_6

    .line 528
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    if-le v0, p1, :cond_3

    .line 531
    iget p1, p0, LMovements/CMovePath;->MT_Speed:I

    if-eqz p1, :cond_1

    return-void

    .line 533
    :cond_1
    iget p1, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_2

    .line 534
    invoke-virtual {p0}, LMovements/CMovePath;->start()V

    goto :goto_1

    .line 536
    :cond_2
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoAvant(I)V

    :goto_1
    return-void

    .line 541
    :cond_3
    iget p1, p0, LMovements/CMovePath;->MT_Speed:I

    if-eqz p1, :cond_4

    .line 543
    invoke-virtual {p0}, LMovements/CMovePath;->reverse()V

    return-void

    .line 546
    :cond_4
    iget p1, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_5

    .line 548
    invoke-virtual {p0}, LMovements/CMovePath;->start()V

    .line 549
    invoke-virtual {p0}, LMovements/CMovePath;->reverse()V

    goto :goto_2

    .line 552
    :cond_5
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoArriere(I)V

    :goto_2
    return-void

    .line 558
    :cond_6
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    if-gt v0, p1, :cond_9

    .line 561
    iget p1, p0, LMovements/CMovePath;->MT_Speed:I

    if-eqz p1, :cond_7

    return-void

    .line 563
    :cond_7
    iget p1, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_8

    .line 564
    invoke-virtual {p0}, LMovements/CMovePath;->start()V

    goto :goto_3

    .line 567
    :cond_8
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoArriere(I)V

    :goto_3
    return-void

    .line 573
    :cond_9
    iget p1, p0, LMovements/CMovePath;->MT_Speed:I

    if-eqz p1, :cond_a

    .line 575
    invoke-virtual {p0}, LMovements/CMovePath;->reverse()V

    return-void

    .line 578
    :cond_a
    iget p1, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_b

    .line 580
    invoke-virtual {p0}, LMovements/CMovePath;->start()V

    .line 581
    invoke-virtual {p0}, LMovements/CMovePath;->reverse()V

    goto :goto_4

    .line 583
    :cond_b
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoAvant(I)V

    :goto_4
    return-void

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method mtMessages()V
    .locals 6

    .line 426
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoMark1:I

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhLoopCount:I

    const/4 v2, 0x0

    const v3, 0xffff

    if-ne v0, v1, :cond_0

    .line 428
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v2, v0, LEvents/CEventProgram;->rhCurParam0:I

    .line 429
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    const/high16 v4, -0x140000

    iget-object v5, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-short v5, v5, LObjects/CObject;->hoType:S

    and-int/2addr v5, v3

    or-int/2addr v4, v5

    invoke-virtual {v0, v1, v4}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 430
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    const/high16 v4, -0x230000

    iget-object v5, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-short v5, v5, LObjects/CObject;->hoType:S

    and-int/2addr v5, v3

    or-int/2addr v4, v5

    invoke-virtual {v0, v1, v4}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    .line 432
    :cond_0
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoMark2:I

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhLoopCount:I

    if-ne v0, v1, :cond_1

    .line 434
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iput v2, v0, LEvents/CEventProgram;->rhCurParam0:I

    .line 435
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    const/high16 v2, -0x150000

    iget-object v4, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-short v4, v4, LObjects/CObject;->hoType:S

    and-int/2addr v3, v4

    or-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    :cond_1
    return-void
.end method

.method mtMove(I)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "step"
        }
    .end annotation

    .line 196
    iget v0, p0, LMovements/CMovePath;->MT_Calculs:I

    add-int/2addr p1, v0

    shr-int/lit8 v0, p1, 0x10

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 199
    iget v2, p0, LMovements/CMovePath;->MT_Longueur:I

    const/4 v3, 0x1

    if-ge v0, v2, :cond_0

    .line 201
    iput p1, p0, LMovements/CMovePath;->MT_Calculs:I

    .line 202
    iget p1, p0, LMovements/CMovePath;->MT_Cosinus:I

    mul-int p1, p1, v0

    div-int/lit16 p1, p1, 0x4000

    iget v1, p0, LMovements/CMovePath;->MT_XOrigin:I

    add-int/2addr p1, v1

    .line 203
    iget v1, p0, LMovements/CMovePath;->MT_Sinus:I

    mul-int v0, v0, v1

    div-int/lit16 v0, v0, 0x4000

    iget v1, p0, LMovements/CMovePath;->MT_YOrigin:I

    add-int/2addr v0, v1

    .line 205
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput p1, v1, LObjects/CObject;->hoX:I

    .line 206
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoY:I

    .line 207
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v3, p1, LObjects/CRCom;->rcChanged:Z

    .line 208
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    .line 209
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    :cond_0
    sub-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x10

    and-int/2addr p1, v1

    or-int/2addr p1, v0

    .line 216
    iget v0, p0, LMovements/CMovePath;->MT_Speed:I

    if-eqz v0, :cond_1

    .line 217
    div-int/2addr p1, v0

    :cond_1
    shr-int/lit8 p1, p1, 0x5

    .line 219
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v2, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    and-int/2addr p1, v1

    int-to-short p1, p1

    add-int/2addr v2, p1

    int-to-short p1, v2

    iput-short p1, v0, LRunLoop/CRun;->rhMT_VBLCount:S

    .line 221
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, p0, LMovements/CMovePath;->MT_XDest:I

    iput v0, p1, LObjects/CObject;->hoX:I

    .line 222
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, p0, LMovements/CMovePath;->MT_YDest:I

    iput v0, p1, LObjects/CObject;->hoY:I

    .line 223
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v3, p1, LObjects/CRCom;->rcChanged:Z

    .line 224
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    .line 225
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    if-eqz p1, :cond_2

    return v3

    .line 230
    :cond_2
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iput v0, p1, LObjects/CObject;->hoMark1:I

    .line 231
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    const/4 v0, 0x0

    iput-object v0, p1, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 234
    iget p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    const/4 v0, 0x0

    .line 235
    iput v0, p0, LMovements/CMovePath;->MT_Calculs:I

    .line 236
    iget-boolean v1, p0, LMovements/CMovePath;->MT_Direction:Z

    if-nez v1, :cond_8

    add-int/2addr p1, v3

    .line 241
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-short v1, v1, LMovements/CMoveDefPath;->mtNumber:S

    if-ge p1, v1, :cond_4

    .line 243
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    iput-object v1, v0, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 247
    iget-object v0, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 249
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v0, v0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v0, v0, p1

    iget-object v0, v0, LMovements/CPathStep;->mdName:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 251
    iget-object v0, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    .line 253
    iput p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    .line 254
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 255
    invoke-virtual {p0}, LMovements/CMovePath;->mtTheEnd()Z

    move-result p1

    return p1

    .line 262
    :cond_3
    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoAvant(I)V

    .line 263
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 264
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 268
    :cond_4
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhLoopCount:I

    iput v2, v1, LObjects/CObject;->hoMark2:I

    .line 269
    iput p1, p0, LMovements/CMovePath;->MT_MoveNumber:I

    .line 270
    iget-boolean v1, p0, LMovements/CMovePath;->MT_Direction:Z

    if-eqz v1, :cond_5

    .line 272
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 273
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 275
    :cond_5
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-byte v1, v1, LMovements/CMoveDefPath;->mtReverse:B

    if-eqz v1, :cond_6

    .line 277
    iput-boolean v3, p0, LMovements/CMovePath;->MT_Direction:Z

    add-int/lit8 p1, p1, -0x1

    .line 279
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    iput-object v1, v0, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 280
    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoArriere(I)V

    .line 281
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 282
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 284
    :cond_6
    invoke-virtual {p0}, LMovements/CMovePath;->mtReposAtEnd()V

    .line 285
    iget-object p1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-byte p1, p1, LMovements/CMoveDefPath;->mtLoop:B

    if-nez p1, :cond_7

    .line 287
    invoke-virtual {p0}, LMovements/CMovePath;->mtTheEnd()Z

    .line 288
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 289
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 292
    :cond_7
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtGoAvant(I)V

    .line 293
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 294
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 302
    :cond_8
    iget-object v1, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 304
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-object v1, v1, LMovements/CPathStep;->mdName:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 306
    iget-object v1, p0, LMovements/CMovePath;->MT_GotoNode:Ljava/lang/String;

    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v2, v2, p1

    iget-object v2, v2, LMovements/CPathStep;->mdName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_9

    .line 308
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 309
    invoke-virtual {p0}, LMovements/CMovePath;->mtTheEnd()Z

    move-result p1

    return p1

    .line 313
    :cond_9
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v2, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v2, v2, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v2, v2, p1

    iget-object v2, v2, LMovements/CPathStep;->mdName:Ljava/lang/String;

    iput-object v2, v1, LObjects/CObject;->hoMT_NodeName:Ljava/lang/String;

    .line 314
    iget-object v1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-object v1, v1, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v1, v1, p1

    iget-short v1, v1, LMovements/CPathStep;->mdPause:S

    iput v1, p0, LMovements/CMovePath;->MT_Pause:I

    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_a

    .line 320
    invoke-virtual {p0, p1}, LMovements/CMovePath;->mtGoArriere(I)V

    .line 321
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 322
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 326
    :cond_a
    invoke-virtual {p0}, LMovements/CMovePath;->mtReposAtEnd()V

    .line 327
    iget-boolean p1, p0, LMovements/CMovePath;->MT_Direction:Z

    if-nez p1, :cond_b

    .line 329
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 330
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 332
    :cond_b
    iget-object p1, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-byte p1, p1, LMovements/CMoveDefPath;->mtLoop:B

    if-nez p1, :cond_c

    .line 334
    invoke-virtual {p0}, LMovements/CMovePath;->mtTheEnd()Z

    .line 335
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 336
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1

    .line 339
    :cond_c
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 340
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtGoAvant(I)V

    .line 341
    invoke-virtual {p0}, LMovements/CMovePath;->mtMessages()V

    .line 342
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-boolean p1, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return p1
.end method

.method mtReposAtEnd()V
    .locals 2

    .line 454
    iget-object v0, p0, LMovements/CMovePath;->MT_Movement:LMovements/CMoveDefPath;

    iget-byte v0, v0, LMovements/CMoveDefPath;->mtRepos:B

    if-eqz v0, :cond_0

    .line 456
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v1, p0, LMovements/CMovePath;->MT_XStart:I

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 457
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v1, p0, LMovements/CMovePath;->MT_YStart:I

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 458
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    :cond_0
    return-void
.end method

.method mtTheEnd()Z
    .locals 2

    const/4 v0, 0x0

    .line 443
    iput v0, p0, LMovements/CMovePath;->MT_Speed:I

    .line 444
    iput v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    .line 445
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return v1
.end method

.method public reverse()V
    .locals 4

    .line 618
    iget v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    if-nez v0, :cond_3

    .line 620
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 621
    iget v0, p0, LMovements/CMovePath;->MT_MoveNumber:I

    .line 622
    iget v2, p0, LMovements/CMovePath;->MT_Calculs:I

    if-nez v2, :cond_2

    .line 626
    iget-boolean v2, p0, LMovements/CMovePath;->MT_Direction:Z

    xor-int/2addr v2, v1

    iput-boolean v2, p0, LMovements/CMovePath;->MT_Direction:Z

    if-eqz v2, :cond_1

    if-nez v0, :cond_0

    xor-int/lit8 v0, v2, 0x1

    .line 631
    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    return-void

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 635
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtGoArriere(I)V

    goto :goto_0

    .line 638
    :cond_1
    invoke-virtual {p0, v0}, LMovements/CMovePath;->mtGoAvant(I)V

    goto :goto_0

    .line 644
    :cond_2
    iget-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, LMovements/CMovePath;->MT_Direction:Z

    .line 645
    iget v0, p0, LMovements/CMovePath;->MT_Cosinus:I

    neg-int v0, v0

    iput v0, p0, LMovements/CMovePath;->MT_Cosinus:I

    .line 646
    iget v0, p0, LMovements/CMovePath;->MT_Sinus:I

    neg-int v0, v0

    iput v0, p0, LMovements/CMovePath;->MT_Sinus:I

    .line 647
    iget v0, p0, LMovements/CMovePath;->MT_XOrigin:I

    .line 648
    iget v1, p0, LMovements/CMovePath;->MT_XDest:I

    .line 649
    iput v1, p0, LMovements/CMovePath;->MT_XOrigin:I

    .line 650
    iput v0, p0, LMovements/CMovePath;->MT_XDest:I

    .line 651
    iget v0, p0, LMovements/CMovePath;->MT_YOrigin:I

    .line 652
    iget v1, p0, LMovements/CMovePath;->MT_YDest:I

    .line 653
    iput v1, p0, LMovements/CMovePath;->MT_YOrigin:I

    .line 654
    iput v0, p0, LMovements/CMovePath;->MT_YDest:I

    .line 655
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v0, LObjects/CRCom;->rcDir:I

    add-int/lit8 v1, v1, 0x10

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 656
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v0, LObjects/CRCom;->rcDir:I

    and-int/lit8 v1, v1, 0x1f

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 657
    iget v0, p0, LMovements/CMovePath;->MT_Calculs:I

    shr-int/lit8 v1, v0, 0x10

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 658
    iget v3, p0, LMovements/CMovePath;->MT_Longueur:I

    sub-int/2addr v3, v1

    shl-int/lit8 v1, v3, 0x10

    and-int/2addr v0, v2

    or-int/2addr v0, v1

    .line 659
    iput v0, p0, LMovements/CMovePath;->MT_Calculs:I

    :cond_3
    :goto_0
    return-void
.end method

.method public setDir(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    return-void
.end method

.method public setMaxSpeed(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 726
    invoke-virtual {p0, p1}, LMovements/CMovePath;->setSpeed(I)V

    return-void
.end method

.method public setSpeed(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/16 v0, 0xfa

    if-le p1, v0, :cond_1

    const/16 p1, 0xfa

    .line 718
    :cond_1
    iput p1, p0, LMovements/CMovePath;->MT_Speed:I

    .line 719
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcSpeed:I

    .line 720
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public setXPosition(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 670
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    .line 671
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput p1, v1, LObjects/CObject;->hoX:I

    .line 673
    iget v1, p0, LMovements/CMovePath;->MT_XOrigin:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 675
    iget v0, p0, LMovements/CMovePath;->MT_XDest:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p1

    .line 676
    iput v0, p0, LMovements/CMovePath;->MT_XDest:I

    .line 678
    iput p1, p0, LMovements/CMovePath;->MT_XOrigin:I

    sub-int/2addr v1, p1

    .line 680
    iget p1, p0, LMovements/CMovePath;->MT_XStart:I

    sub-int/2addr p1, v1

    iput p1, p0, LMovements/CMovePath;->MT_XStart:I

    .line 681
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 682
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 683
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public setYPosition(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 689
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    .line 690
    iget-object v1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iput p1, v1, LObjects/CObject;->hoY:I

    .line 692
    iget v1, p0, LMovements/CMovePath;->MT_YOrigin:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 694
    iget v0, p0, LMovements/CMovePath;->MT_YDest:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p1

    .line 695
    iput v0, p0, LMovements/CMovePath;->MT_YDest:I

    .line 697
    iput p1, p0, LMovements/CMovePath;->MT_YOrigin:I

    sub-int/2addr v1, p1

    .line 699
    iget p1, p0, LMovements/CMovePath;->MT_YStart:I

    sub-int/2addr p1, v1

    iput p1, p0, LMovements/CMovePath;->MT_YStart:I

    .line 700
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 701
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 702
    iget-object p1, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    return-void
.end method

.method public start()V
    .locals 2

    .line 606
    iget v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 608
    iget v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    and-int/lit16 v0, v0, 0x7fff

    iput v0, p0, LMovements/CMovePath;->MT_Speed:I

    const/4 v0, 0x0

    .line 609
    iput v0, p0, LMovements/CMovePath;->MT_Pause:I

    .line 610
    iput v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    .line 611
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 2

    .line 595
    iget v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    if-nez v0, :cond_0

    .line 597
    iget v0, p0, LMovements/CMovePath;->MT_Speed:I

    const v1, 0x8000

    or-int/2addr v0, v1

    iput v0, p0, LMovements/CMovePath;->rmStopSpeed:I

    :cond_0
    const/4 v0, 0x0

    .line 599
    iput v0, p0, LMovements/CMovePath;->MT_Speed:I

    .line 600
    iget-object v0, p0, LMovements/CMovePath;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method
