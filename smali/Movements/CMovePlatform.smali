.class public LMovements/CMovePlatform;
.super LMovements/CMove;
.source "CMovePlatform.java"


# static fields
.field public static final MPJC_BUTTON1:S = 0x2s

.field public static final MPJC_BUTTON2:S = 0x3s

.field public static final MPJC_DIAGO:S = 0x1s

.field public static final MPJC_NOJUMP:S = 0x0s

.field public static final MPTYPE_CLIMB:S = 0x1s

.field public static final MPTYPE_CROUCH:S = 0x4s

.field public static final MPTYPE_FALL:S = 0x3s

.field public static final MPTYPE_JUMP:S = 0x2s

.field public static final MPTYPE_UNCROUCH:S = 0x5s

.field public static final MPTYPE_WALK:S


# instance fields
.field public MP_Bounce:I

.field public MP_BounceMu:I

.field public MP_Gravity:I

.field public MP_HTFOOT:I

.field public MP_Jump:I

.field public MP_JumpControl:I

.field public MP_JumpStopped:I

.field public MP_NoJump:Z

.field public MP_ObjectUnder:LObjects/CObject;

.field public MP_PreviousDir:I

.field public MP_Type:I

.field public MP_XMB:I

.field public MP_XObjectUnder:I

.field public MP_XSpeed:I

.field public MP_YMB:I

.field public MP_YObjectUnder:I

.field public MP_YSpeed:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, LMovements/CMove;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    return-void
.end method


# virtual methods
.method public bounce()V
    .locals 0

    .line 791
    invoke-virtual {p0}, LMovements/CMovePlatform;->stop()V

    return-void
.end method

.method calcMBFoot()V
    .locals 5

    .line 869
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v0, v0, LObjects/CRCom;->rcImage:S

    if-ltz v0, :cond_1

    .line 872
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v1, v1, LObjects/CRCom;->rcImage:S

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcAngle:F

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->roc:LObjects/CRCom;

    iget v3, v3, LObjects/CRCom;->rcScaleX:F

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcScaleY:F

    .line 873
    invoke-virtual {v0, v1, v2, v3, v4}, LBanks/CImageBank;->getImageInfoEx(SFFF)LBanks/CImageInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 876
    iget v1, v0, LBanks/CImageInfo;->height:I

    .line 877
    iget v0, v0, LBanks/CImageInfo;->ySpot:I

    goto :goto_0

    .line 881
    :cond_0
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v0, LObjects/CObject;->hoImgHeight:I

    .line 882
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgYSpot:I

    goto :goto_0

    .line 887
    :cond_1
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v0, LObjects/CObject;->hoImgHeight:I

    .line 888
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoImgYSpot:I

    .line 890
    :goto_0
    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    neg-int v2, v2

    iput v2, p0, LMovements/CMovePlatform;->MP_XMB:I

    .line 891
    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int v2, v1, v2

    sub-int/2addr v2, v0

    iput v2, p0, LMovements/CMovePlatform;->MP_YMB:I

    mul-int/lit8 v0, v1, 0x2

    add-int/2addr v0, v1

    ushr-int/lit8 v0, v0, 0x3

    .line 893
    iput v0, p0, LMovements/CMovePlatform;->MP_HTFOOT:I

    return-void
.end method

.method check_Ladder(III)I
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

    .line 906
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    invoke-virtual {v0, p1, p2, p3}, LRunLoop/CRun;->y_GetLadderAt(III)LServices/CRect;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 909
    iget p1, p1, LServices/CRect;->top:I

    return p1

    :cond_0
    const/high16 p1, -0x80000000

    return p1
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

    .line 76
    iput-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    .line 77
    move-object p1, p2

    check-cast p1, LMovements/CMoveDefPlatform;

    .line 79
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CObject;->hoCalculX:I

    .line 80
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iput v1, v0, LObjects/CObject;->hoCalculY:I

    .line 81
    iput v1, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 82
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 83
    iput v1, p0, LMovements/CMovePlatform;->MP_Bounce:I

    .line 84
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p2, LMovements/CMoveDef;->mvControl:S

    iput v2, v0, LObjects/CRCom;->rcPlayer:I

    .line 85
    iget-short v0, p1, LMovements/CMoveDefPlatform;->mpAcc:S

    iput v0, p0, LMovements/CMovePlatform;->rmAcc:I

    .line 86
    iget v0, p0, LMovements/CMovePlatform;->rmAcc:I

    invoke-virtual {p0, v0}, LMovements/CMovePlatform;->getAccelerator(I)I

    move-result v0

    iput v0, p0, LMovements/CMovePlatform;->rmAccValue:I

    .line 87
    iget-short v0, p1, LMovements/CMoveDefPlatform;->mpDec:S

    iput v0, p0, LMovements/CMovePlatform;->rmDec:I

    .line 88
    iget v0, p0, LMovements/CMovePlatform;->rmDec:I

    invoke-virtual {p0, v0}, LMovements/CMovePlatform;->getAccelerator(I)I

    move-result v0

    iput v0, p0, LMovements/CMovePlatform;->rmDecValue:I

    .line 89
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, p1, LMovements/CMoveDefPlatform;->mpSpeed:S

    iput v2, v0, LObjects/CRCom;->rcMaxSpeed:I

    .line 90
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v1, v0, LObjects/CRCom;->rcMinSpeed:I

    .line 92
    iget-short v0, p1, LMovements/CMoveDefPlatform;->mpGravity:S

    iput v0, p0, LMovements/CMovePlatform;->MP_Gravity:I

    .line 93
    iget-short v0, p1, LMovements/CMoveDefPlatform;->mpJump:S

    iput v0, p0, LMovements/CMovePlatform;->MP_Jump:I

    .line 94
    iget-short p1, p1, LMovements/CMoveDefPlatform;->mpJumpControl:S

    const/4 v0, 0x1

    const/4 v2, 0x3

    if-le p1, v2, :cond_0

    const/4 p1, 0x1

    .line 97
    :cond_0
    iput p1, p0, LMovements/CMovePlatform;->MP_JumpControl:I

    .line 98
    iput v1, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    .line 100
    iput v1, p0, LMovements/CMovePlatform;->MP_JumpStopped:I

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, LMovements/CMovePlatform;->MP_ObjectUnder:LObjects/CObject;

    .line 103
    invoke-virtual {p0, p2}, LMovements/CMovePlatform;->moveAtStart(LMovements/CMoveDef;)V

    .line 104
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcDir:I

    iput p1, p0, LMovements/CMovePlatform;->MP_PreviousDir:I

    .line 105
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 106
    iput v1, p0, LMovements/CMovePlatform;->MP_Type:I

    return-void
