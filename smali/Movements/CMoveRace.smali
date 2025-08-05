.class public LMovements/CMoveRace;
.super LMovements/CMove;
.source "CMoveRace.java"


# static fields
.field public static final RaceMask:[I


# instance fields
.field public MR_Bounce:I

.field public MR_BounceMu:I

.field public MR_LastBounce:I

.field public MR_OkReverse:I

.field public MR_OldJoy:I

.field public MR_RotCpt:I

.field public MR_RotMask:I

.field public MR_RotPos:I

.field public MR_RotSpeed:I

.field public MR_Speed:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 44
    fill-array-data v0, :array_0

    sput-object v0, LMovements/CMoveRace;->RaceMask:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x8
        -0x4
        -0x2
        -0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 4

    .line 271
    iget-short v0, p0, LMovements/CMoveRace;->rmCollisionCount:S

    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v1, v1, LRunLoop/CRun;->rh3CollisionCount:S

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    .line 273
    iget-byte v0, p0, LMovements/CMoveRace;->rmOpt:B

    and-int/2addr v0, v3

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, LMovements/CMoveRace;->mv_Approach(Z)V

    .line 275
    :cond_1
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhLoopCount:I

    iget v1, p0, LMovements/CMoveRace;->MR_LastBounce:I

    if-eq v0, v1, :cond_3

    .line 277
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v0, v0, LMovements/CRMvt;->rmReverse:I

    iput v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    .line 278
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput v2, v0, LMovements/CRMvt;->rmReverse:I

    .line 279
    iget v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    add-int/2addr v0, v3

    iput v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_2

    .line 282
    invoke-virtual {p0}, LMovements/CMoveRace;->stop()V

    return-void

    .line 285
    :cond_2
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmMoveFlag:Z

    .line 286
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v3, v0, LMovements/CRMvt;->rmBouncing:Z

    :cond_3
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

    .line 58
    iput-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    .line 60
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefRace;

    const/4 v0, 0x0

    .line 63
    iput v0, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 64
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    .line 65
    iput v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    const/4 v1, -0x1

    .line 66
    iput v1, p0, LMovements/CMoveRace;->MR_LastBounce:I

    .line 67
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefRace;->mvControl:S

    iput v2, v1, LObjects/CRCom;->rcPlayer:I

    .line 68
    iget-short v1, p1, LMovements/CMoveDefRace;->mrAcc:S

    iput v1, p0, LMovements/CMoveRace;->rmAcc:I

    .line 69
    iget-short v1, p1, LMovements/CMoveDefRace;->mrAcc:S

    invoke-virtual {p0, v1}, LMovements/CMoveRace;->getAccelerator(I)I

    move-result v1

    iput v1, p0, LMovements/CMoveRace;->rmAccValue:I

    .line 70
    iget-short v1, p1, LMovements/CMoveDefRace;->mrDec:S

    iput v1, p0, LMovements/CMoveRace;->rmDec:I

    .line 71
    iget-short v1, p1, LMovements/CMoveDefRace;->mrDec:S

    invoke-virtual {p0, v1}, LMovements/CMoveRace;->getAccelerator(I)I

    move-result v1

    iput v1, p0, LMovements/CMoveRace;->rmDecValue:I

    .line 72
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefRace;->mrSpeed:S

    iput v2, v1, LObjects/CRCom;->rcMaxSpeed:I

    .line 73
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcMinSpeed:I

    .line 74
    iget-short v1, p1, LMovements/CMoveDefRace;->mrBounceMult:S

    iput v1, p0, LMovements/CMoveRace;->MR_BounceMu:I

    .line 75
    iget-short v1, p1, LMovements/CMoveDefRace;->mrOkReverse:S

    iput v1, p0, LMovements/CMoveRace;->MR_OkReverse:I

    .line 76
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput v0, v1, LMovements/CRMvt;->rmReverse:I

    .line 77
    iget-byte v1, p1, LMovements/CMoveDefRace;->mvOpt:B

    iput-byte v1, p0, LMovements/CMoveRace;->rmOpt:B

    .line 78
    iput v0, p0, LMovements/CMoveRace;->MR_OldJoy:I

    .line 81
    sget-object v1, LMovements/CMoveRace;->RaceMask:[I

    iget-short v2, p1, LMovements/CMoveDefRace;->mrAngles:S

    aget v1, v1, v2

    iput v1, p0, LMovements/CMoveRace;->MR_RotMask:I

    .line 82
    iget-short p1, p1, LMovements/CMoveDefRace;->mrRot:S

    iput p1, p0, LMovements/CMoveRace;->MR_RotSpeed:I

    .line 83
    iput v0, p0, LMovements/CMoveRace;->MR_RotCpt:I

    .line 84
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcDir:I

    iput p1, p0, LMovements/CMoveRace;->MR_RotPos:I

    .line 85
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoCalculX:I

    .line 86
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iput v0, p1, LObjects/CObject;->hoCalculY:I

    .line 87
    invoke-virtual {p0, p2}, LMovements/CMoveRace;->moveAtStart(LMovements/CMoveDef;)V

    .line 89
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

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

    .line 104
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v1, 0x1

    iput v1, v0, LRunLoop/CRun;->rhVBLObjet:I

    .line 106
    iget v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    const/4 v2, 0x0

    if-nez v0, :cond_15

    .line 108
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v2, v0, LMovements/CRMvt;->rmBouncing:Z

    .line 110
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhPlayer:[B

    iget-object v3, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, v3, LObjects/CRCom;->rcPlayer:I

    sub-int/2addr v3, v1

    aget-byte v0, v0, v3

    and-int/lit8 v0, v0, 0xf

    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_0

    const/4 v3, -0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    const v4, 0x8000

    if-eqz v3, :cond_3

    .line 121
    iget v5, p0, LMovements/CMoveRace;->MR_RotSpeed:I

    .line 122
    iget-object v6, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v6, v6, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v6, v6, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v6, v4

    if-eqz v6, :cond_2

    int-to-double v5, v5

    .line 123
    iget-object v7, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v7, v7, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v7, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    double-to-int v5, v5

    .line 124
    :cond_2
    iget v6, p0, LMovements/CMoveRace;->MR_RotCpt:I

    add-int/2addr v6, v5

    iput v6, p0, LMovements/CMoveRace;->MR_RotCpt:I

    .line 125
    :goto_1
    iget v5, p0, LMovements/CMoveRace;->MR_RotCpt:I

    const/16 v6, 0x64

    if-le v5, v6, :cond_3

    add-int/lit8 v5, v5, -0x64

    .line 127
    iput v5, p0, LMovements/CMoveRace;->MR_RotCpt:I

    .line 128
    iget v5, p0, LMovements/CMoveRace;->MR_RotPos:I

    add-int/2addr v5, v3

    iput v5, p0, LMovements/CMoveRace;->MR_RotPos:I

    and-int/lit8 v5, v5, 0x1f

    .line 129
    iput v5, p0, LMovements/CMoveRace;->MR_RotPos:I

    .line 130
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, p0, LMovements/CMoveRace;->MR_RotPos:I

    iget v7, p0, LMovements/CMoveRace;->MR_RotMask:I

    and-int/2addr v6, v7

    iput v6, v5, LObjects/CRCom;->rcDir:I

    goto :goto_1

    .line 137
    :cond_3
    iget-object v3, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v3, v3, LMovements/CRMvt;->rmReverse:I

    const/4 v5, 0x2

    if-eqz v3, :cond_5

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    and-int/lit8 v6, v0, 0x2

    if-eqz v6, :cond_7

    const/4 v3, 0x2

    goto :goto_4

    :cond_5
    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_6

    const/4 v3, 0x2

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :goto_3
    and-int/lit8 v6, v0, 0x2

    if-eqz v6, :cond_7

    const/4 v3, 0x1

    .line 151
    :cond_7
    :goto_4
    iget v6, p0, LMovements/CMoveRace;->MR_Speed:I

    and-int/lit8 v7, v3, 0x1

    if-eqz v7, :cond_f

    if-nez v6, :cond_c

    .line 159
    iget v3, p0, LMovements/CMoveRace;->MR_OkReverse:I

    if-nez v3, :cond_8

    goto/16 :goto_5

    .line 161
    :cond_8
    iget v3, p0, LMovements/CMoveRace;->MR_OldJoy:I

    and-int/lit8 v3, v3, 0x3

    if-eqz v3, :cond_9

    goto/16 :goto_5

    .line 163
    :cond_9
    iget-object v3, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v5, v3, LMovements/CRMvt;->rmReverse:I

    xor-int/2addr v5, v1

    iput v5, v3, LMovements/CRMvt;->rmReverse:I

    .line 164
    iget v3, p0, LMovements/CMoveRace;->rmAccValue:I

    .line 165
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_a

    int-to-double v3, v3

    .line 166
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v7

    double-to-int v3, v3

    :cond_a
    add-int/2addr v6, v3

    shr-int/lit8 v3, v6, 0x8

    .line 169
    iget-object v4, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcMaxSpeed:I

    if-le v3, v4, :cond_b

    .line 171
    iget-object v3, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, v3, LObjects/CRCom;->rcMaxSpeed:I

    shl-int/lit8 v6, v3, 0x8

    .line 172
    iput v6, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 174
    :cond_b
    iput v6, p0, LMovements/CMoveRace;->MR_Speed:I

    goto :goto_5

    .line 177
    :cond_c
    iget v3, p0, LMovements/CMoveRace;->rmDecValue:I

    .line 178
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_d

    int-to-double v3, v3

    .line 179
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v7

    double-to-int v3, v3

    :cond_d
    sub-int/2addr v6, v3

    if-gez v6, :cond_e

    const/4 v6, 0x0

    .line 183
    :cond_e
    iput v6, p0, LMovements/CMoveRace;->MR_Speed:I

    goto :goto_5

    :cond_f
    and-int/2addr v3, v5

    if-eqz v3, :cond_12

    .line 188
    iget v3, p0, LMovements/CMoveRace;->rmAccValue:I

    .line 189
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_10

    int-to-double v3, v3

    .line 190
    iget-object v5, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v7, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v7

    double-to-int v3, v3

    :cond_10
    add-int/2addr v6, v3

    shr-int/lit8 v3, v6, 0x8

    .line 193
    iget-object v4, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcMaxSpeed:I

    if-le v3, v4, :cond_11

    .line 195
    iget-object v3, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, v3, LObjects/CRCom;->rcMaxSpeed:I

    shl-int/lit8 v6, v3, 0x8

    .line 196
    iput v6, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 198
    :cond_11
    iput v6, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 202
    :cond_12
    :goto_5
    iput v0, p0, LMovements/CMoveRace;->MR_OldJoy:I

    .line 206
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, p0, LMovements/CMoveRace;->MR_Speed:I

    shr-int/lit8 v3, v3, 0x8

    iput v3, v0, LObjects/CRCom;->rcSpeed:I

    .line 207
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcAnim:I

    .line 208
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_13

    .line 209
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 213
    :cond_13
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcDir:I

    .line 214
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget v1, v1, LMovements/CRMvt;->rmReverse:I

    if-eqz v1, :cond_14

    add-int/lit8 v0, v0, 0x10

    and-int/lit8 v0, v0, 0x1f

    .line 219
    :cond_14
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    invoke-virtual {p0, v1, v0}, LMovements/CMoveRace;->newMake_Move(II)Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    .line 227
    :cond_15
    iget v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    if-nez v0, :cond_16

    goto :goto_6

    .line 229
    :cond_16
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v0, v0, LRunLoop/CRun;->rhVBLObjet:I

    if-nez v0, :cond_17

    goto :goto_6

    .line 231
    :cond_17
    iget v0, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 232
    iget v1, p0, LMovements/CMoveRace;->rmDecValue:I

    sub-int/2addr v0, v1

    if-gtz v0, :cond_18

    .line 235
    iput v2, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 236
    iput v2, p0, LMovements/CMoveRace;->MR_Bounce:I

    goto :goto_6

    .line 239
    :cond_18
    iput v0, p0, LMovements/CMoveRace;->MR_Speed:I

    shr-int/lit8 v0, v0, 0x8

    .line 241
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    .line 242
    iget v3, p0, LMovements/CMoveRace;->MR_Bounce:I

    if-eqz v3, :cond_19

    add-int/lit8 v1, v1, 0x10

    and-int/lit8 v1, v1, 0x1f

    .line 247
    :cond_19
    invoke-virtual {p0, v0, v1}, LMovements/CMoveRace;->newMake_Move(II)Z

    move-result v0

    if-nez v0, :cond_15

    :goto_6
    return-void
.end method

.method public reverse()V
    .locals 0

    return-void
.end method

.method public setDir(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "dir"
        }
    .end annotation

    .line 349
    iput p1, p0, LMovements/CMoveRace;->MR_RotPos:I

    .line 350
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, p0, LMovements/CMoveRace;->MR_RotMask:I

    and-int/2addr p1, v1

    iput p1, v0, LObjects/CRCom;->rcDir:I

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

    .line 307
    :cond_1
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcMaxSpeed:I

    shl-int/lit8 p1, p1, 0x8

    .line 309
    iget v0, p0, LMovements/CMoveRace;->MR_Speed:I

    if-le v0, p1, :cond_2

    .line 311
    iput p1, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 313
    :cond_2
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public setRotSpeed(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "speed"
        }
    .end annotation

    .line 318
    iput p1, p0, LMovements/CMoveRace;->MR_RotSpeed:I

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

    .line 294
    :cond_1
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMaxSpeed:I

    if-le p1, v0, :cond_2

    .line 296
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcMaxSpeed:I

    :cond_2
    shl-int/lit8 p1, p1, 0x8

    .line 299
    iput p1, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 300
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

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

    .line 327
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 329
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 330
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 331
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 332
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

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

    .line 338
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 340
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 341
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 342
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 343
    iget-object p1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    const/4 v0, 0x0

    .line 265
    iput v0, p0, LMovements/CMoveRace;->rmStopSpeed:I

    .line 266
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v1, 0x1

    iput-boolean v1, v0, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public stop()V
    .locals 3

    const/4 v0, 0x0

    .line 252
    iput v0, p0, LMovements/CMoveRace;->MR_Bounce:I

    .line 253
    iput v0, p0, LMovements/CMoveRace;->MR_Speed:I

    .line 254
    iget-object v1, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    iput v0, v1, LMovements/CRMvt;->rmReverse:I

    .line 255
    iget-short v1, p0, LMovements/CMoveRace;->rmCollisionCount:S

    iget-object v2, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v2, v2, LRunLoop/CRun;->rh3CollisionCount:S

    if-ne v1, v2, :cond_1

    .line 258
    iget-byte v1, p0, LMovements/CMoveRace;->rmOpt:B

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-virtual {p0, v0}, LMovements/CMoveRace;->mv_Approach(Z)V

    .line 259
    iget-object v0, p0, LMovements/CMoveRace;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->rom:LMovements/CRMvt;

    iput-boolean v2, v0, LMovements/CRMvt;->rmMoveFlag:Z

    :cond_1
    return-void
.end method
