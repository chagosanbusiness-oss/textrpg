.class public LMovements/CMoveGeneric;
.super LMovements/CMove;
.source "CMoveGeneric.java"


# instance fields
.field public MG_Bounce:I

.field public MG_BounceMu:I

.field public MG_DirMask:I

.field public MG_LastBounce:I

.field public MG_OkDirs:I

.field public MG_Speed:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 3

    .line 205
    iget-short v0, p0, LMovements/CMoveGeneric;->rmCollisionCount:S

    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v1, LRunLoop/CRun;->rh3CollisionCount:S

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 207
    iget-byte v0, p0, LMovements/CMoveGeneric;->rmOpt:B

    and-int/2addr v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, LMovements/CMoveGeneric;->mv_Approach(Z)V

    .line 209
    :cond_1
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iget v1, p0, LMovements/CMoveGeneric;->MG_LastBounce:I

    if-ne v0, v1, :cond_2

    return-void

    .line 211
    :cond_2
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iput v0, p0, LMovements/CMoveGeneric;->MG_LastBounce:I

    .line 212
    iget v0, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    add-int/2addr v0, v2

    iput v0, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    const/16 v1, 0xc

    if-lt v0, v1, :cond_3

    .line 215
    invoke-virtual {p0}, LMovements/CMoveGeneric;->stop()V

    return-void

    .line 218
    :cond_3
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v2, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 219
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v2, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public init(LObjects/CObject;LMovements/CMoveDef;)V
    .locals 2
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

    .line 44
    iput-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    .line 46
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefGeneric;

    .line 48
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CObject;->hoCalculX:I

    .line 49
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iput v1, v0, LObjects/CObject;->hoCalculY:I

    .line 50
    iput v1, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 51
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 52
    iput v1, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    const/4 v0, -0x1

    .line 53
    iput v0, p0, LMovements/CMoveGeneric;->MG_LastBounce:I

    .line 54
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short p2, p2, LMovements/CMoveDef;->mvControl:S

    iput p2, v0, LObjects/CRCom;->rcPlayer:I

    .line 55
    iget-short p2, p1, LMovements/CMoveDefGeneric;->mgAcc:S

    iput p2, p0, LMovements/CMoveGeneric;->rmAcc:I

    .line 56
    iget p2, p0, LMovements/CMoveGeneric;->rmAcc:I

    invoke-virtual {p0, p2}, LMovements/CMoveGeneric;->getAccelerator(I)I

    move-result p2

    iput p2, p0, LMovements/CMoveGeneric;->rmAccValue:I

    .line 57
    iget-short p2, p1, LMovements/CMoveDefGeneric;->mgDec:S

    iput p2, p0, LMovements/CMoveGeneric;->rmDec:I

    .line 58
    iget p2, p0, LMovements/CMoveGeneric;->rmDec:I

    invoke-virtual {p0, p2}, LMovements/CMoveGeneric;->getAccelerator(I)I

    move-result p2

    iput p2, p0, LMovements/CMoveGeneric;->rmDecValue:I

    .line 59
    iget-object p2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p2, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, p1, LMovements/CMoveDefGeneric;->mgSpeed:S

    iput v0, p2, LObjects/CRCom;->rcMaxSpeed:I

    .line 60
    iget-object p2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p2, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, p2, LObjects/CRCom;->rcMinSpeed:I

    .line 61
    iget-short p2, p1, LMovements/CMoveDefGeneric;->mgBounceMult:S

    iput p2, p0, LMovements/CMoveGeneric;->MG_BounceMu:I

    .line 62
    iget p2, p1, LMovements/CMoveDefGeneric;->mgDir:I

    iput p2, p0, LMovements/CMoveGeneric;->MG_OkDirs:I

    .line 63
    iget-byte p1, p1, LMovements/CMoveDefGeneric;->mvOpt:B

    iput-byte p1, p0, LMovements/CMoveGeneric;->rmOpt:B

    .line 64
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()V
    .locals 9

    .line 78
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v1, 0x1

    iput v1, v0, LRunLoop/CRun;->rhVBLObjet:I

    .line 80
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    .line 81
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v2, LObjects/CRCom;->rcOldDir:I

    .line 83
    iget v2, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    const/4 v3, 0x0

    if-nez v2, :cond_9

    .line 85
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v2, LMovements/CRMvt;->rmBouncing:Z

    .line 90
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhPlayer:[B

    iget-object v4, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcPlayer:I

    sub-int/2addr v4, v1

    aget-byte v2, v2, v4

    and-int/lit8 v2, v2, 0xf

    if-eqz v2, :cond_0

    .line 93
    sget-object v4, LMovements/CMoveGeneric;->Joy2Dir:[B

    aget-byte v2, v4, v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_0

    shl-int v4, v1, v2

    .line 97
    iget v5, p0, LMovements/CMoveGeneric;->MG_OkDirs:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    move v0, v2

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 108
    :goto_0
    iget v4, p0, LMovements/CMoveGeneric;->MG_Speed:I

    const v5, 0x8000

    if-nez v2, :cond_2

    if-eqz v4, :cond_4

    .line 113
    iget v2, p0, LMovements/CMoveGeneric;->rmDecValue:I

    .line 114
    iget-object v6, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v6, v6, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v5, v6

    if-eqz v5, :cond_1

    int-to-double v5, v2

    .line 115
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    double-to-int v2, v5

    :cond_1
    sub-int/2addr v4, v2

    if-gtz v4, :cond_4

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    shr-int/lit8 v2, v4, 0x8

    .line 124
    iget-object v6, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v6, LObjects/CRCom;->rcMaxSpeed:I

    if-ge v2, v6, :cond_4

    .line 126
    iget v2, p0, LMovements/CMoveGeneric;->rmAccValue:I

    .line 127
    iget-object v6, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v6, v6, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v5, v6

    if-eqz v5, :cond_3

    int-to-double v5, v2

    .line 128
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    double-to-int v2, v5

    :cond_3
    add-int/2addr v4, v2

    shr-int/lit8 v2, v4, 0x8

    .line 131
    iget-object v5, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcMaxSpeed:I

    if-le v2, v5, :cond_4

    .line 133
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcMaxSpeed:I

    shl-int/lit8 v4, v2, 0x8

    .line 137
    :cond_4
    :goto_1
    iput v4, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 138
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    shr-int/lit8 v4, v4, 0x8

    iput v4, v2, LObjects/CRCom;->rcSpeed:I

    .line 141
    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v2, LObjects/CRCom;->rcDir:I

    .line 144
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcAnim:I

    .line 145
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_5

    .line 146
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 149
    :cond_5
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    invoke-virtual {p0, v0, v1}, LMovements/CMoveGeneric;->newMake_Move(II)Z

    move-result v0

    if-nez v0, :cond_6

    return-void

    .line 152
    :cond_6
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    if-nez v0, :cond_9

    .line 154
    iget v0, p0, LMovements/CMoveGeneric;->MG_Speed:I

    if-nez v0, :cond_7

    return-void

    .line 157
    :cond_7
    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcOldDir:I

    iget-object v2, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcDir:I

    if-ne v1, v2, :cond_8

    return-void

    .line 159
    :cond_8
    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    shr-int/lit8 v0, v0, 0x8

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    .line 160
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcOldDir:I

    iput v1, v0, LObjects/CRCom;->rcDir:I

    .line 161
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    invoke-virtual {p0, v0, v1}, LMovements/CMoveGeneric;->newMake_Move(II)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 169
    :cond_9
    iget v0, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    if-nez v0, :cond_a

    return-void

    .line 171
    :cond_a
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhVBLObjet:I

    if-nez v0, :cond_b

    return-void

    .line 173
    :cond_b
    iget v0, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 174
    iget v1, p0, LMovements/CMoveGeneric;->rmDecValue:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_d

    .line 177
    iput v0, p0, LMovements/CMoveGeneric;->MG_Speed:I

    shr-int/lit8 v0, v0, 0x8

    .line 179
    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    .line 180
    iget-object v1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    .line 181
    iget v2, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    if-eqz v2, :cond_c

    add-int/lit8 v1, v1, 0x10

    and-int/lit8 v1, v1, 0x1f

    .line 186
    :cond_c
    invoke-virtual {p0, v0, v1}, LMovements/CMoveGeneric;->newMake_Move(II)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 192
    :cond_d
    iput v3, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 193
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v3, v0, LObjects/CRCom;->rcSpeed:I

    .line 194
    iput v3, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    return-void
.end method

.method public reverse()V
    .locals 0

    return-void
.end method

.method public set8Dirs(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dirs"
        }
    .end annotation

    .line 312
    iput p1, p0, LMovements/CMoveGeneric;->MG_OkDirs:I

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

    .line 255
    :cond_1
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcMaxSpeed:I

    .line 256
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    if-le v0, p1, :cond_2

    .line 258
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcSpeed:I

    shl-int/lit8 p1, p1, 0x8

    .line 259
    iput p1, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 261
    :cond_2
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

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

    .line 271
    :cond_1
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMaxSpeed:I

    if-le p1, v0, :cond_2

    .line 273
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcMaxSpeed:I

    .line 275
    :cond_2
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcSpeed:I

    shl-int/lit8 p1, p1, 0x8

    .line 276
    iput p1, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 277
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public setXPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 286
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 288
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 289
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 290
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 291
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public setYPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 297
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 299
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 300
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 301
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 302
    iget-object p1, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    .line 244
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    const/4 v0, 0x0

    .line 245
    iput v0, p0, LMovements/CMoveGeneric;->rmStopSpeed:I

    return-void
.end method

.method public stop()V
    .locals 4

    .line 227
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 228
    iput v1, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    .line 229
    iput v1, p0, LMovements/CMoveGeneric;->MG_Speed:I

    .line 230
    iget-object v0, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v2, 0x1

    iput-boolean v2, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 231
    iget-short v0, p0, LMovements/CMoveGeneric;->rmCollisionCount:S

    iget-object v3, p0, LMovements/CMoveGeneric;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v3, v3, LRunLoop/CRun;->rh3CollisionCount:S

    if-ne v0, v3, :cond_1

    .line 234
    iget-byte v0, p0, LMovements/CMoveGeneric;->rmOpt:B

    and-int/2addr v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0, v2}, LMovements/CMoveGeneric;->mv_Approach(Z)V

    .line 235
    iput v1, p0, LMovements/CMoveGeneric;->MG_Bounce:I

    :cond_1
    return-void
.end method