.end method

.method public kill()V
    .locals 0

    return-void
.end method

.method public move()V
    .locals 20

    move-object/from16 v8, p0

    .line 118
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v9, 0x1

    iput v9, v0, LRunLoop/CRun;->rhVBLObjet:I

    .line 119
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhPlayer:[B

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcPlayer:I

    sub-int/2addr v1, v9

    aget-byte v0, v0, v1

    .line 120
    invoke-virtual/range {p0 .. p0}, LMovements/CMovePlatform;->calcMBFoot()V

    .line 124
    iget v1, v8, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 126
    iget v2, v8, LMovements/CMovePlatform;->MP_JumpStopped:I

    const v3, 0x8000

    const/4 v10, 0x0

    if-nez v2, :cond_a

    if-gtz v1, :cond_4

    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_1

    .line 133
    iget v2, v8, LMovements/CMovePlatform;->rmAccValue:I

    .line 134
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_0

    int-to-double v4, v2

    .line 135
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v6, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v2, v4

    :cond_0
    sub-int/2addr v1, v2

    .line 137
    div-int/lit16 v2, v1, 0x100

    .line 138
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcMaxSpeed:I

    neg-int v4, v4

    if-ge v2, v4, :cond_3

    .line 139
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcMaxSpeed:I

    neg-int v1, v1

    mul-int/lit16 v1, v1, 0x100

    goto :goto_0

    :cond_1
    if-gez v1, :cond_3

    .line 144
    iget v2, v8, LMovements/CMovePlatform;->rmDecValue:I

    .line 145
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_2

    int-to-double v4, v2

    .line 146
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v6, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v2, v4

    :cond_2
    add-int/2addr v1, v2

    if-lez v1, :cond_3

    const/4 v1, 0x0

    :cond_3
    :goto_0
    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_4

    neg-int v1, v1

    :cond_4
    if-ltz v1, :cond_9

    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_6

    .line 161
    iget v2, v8, LMovements/CMovePlatform;->rmAccValue:I

    .line 162
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_5

    int-to-double v4, v2

    .line 163
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v6, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v2, v4

    :cond_5
    add-int/2addr v1, v2

    .line 165
    div-int/lit16 v2, v1, 0x100

    .line 166
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcMaxSpeed:I

    if-le v2, v4, :cond_8

    .line 167
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcMaxSpeed:I

    mul-int/lit16 v1, v1, 0x100

    goto :goto_1

    :cond_6
    if-lez v1, :cond_8

    .line 172
    iget v2, v8, LMovements/CMovePlatform;->rmDecValue:I

    .line 173
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v4, v4, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_7

    int-to-double v4, v2

    .line 174
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v6, v2, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-int v2, v4

    :cond_7
    sub-int/2addr v1, v2

    if-gez v1, :cond_8

    const/4 v1, 0x0

    :cond_8
    :goto_1
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_9

    neg-int v1, v1

    .line 185
    :cond_9
    iput v1, v8, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 190
    :cond_a
    iget v2, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    const/4 v4, 0x0

    .line 194
    :goto_2
    iget v5, v8, LMovements/CMovePlatform;->MP_Type:I

    const v6, 0xfa00

    const/4 v11, 0x5

    const/4 v7, 0x3

    const/high16 v12, -0x80000000

    const/4 v13, 0x4

    const/4 v14, 0x2

    if-eqz v5, :cond_18

    if-eq v5, v9, :cond_d

    if-eq v5, v14, :cond_b

    if-eq v5, v7, :cond_b

    goto/16 :goto_6

    .line 198
    :cond_b
    iget v4, v8, LMovements/CMovePlatform;->MP_Gravity:I

    shl-int/2addr v4, v11

    .line 199
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v3, v5

    if-eqz v3, :cond_c

    int-to-double v3, v4

    .line 200
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v14, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v14

    double-to-int v4, v3

    :cond_c
    add-int/2addr v2, v4

    if-le v2, v6, :cond_1c

    const v2, 0xfa00

    goto/16 :goto_6

    :cond_d
    if-nez v4, :cond_e

    .line 228
    iput v10, v8, LMovements/CMovePlatform;->MP_JumpStopped:I

    .line 230
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoLayer:I

    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoX:I

    iget v6, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v5, v6

    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoY:I

    iget v14, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v6, v14

    invoke-virtual {v8, v4, v5, v6}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v4

    if-ne v4, v12, :cond_e

    .line 231
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoLayer:I

    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoX:I

    iget v6, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v5, v6

    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoY:I

    iget v14, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v6, v14

    sub-int/2addr v6, v13

    invoke-virtual {v8, v4, v5, v6}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v4

    if-ne v4, v12, :cond_e

    goto/16 :goto_6

    :cond_e
    if-gtz v2, :cond_13

    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_10

    .line 240
    iget v4, v8, LMovements/CMovePlatform;->rmAccValue:I

    .line 241
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v5, v3

    if-eqz v5, :cond_f

    int-to-double v4, v4

    .line 242
    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v14, v6, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v14

    double-to-int v4, v4

    :cond_f
    sub-int/2addr v2, v4

    .line 244
    div-int/lit16 v4, v2, 0x100

    .line 245
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v5, LObjects/CRCom;->rcMaxSpeed:I

    neg-int v5, v5

    if-ge v4, v5, :cond_12

    .line 246
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcMaxSpeed:I

    neg-int v2, v2

    mul-int/lit16 v2, v2, 0x100

    goto :goto_3

    .line 251
    :cond_10
    iget v4, v8, LMovements/CMovePlatform;->rmDecValue:I

    .line 252
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v5, v3

    if-eqz v5, :cond_11

    int-to-double v4, v4

    .line 253
    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v6, v6, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v14, v6, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v14

    double-to-int v4, v4

    :cond_11
    add-int/2addr v2, v4

    if-lez v2, :cond_12

    const/4 v2, 0x0

    :cond_12
    :goto_3
    and-int/lit8 v4, v0, 0x2

    if-eqz v4, :cond_13

    neg-int v2, v2

    :cond_13
    if-ltz v2, :cond_1c

    and-int/lit8 v4, v0, 0x2

    if-eqz v4, :cond_15

    .line 268
    iget v4, v8, LMovements/CMovePlatform;->rmAccValue:I

    .line 269
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v3, v5

    if-eqz v3, :cond_14

    int-to-double v3, v4

    .line 270
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v5, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-int v4, v3

    :cond_14
    add-int/2addr v2, v4

    .line 272
    div-int/lit16 v3, v2, 0x100

    .line 273
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcMaxSpeed:I

    if-le v3, v4, :cond_17

    .line 274
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcMaxSpeed:I

    mul-int/lit16 v2, v2, 0x100

    goto :goto_4

    .line 279
    :cond_15
    iget v4, v8, LMovements/CMovePlatform;->rmDecValue:I

    .line 280
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, v5, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leFlags:I

    and-int/2addr v3, v5

    if-eqz v3, :cond_16

    int-to-double v3, v4

    .line 281
    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-wide v5, v5, LRunLoop/CRun;->rh4MvtTimerCoef:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-int v4, v3

    :cond_16
    sub-int/2addr v2, v4

    if-gez v2, :cond_17

    const/4 v2, 0x0

    :cond_17
    :goto_4
    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_1c

    neg-int v2, v2

    goto :goto_6

    :cond_18
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_1a

    .line 209
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoLayer:I

    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoX:I

    iget v6, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v5, v6

    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoY:I

    iget v14, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v6, v14

    sub-int/2addr v6, v13

    invoke-virtual {v8, v4, v5, v6}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v4

    if-ne v4, v12, :cond_19

    goto :goto_6

    .line 211
    :cond_19
    iput v9, v8, LMovements/CMovePlatform;->MP_Type:I

    :goto_5
    const/4 v4, 0x1

    goto/16 :goto_2

    :cond_1a
    and-int/lit8 v4, v0, 0x2

    if-eqz v4, :cond_1c

    .line 218
    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoLayer:I

    iget-object v5, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoX:I

    iget v6, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v5, v6

    iget-object v6, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v6, v6, LObjects/CObject;->hoY:I

    iget v14, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v6, v14

    add-int/2addr v6, v13

    invoke-virtual {v8, v4, v5, v6}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v4

    if-ne v4, v12, :cond_1b

    goto :goto_6

    .line 220
    :cond_1b
    iput v9, v8, LMovements/CMovePlatform;->MP_Type:I

    goto :goto_5

    .line 296
    :cond_1c
    :goto_6
    iput v2, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    const/16 v3, 0x10

    if-gez v1, :cond_1d

    const/16 v4, 0x10

    goto :goto_7

    :cond_1d
    const/4 v4, 0x0

    :goto_7
    const/16 v5, 0x20

    const/16 v6, 0x8

    if-eqz v2, :cond_22

    if-gez v1, :cond_1e

    neg-int v4, v1

    const/4 v14, 0x1

    goto :goto_8

    :cond_1e
    move v4, v1

    const/4 v14, 0x0

    :goto_8
    if-gez v2, :cond_1f

    or-int/lit8 v14, v14, 0x2

    neg-int v15, v2

    goto :goto_9

    :cond_1f
    move v15, v2

    :goto_9
    shl-int/2addr v4, v6

    .line 319
    div-int v15, v4, v15

    const/4 v4, 0x0

    .line 323
    :goto_a
    sget-object v17, LMovements/CMovePlatform;->CosSurSin32:[I

    aget v12, v17, v4

    if-lt v15, v12, :cond_21

    .line 326
    sget-object v12, LMovements/CMovePlatform;->CosSurSin32:[I

    add-int/2addr v4, v9

    aget v4, v12, v4

    and-int/lit8 v12, v14, 0x2

    if-eqz v12, :cond_20

    neg-int v4, v4

    add-int/2addr v4, v5

    and-int/lit8 v4, v4, 0x1f

    :cond_20
    and-int/lit8 v12, v14, 0x1

    if-eqz v12, :cond_22

    add-int/lit8 v4, v4, -0x8

    and-int/lit8 v4, v4, 0x1f

    neg-int v4, v4

    and-int/lit8 v4, v4, 0x1f

    add-int/2addr v4, v6

    and-int/lit8 v4, v4, 0x1f

    goto :goto_b

    :cond_21
    add-int/lit8 v4, v4, 0x2

    const/high16 v12, -0x80000000

    goto :goto_a

    .line 352
    :cond_22
    :goto_b
    sget-object v12, LMovements/CMovePlatform;->Cosinus32:[I

    aget v12, v12, v4

    .line 353
    sget-object v14, LMovements/CMovePlatform;->Sinus32:[I

    aget v14, v14, v4

    if-gez v12, :cond_23

    neg-int v12, v12

    :cond_23
    if-gez v14, :cond_24

    neg-int v14, v14

    :cond_24
    if-ge v12, v14, :cond_25

    move v12, v14

    move v14, v2

    goto :goto_c

    :cond_25
    move v14, v1

    :goto_c
    if-gez v14, :cond_26

    neg-int v14, v14

    .line 367
    :cond_26
    div-int/2addr v14, v12

    const/16 v12, 0xfa

    if-le v14, v12, :cond_27

    const/16 v14, 0xfa

    .line 370
    :cond_27
    iget-object v12, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v12, v12, LObjects/CObject;->roc:LObjects/CRCom;

    iput v14, v12, LObjects/CRCom;->rcSpeed:I

    .line 373
    iget v12, v8, LMovements/CMovePlatform;->MP_Type:I

    if-eq v12, v9, :cond_2a

    if-eq v12, v7, :cond_29

    if-gez v1, :cond_28

    .line 386
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v3, v1, LObjects/CRCom;->rcDir:I

    goto :goto_d

    :cond_28
    if-lez v1, :cond_2c

    .line 388
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v10, v1, LObjects/CRCom;->rcDir:I

    goto :goto_d

    .line 382
    :cond_29
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v4, v1, LObjects/CRCom;->rcDir:I

    goto :goto_d

    :cond_2a
    if-gez v2, :cond_2b

    .line 377
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v6, v1, LObjects/CRCom;->rcDir:I

    goto :goto_d

    :cond_2b
    if-lez v2, :cond_2c

    .line 379
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    const/16 v2, 0x18

    iput v2, v1, LObjects/CRCom;->rcDir:I

    .line 393
    :cond_2c
    :goto_d
    iget v1, v8, LMovements/CMovePlatform;->MP_Type:I

    const/16 v2, 0xb

    const/16 v3, 0xa

    const/16 v12, 0x9

    if-eq v1, v9, :cond_31

    const/4 v14, 0x2

    if-eq v1, v14, :cond_30

    if-eq v1, v7, :cond_2f

    if-eq v1, v13, :cond_2e

    if-eq v1, v11, :cond_2d

    .line 411
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v9, v1, LObjects/CRCom;->rcAnim:I

    goto :goto_e

    .line 399
    :cond_2d
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v2, v1, LObjects/CRCom;->rcAnim:I

    goto :goto_e

    .line 396
    :cond_2e
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v3, v1, LObjects/CRCom;->rcAnim:I

    goto :goto_e

    .line 402
    :cond_2f
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v6, v1, LObjects/CRCom;->rcAnim:I

    goto :goto_e

    .line 405
    :cond_30
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v14, 0x7

    iput v14, v1, LObjects/CRCom;->rcAnim:I

    goto :goto_e

    .line 408
    :cond_31
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v12, v1, LObjects/CRCom;->rcAnim:I

    .line 416
    :goto_e
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v1, :cond_32

    .line 417
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v1}, LAnimations/CRAni;->animate()Z

    .line 418
    :cond_32
    invoke-virtual/range {p0 .. p0}, LMovements/CMovePlatform;->calcMBFoot()V

    .line 421
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcSpeed:I

    invoke-virtual {v8, v1, v4}, LMovements/CMovePlatform;->newMake_Move(II)Z

    .line 425
    iget v1, v8, LMovements/CMovePlatform;->MP_Type:I

    if-eqz v1, :cond_33

    if-ne v1, v9, :cond_38

    :cond_33
    iget-boolean v1, v8, LMovements/CMovePlatform;->MP_NoJump:Z

    if-nez v1, :cond_38

    .line 429
    iget v1, v8, LMovements/CMovePlatform;->MP_JumpControl:I

    if-eqz v1, :cond_36

    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_35

    and-int/lit8 v1, v0, 0x5

    if-ne v1, v11, :cond_34

    const/4 v1, 0x1

    goto :goto_f

    :cond_34
    const/4 v1, 0x0

    :goto_f
    and-int/lit8 v4, v0, 0x9

    if-ne v4, v12, :cond_37

    goto :goto_10

    :cond_35
    shl-int/2addr v1, v13

    and-int/2addr v1, v0

    if-eqz v1, :cond_36

    :goto_10
    const/4 v1, 0x1

    goto :goto_11

    :cond_36
    const/4 v1, 0x0

    :cond_37
    :goto_11
    if-eqz v1, :cond_38

    .line 449
    iget v1, v8, LMovements/CMovePlatform;->MP_Jump:I

    neg-int v1, v1

    shl-int/2addr v1, v6

    iput v1, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    const/4 v1, 0x2

    .line 450
    iput v1, v8, LMovements/CMovePlatform;->MP_Type:I

    goto :goto_12

    :cond_38
    const/4 v1, 0x2

    .line 453
    :goto_12
    iget v4, v8, LMovements/CMovePlatform;->MP_Type:I

    if-eqz v4, :cond_42

    if-eq v4, v9, :cond_3e

    if-eq v4, v1, :cond_3d

    if-eq v4, v7, :cond_3c

    if-eq v4, v13, :cond_3a

    if-eq v4, v11, :cond_39

    goto/16 :goto_15

    .line 567
    :cond_39
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_47

    .line 569
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    iget v0, v0, LAnimations/CRAni;->raAnimNumberOfFrame:I

    if-nez v0, :cond_47

    .line 571
    iput v10, v8, LMovements/CMovePlatform;->MP_Type:I

    goto/16 :goto_15

    :cond_3a
    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_47

    .line 551
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_3b

    .line 553
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0, v2}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 555
    iput v11, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 556
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v2, v0, LObjects/CRCom;->rcAnim:I

    .line 557
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0}, LAnimations/CRAni;->animate()Z

    .line 558
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    iput v9, v0, LAnimations/CRAni;->raAnimRepeat:I

    goto/16 :goto_15

    .line 562
    :cond_3b
    iput v10, v8, LMovements/CMovePlatform;->MP_Type:I

    goto/16 :goto_15

    .line 465
    :cond_3c
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoLayer:I

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget v2, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v1, v2

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget v3, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v2, v3

    invoke-virtual {v8, v0, v1, v2}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_47

    .line 467
    iput v10, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    .line 468
    iput v9, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 469
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput v6, v0, LObjects/CRCom;->rcDir:I

    goto/16 :goto_15

    .line 457
    :cond_3d
    iget v0, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    if-ltz v0, :cond_47

    .line 459
    iput v7, v8, LMovements/CMovePlatform;->MP_Type:I

    goto/16 :goto_15

    .line 523
    :cond_3e
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoLayer:I

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoX:I

    iget v3, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v2, v3

    iget-object v3, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    iget v4, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v3, v4

    invoke-virtual {v8, v1, v2, v3}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v1

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_41

    .line 526
    iget v1, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    if-gez v1, :cond_40

    const/4 v1, 0x0

    :goto_13
    if-ge v1, v5, :cond_40

    .line 530
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoLayer:I

    iget-object v3, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoX:I

    iget v4, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v3, v4

    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoY:I

    iget v6, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v4, v6

    add-int/2addr v4, v1

    invoke-virtual {v8, v2, v3, v4}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v2

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_3f

    .line 532
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v2, LObjects/CObject;->hoY:I

    add-int/2addr v3, v1

    iput v3, v2, LObjects/CObject;->hoY:I

    goto :goto_14

    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 538
    :cond_40
    :goto_14
    iput v10, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    :cond_41
    and-int/lit8 v0, v0, 0xc

    if-eqz v0, :cond_47

    .line 543
    iput v10, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 544
    iput v10, v8, LMovements/CMovePlatform;->MP_YSpeed:I

    goto/16 :goto_15

    :cond_42
    and-int/lit8 v1, v0, 0x3

    if-eqz v1, :cond_43

    and-int/lit8 v1, v0, 0xc

    if-nez v1, :cond_43

    .line 477
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoLayer:I

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoX:I

    iget v4, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v2, v4

    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoY:I

    iget v5, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v4, v5

    invoke-virtual {v8, v1, v2, v4}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v1

    const/high16 v2, -0x80000000

    if-eq v1, v2, :cond_43

    .line 479
    iput v9, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 480
    iput v10, v8, LMovements/CMovePlatform;->MP_XSpeed:I

    goto/16 :goto_15

    :cond_43
    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-eqz v0, :cond_44

    .line 487
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-eqz v0, :cond_44

    .line 489
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {v0, v3}, LAnimations/CRAni;->anim_Exist(I)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 491
    iput v10, v8, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 492
    iput v13, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 498
    :cond_44
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoLayer:I

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget v2, v8, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v1, v2

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget v4, v8, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v2, v4

    invoke-virtual {v8, v0, v1, v2}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_45

    goto :goto_15

    .line 502
    :cond_45
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v0, LObjects/CObject;->hoX:I

    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    add-int/lit8 v2, v0, 0xa

    iget v0, v8, LMovements/CMovePlatform;->MP_HTFOOT:I

    int-to-short v3, v0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, LMovements/CMovePlatform;->tst_SpritePosition(IISSZ)Z

    move-result v0

    if-nez v0, :cond_46

    .line 505
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowX:I

    sub-int v3, v0, v1

    .line 506
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhWindowY:I

    sub-int v4, v0, v1

    .line 507
    iget v0, v8, LMovements/CMovePlatform;->MP_HTFOOT:I

    add-int/2addr v0, v4

    add-int/lit8 v2, v0, -0x1

    .line 508
    new-instance v12, LServices/CPoint;

    invoke-direct {v12}, LServices/CPoint;-><init>()V

    .line 509
    iget v0, v8, LMovements/CMovePlatform;->MP_HTFOOT:I

    int-to-short v5, v0

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move v1, v3

    move-object v7, v12

    invoke-virtual/range {v0 .. v7}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    .line 511
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v12, LServices/CPoint;->x:I

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v2

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 512
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v12, LServices/CPoint;->y:I

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v2

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 513
    iput-boolean v10, v8, LMovements/CMovePlatform;->MP_NoJump:Z

    goto :goto_15

    .line 517
    :cond_46
    iput v7, v8, LMovements/CMovePlatform;->MP_Type:I

    .line 578
    :cond_47
    :goto_15
    iget v0, v8, LMovements/CMovePlatform;->MP_Type:I

    const/4 v1, 0x0

    if-eqz v0, :cond_49

    if-eq v0, v13, :cond_49

    if-ne v0, v11, :cond_48

    goto :goto_16

    .line 620
    :cond_48
    iput-object v1, v8, LMovements/CMovePlatform;->MP_ObjectUnder:LObjects/CObject;

    goto/16 :goto_18

    .line 584
    :cond_49
    :goto_16
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    if-eqz v0, :cond_4a

    .line 585
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoOiList:LRunLoop/CObjInfo;

    iget-object v0, v0, LRunLoop/CObjInfo;->oilColList:[S

    goto :goto_17

    :cond_4a
    move-object v0, v1

    .line 587
    :goto_17
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v11, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v12, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v13, v2, LObjects/CRCom;->rcImage:S

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v14, v2, LObjects/CRCom;->rcAngle:F

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v15, v2, LObjects/CRCom;->rcScaleX:F

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcScaleY:F

    iget-object v3, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoX:I

    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoY:I

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v19, v0

    invoke-virtual/range {v11 .. v19}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v2

    if-nez v2, :cond_4d

    .line 589
    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v11, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v12, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v13, v2, LObjects/CRCom;->rcImage:S

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v14, v2, LObjects/CRCom;->rcAngle:F

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v15, v2, LObjects/CRCom;->rcScaleX:F

    iget-object v2, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, v2, LObjects/CRCom;->rcScaleY:F

    iget-object v3, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoX:I

    iget-object v4, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoY:I

    add-int/lit8 v18, v4, 0x1

    move/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v19, v0

    invoke-virtual/range {v11 .. v19}, LRunLoop/CRun;->objectAllCol_IXY(LObjects/CObject;SFFFII[S)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_4d

    .line 590
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, v9, :cond_4d

    .line 592
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LObjects/CObject;

    .line 593
    iget-object v1, v8, LMovements/CMovePlatform;->MP_ObjectUnder:LObjects/CObject;

    if-eqz v1, :cond_4b

    if-eq v1, v0, :cond_4c

    .line 595
    :cond_4b
    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-short v1, v1, LObjects/CObject;->hoOi:S

    iget-short v2, v0, LObjects/CObject;->hoOi:S

    if-eq v1, v2, :cond_4c

    .line 597
    iput-object v0, v8, LMovements/CMovePlatform;->MP_ObjectUnder:LObjects/CObject;

    .line 598
    iget v1, v0, LObjects/CObject;->hoX:I

    iput v1, v8, LMovements/CMovePlatform;->MP_XObjectUnder:I

    .line 599
    iget v0, v0, LObjects/CObject;->hoY:I

    iput v0, v8, LMovements/CMovePlatform;->MP_YObjectUnder:I

    goto :goto_18

    .line 603
    :cond_4c
    iget v1, v0, LObjects/CObject;->hoX:I

    iget v2, v8, LMovements/CMovePlatform;->MP_XObjectUnder:I

    sub-int/2addr v1, v2

    .line 604
    iget v2, v0, LObjects/CObject;->hoY:I

    iget v3, v8, LMovements/CMovePlatform;->MP_YObjectUnder:I

    sub-int/2addr v2, v3

    .line 605
    iget v3, v0, LObjects/CObject;->hoX:I

    iput v3, v8, LMovements/CMovePlatform;->MP_XObjectUnder:I

    .line 606
    iget v0, v0, LObjects/CObject;->hoY:I

    iput v0, v8, LMovements/CMovePlatform;->MP_YObjectUnder:I

    .line 608
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v0, LObjects/CObject;->hoX:I

    add-int/2addr v3, v1

    iput v3, v0, LObjects/CObject;->hoX:I

    .line 609
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v0, LObjects/CObject;->hoY:I

    add-int/2addr v1, v2

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 610
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    invoke-virtual {v0, v1}, LRunLoop/CRun;->newHandle_Collisions(LObjects/CObject;)V

    .line 611
    iget-object v0, v8, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v9, v0, LObjects/CRCom;->rcChanged:Z

    goto :goto_18

    .line 615
    :cond_4d
    iput-object v1, v8, LMovements/CMovePlatform;->MP_ObjectUnder:LObjects/CObject;

    :goto_18
    return-void
.end method

.method public mpHandle_Background()V
    .locals 11

    .line 920
    invoke-virtual {p0}, LMovements/CMovePlatform;->calcMBFoot()V

    .line 921
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoLayer:I

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget v2, p0, LMovements/CMovePlatform;->MP_XMB:I

    add-int/2addr v1, v2

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoY:I

    iget v3, p0, LMovements/CMovePlatform;->MP_YMB:I

    add-int/2addr v2, v3

    invoke-virtual {p0, v0, v1, v2}, LMovements/CMovePlatform;->check_Ladder(III)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    return-void

    .line 926
    :cond_0
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v0, LObjects/CRCom;->rcAngle:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v0, LObjects/CRCom;->rcScaleY:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v7, v0, LObjects/CObject;->hoX:I

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v8, v0, LObjects/CObject;->hoY:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v1 .. v10}, LRunLoop/CRun;->colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I

    move-result v0

    if-nez v0, :cond_2

    .line 932
    iget v0, p0, LMovements/CMovePlatform;->MP_Type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget v0, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    if-gez v0, :cond_1

    return-void

    .line 935
    :cond_1
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v0, LObjects/CRCom;->rcImage:S

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v0, LObjects/CRCom;->rcAngle:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v5, v0, LObjects/CRCom;->rcScaleX:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v6, v0, LObjects/CRCom;->rcScaleY:F

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v7, v0, LObjects/CObject;->hoX:I

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v8, v0, LObjects/CObject;->hoY:I

    iget v0, p0, LMovements/CMovePlatform;->MP_HTFOOT:I

    int-to-short v9, v0

    const/4 v10, 0x1

    invoke-virtual/range {v1 .. v10}, LRunLoop/CRun;->colMask_TestObject_IXY(LObjects/CObject;SFFFIIII)I

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 938
    :cond_2
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    const/high16 v2, -0xd0000

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-short v3, v3, LObjects/CObject;->hoType:S

    const v4, 0xffff

    and-int/2addr v3, v4

    or-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, LEvents/CEventProgram;->handle_Event(LObjects/CObject;I)Z

    return-void
.end method

.method mpStopIt()V
    .locals 2

    .line 625
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput v1, v0, LObjects/CRCom;->rcSpeed:I

    .line 626
    iput v1, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 627
    iput v1, p0, LMovements/CMovePlatform;->MP_YSpeed:I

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

    .line 856
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcDir:I

    .line 857
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    sget-object v1, LMovements/CMovePlatform;->Cosinus32:[I

    aget v1, v1, p1

    mul-int v0, v0, v1

    iput v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 858
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcSpeed:I

    sget-object v1, LMovements/CMovePlatform;->Sinus32:[I

    aget p1, v1, p1

    mul-int v0, v0, p1

    iput v0, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    return-void
.end method

.method public setGravity(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 851
    iput p1, p0, LMovements/CMovePlatform;->MP_Gravity:I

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

    .line 842
    :cond_1
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcMaxSpeed:I

    shl-int/lit8 p1, p1, 0x8

    .line 844
    iget v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    if-le v0, p1, :cond_2

    .line 845
    iput p1, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 846
    :cond_2
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    return-void
.end method

.method public setSpeed(I)V
    .locals 2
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

    .line 826
    :cond_1
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcMaxSpeed:I

    if-le p1, v0, :cond_2

    .line 828
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcMaxSpeed:I

    .line 830
    :cond_2
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput p1, v0, LObjects/CRCom;->rcSpeed:I

    .line 831
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcSpeed:I

    sget-object v0, LMovements/CMovePlatform;->Cosinus32:[I

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    aget v0, v0, v1

    mul-int p1, p1, v0

    iput p1, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 832
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iget p1, p1, LObjects/CRCom;->rcSpeed:I

    sget-object v0, LMovements/CMovePlatform;->Sinus32:[I

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcDir:I

    aget v0, v0, v1

    mul-int p1, p1, v0

    iput p1, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    .line 833
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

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

    .line 800
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoX:I

    if-eq v0, p1, :cond_0

    .line 802
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoX:I

    .line 803
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 804
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 805
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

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

    .line 811
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v0, v0, LObjects/CObject;->hoY:I

    if-eq v0, p1, :cond_0

    .line 813
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iput p1, v0, LObjects/CObject;->hoY:I

    .line 814
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v0, 0x1

    iput-boolean v0, p1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 815
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 816
    iget-object p1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v0, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_0
    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method

.method public stop()V
    .locals 14

    const/4 v0, 0x0

    .line 632
    iput v0, p0, LMovements/CMovePlatform;->MP_Bounce:I

    .line 636
    iget-short v1, p0, LMovements/CMovePlatform;->rmCollisionCount:S

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v2, v2, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-short v2, v2, LRunLoop/CRun;->rh3CollisionCount:S

    if-eq v1, v2, :cond_0

    .line 638
    invoke-virtual {p0}, LMovements/CMovePlatform;->mpStopIt()V

    return-void

    .line 641
    :cond_0
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->rom:LMovements/CRMvt;

    const/4 v2, 0x1

    iput-boolean v2, v1, LMovements/CRMvt;->rmMoveFlag:Z

    .line 642
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v1, v3

    .line 643
    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v3, v4

    .line 648
    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v4, v4, LEvents/CEventProgram;->rhCurCode:I

    const/high16 v5, -0x10000

    and-int/2addr v4, v5

    const/high16 v5, -0xe0000

    const/4 v6, 0x3

    const/4 v12, 0x2

    if-eq v4, v5, :cond_7

    const/high16 v5, -0xd0000

    if-eq v4, v5, :cond_7

    const/high16 v1, -0xc0000

    if-eq v4, v1, :cond_1

    goto/16 :goto_2

    .line 653
    :cond_1
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoX:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v1, v3

    .line 654
    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoY:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v3, v4

    .line 655
    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v5, v1

    iget-object v7, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v7, v7, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v7, v3

    invoke-virtual {v4, v1, v3, v5, v7}, LRunLoop/CRun;->quadran_Out(IIII)I

    move-result v1

    .line 657
    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoX:I

    .line 658
    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v4, LObjects/CObject;->hoY:I

    and-int/lit8 v5, v1, 0x1

    if-eqz v5, :cond_2

    .line 661
    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v3, LObjects/CObject;->hoImgXSpot:I

    .line 662
    iput v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 663
    iput-boolean v2, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    :cond_2
    and-int/lit8 v5, v1, 0x2

    if-eqz v5, :cond_3

    .line 667
    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhLevelSx:I

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoImgWidth:I

    sub-int/2addr v3, v5

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v5, LObjects/CObject;->hoImgXSpot:I

    add-int/2addr v3, v5

    .line 668
    iput v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 669
    iput-boolean v2, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    :cond_3
    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_4

    .line 673
    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v2, LObjects/CObject;->hoImgYSpot:I

    .line 674
    iput v0, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    .line 675
    iput-boolean v0, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    :cond_4
    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_5

    .line 679
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v1, v1, LRunLoop/CRun;->rhLevelSy:I

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgHeight:I

    sub-int/2addr v1, v2

    iget-object v2, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v2, v2, LObjects/CObject;->hoImgYSpot:I

    add-int v4, v1, v2

    .line 680
    iput v0, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    .line 681
    iput-boolean v0, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    .line 683
    :cond_5
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iput v3, v1, LObjects/CObject;->hoX:I

    .line 684
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iput v4, v1, LObjects/CObject;->hoY:I

    .line 685
    iget v1, p0, LMovements/CMovePlatform;->MP_Type:I

    if-ne v1, v12, :cond_6

    .line 687
    iput v6, p0, LMovements/CMovePlatform;->MP_Type:I

    goto :goto_0

    .line 691
    :cond_6
    iput v0, p0, LMovements/CMovePlatform;->MP_Type:I

    .line 693
    :goto_0
    iput v0, p0, LMovements/CMovePlatform;->MP_JumpStopped:I

    return-void

    .line 697
    :cond_7
    iput-boolean v0, p0, LMovements/CMovePlatform;->MP_NoJump:Z

    .line 698
    new-instance v13, LServices/CPoint;

    invoke-direct {v13}, LServices/CPoint;-><init>()V

    .line 699
    iget v4, p0, LMovements/CMovePlatform;->MP_Type:I

    if-ne v4, v6, :cond_9

    .line 701
    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldX:I

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowX:I

    sub-int v7, v4, v5

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldY:I

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowY:I

    sub-int v8, v4, v5

    iget v4, p0, LMovements/CMovePlatform;->MP_HTFOOT:I

    int-to-short v9, v4

    const/4 v10, 0x1

    move-object v4, p0

    move v5, v1

    move v6, v3

    move-object v11, v13

    invoke-virtual/range {v4 .. v11}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    .line 703
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v13, LServices/CPoint;->x:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v3, v4

    iput v3, v1, LObjects/CObject;->hoX:I

    .line 704
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v3, v13, LServices/CPoint;->y:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v3, v4

    iput v3, v1, LObjects/CObject;->hoY:I

    .line 705
    iput v0, p0, LMovements/CMovePlatform;->MP_Type:I

    .line 706
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v1, LObjects/CRCom;->rcChanged:Z

    .line 708
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v1, LObjects/CObject;->hoX:I

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v1, LObjects/CObject;->hoY:I

    add-int/lit8 v5, v1, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, LMovements/CMovePlatform;->tst_SpritePosition(IISSZ)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 710
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iput v0, v1, LObjects/CRCom;->rcSpeed:I

    .line 711
    iput v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    goto :goto_1

    .line 715
    :cond_8
    iput v0, p0, LMovements/CMovePlatform;->MP_JumpStopped:I

    .line 716
    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v2, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    div-int/lit16 v2, v2, 0x100

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iput v2, v1, LObjects/CRCom;->rcSpeed:I

    .line 717
    iput v0, p0, LMovements/CMovePlatform;->MP_YSpeed:I

    :goto_1
    return-void

    :cond_9
    if-nez v4, :cond_b

    .line 724
    iget v4, p0, LMovements/CMovePlatform;->MP_HTFOOT:I

    sub-int v8, v3, v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v4, p0

    move v5, v1

    move v6, v3

    move v7, v1

    move-object v11, v13

    invoke-virtual/range {v4 .. v11}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 727
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->x:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 728
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->y:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 729
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    return-void

    .line 733
    :cond_a
    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldX:I

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowX:I

    sub-int v7, v4, v5

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->roc:LObjects/CRCom;

    iget v4, v4, LObjects/CRCom;->rcOldY:I

    iget-object v5, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v5, v5, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowY:I

    sub-int v8, v4, v5

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v4, p0

    move v5, v1

    move v6, v3

    move-object v11, v13

    invoke-virtual/range {v4 .. v11}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 735
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->x:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 736
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->y:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 737
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    .line 738
    invoke-virtual {p0}, LMovements/CMovePlatform;->mpStopIt()V

    return-void

    .line 742
    :cond_b
    iget v4, p0, LMovements/CMovePlatform;->MP_Type:I

    if-ne v4, v12, :cond_d

    .line 745
    iget v4, p0, LMovements/CMovePlatform;->MP_HTFOOT:I

    sub-int v8, v3, v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v4, p0

    move v5, v1

    move v6, v3

    move v7, v1

    move-object v11, v13

    invoke-virtual/range {v4 .. v11}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 748
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->x:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 749
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->y:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 750
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    return-void

    .line 753
    :cond_c
    iput v2, p0, LMovements/CMovePlatform;->MP_JumpStopped:I

    .line 754
    iput v0, p0, LMovements/CMovePlatform;->MP_XSpeed:I

    .line 756
    :cond_d
    iget v0, p0, LMovements/CMovePlatform;->MP_Type:I

    if-ne v0, v2, :cond_e

    .line 759
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldX:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    sub-int v7, v0, v4

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget v0, v0, LObjects/CRCom;->rcOldY:I

    iget-object v4, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v4, v4, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowY:I

    sub-int v8, v0, v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v4, p0

    move v5, v1

    move v6, v3

    move-object v11, v13

    invoke-virtual/range {v4 .. v11}, LMovements/CMovePlatform;->mpApproachSprite(IIIISSLServices/CPoint;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 761
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->x:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 762
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v1, v13, LServices/CPoint;->y:I

    iget-object v3, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v3, v3, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    add-int/2addr v1, v3

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 763
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    .line 764
    invoke-virtual {p0}, LMovements/CMovePlatform;->mpStopIt()V

    return-void

    .line 769
    :cond_e
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v1, v1, LObjects/CRCom;->rcOldImage:S

    iput-short v1, v0, LObjects/CRCom;->rcImage:S

    .line 770
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcOldAngle:F

    iput v1, v0, LObjects/CRCom;->rcAngle:F

    .line 771
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v4, v0, LObjects/CObject;->hoX:I

    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget v5, v0, LObjects/CObject;->hoY:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, LMovements/CMovePlatform;->tst_SpritePosition(IISSZ)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 777
    :cond_f
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcOldX:I

    iput v1, v0, LObjects/CObject;->hoX:I

    .line 778
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v1, v1, LObjects/CObject;->roc:LObjects/CRCom;

    iget v1, v1, LObjects/CRCom;->rcOldY:I

    iput v1, v0, LObjects/CObject;->hoY:I

    .line 779
    iget-object v0, p0, LMovements/CMovePlatform;->hoPtr:LObjects/CObject;

    iget-object v0, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v2, v0, LObjects/CRCom;->rcChanged:Z

    :goto_2
    return-void
.end method
