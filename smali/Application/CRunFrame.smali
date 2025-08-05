.class public LApplication/CRunFrame;
.super Ljava/lang/Object;
.source "CRunFrame.java"


# static fields
.field public static final ANDROIDFOPT_ADBOTTOM:I = 0x80

.field public static final ANDROIDFOPT_ADOVERFRAME:I = 0x100

.field public static final ANDROIDFOPT_FRAMEAD:I = 0x40

.field public static final ANDROIDFOPT_JOYSTICK_DPAD:I = 0x200

.field public static final IPHONEOPT_IPHONEFRAMEIAD:I = 0x20

.field public static final IPHONEOPT_JOYSTICK_FIRE1:I = 0x1

.field public static final IPHONEOPT_JOYSTICK_FIRE2:I = 0x2

.field public static final IPHONEOPT_JOYSTICK_LEFTHAND:I = 0x4

.field public static final IPHONEOPT_MULTITOUCH:I = 0x8

.field public static final IPHONEOPT_SCREENLOCKING:I = 0x10

.field public static final JOYSTICK_ACCELEROMETER:I = 0x2

.field public static final JOYSTICK_EXT:I = 0x3

.field public static final JOYSTICK_NONE:I = 0x0

.field public static final JOYSTICK_TOUCH:I = 0x1

.field public static final LEF_DISPLAYNAME:I = 0x1

.field public static final LEF_GRABDESKTOP:I = 0x2

.field public static final LEF_KEEPDISPLAY:I = 0x4

.field public static final LEF_NOSURFACE:I = 0x800

.field public static final LEF_RESIZEATSTART:I = 0x100

.field public static final LEF_TIMEDMVTS:I = 0x8000

.field public static final LEF_TOTALCOLMASK:I = 0x20


# instance fields
.field public LOList:LFrame/CLOList;

.field app:LApplication/CRunApp;

.field public colMask:LSprites/CColMask;

.field public dwColMaskBits:I

.field public evtProg:LEvents/CEventProgram;

.field public fade:Z

.field public fadeIn:LTransitions/CTransitionData;

.field public fadeOut:LTransitions/CTransitionData;

.field public fadeTimerDelta:J

.field public fadeVblDelta:I

.field public frameAlpha:I

.field public frameInkEffect:I

.field public frameInkEffectParam:I

.field public frameName:Ljava/lang/String;

.field public frame_number:I

.field public haveUpdatedViewport:Z

.field public iPhoneOptions:S

.field public joystick:S

.field public keyTimeOut:I

.field public layers:[LFrame/CLayer;

.field public leBackground:I

.field public leEditWinHeight:I

.field public leEditWinWidth:I

.field public leFlags:I

.field public leHeight:I

.field public leLastScrlX:I

.field public leLastScrlY:I

.field public leVirtualRect:LServices/CRect;

.field public leWidth:I

.field public leX:I

.field public leY:I

.field public levelQuit:I

.field public m_dwMvtTimerBase:I

.field public m_wRandomSeed:S

.field public maxObjects:S

.field public nLayers:I

.field public pTrans:LTransitions/CTrans;

.field public rhOK:Z

.field public rhPtr:LRunLoop/CRun;

.field public startLeX:I

.field public startLeY:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, LApplication/CRunFrame;->frameName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 126
    iput-boolean v1, p0, LApplication/CRunFrame;->fade:Z

    .line 134
    iput-object v0, p0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    .line 136
    iput v1, p0, LApplication/CRunFrame;->frameAlpha:I

    const/16 v2, 0x1f4

    .line 137
    iput v2, p0, LApplication/CRunFrame;->keyTimeOut:I

    .line 141
    iput v1, p0, LApplication/CRunFrame;->frameInkEffect:I

    .line 142
    iput v1, p0, LApplication/CRunFrame;->frameInkEffectParam:I

    .line 145
    iput-object v0, p0, LApplication/CRunFrame;->fadeIn:LTransitions/CTransitionData;

    .line 146
    iput-object v0, p0, LApplication/CRunFrame;->fadeOut:LTransitions/CTransitionData;

    .line 147
    iput-object v0, p0, LApplication/CRunFrame;->pTrans:LTransitions/CTrans;

    .line 149
    iput-boolean v1, p0, LApplication/CRunFrame;->haveUpdatedViewport:Z

    return-void
.end method

.method public constructor <init>(LApplication/CRunApp;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pApp"
        }
    .end annotation

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, LApplication/CRunFrame;->frameName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 126
    iput-boolean v1, p0, LApplication/CRunFrame;->fade:Z

    .line 134
    iput-object v0, p0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    .line 136
    iput v1, p0, LApplication/CRunFrame;->frameAlpha:I

    const/16 v2, 0x1f4

    .line 137
    iput v2, p0, LApplication/CRunFrame;->keyTimeOut:I

    .line 141
    iput v1, p0, LApplication/CRunFrame;->frameInkEffect:I

    .line 142
    iput v1, p0, LApplication/CRunFrame;->frameInkEffectParam:I

    .line 145
    iput-object v0, p0, LApplication/CRunFrame;->fadeIn:LTransitions/CTransitionData;

    .line 146
    iput-object v0, p0, LApplication/CRunFrame;->fadeOut:LTransitions/CTransitionData;

    .line 147
    iput-object v0, p0, LApplication/CRunFrame;->pTrans:LTransitions/CTrans;

    .line 149
    iput-boolean v1, p0, LApplication/CRunFrame;->haveUpdatedViewport:Z

    .line 157
    iput-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public bkdCol_TestPoint(IIII)Z
    .locals 10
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
            "nPlane"
        }
    .end annotation

    const/16 v0, 0xa

    const/16 v1, 0x9

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne p3, v4, :cond_6

    .line 2417
    iget-object v4, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v4, v4, v3

    .line 2418
    iget v5, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_0

    iget v4, v4, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v4, v4, 0x60

    if-eqz v4, :cond_0

    .line 2429
    invoke-virtual {p0, p1, p2, v3, p4}, LApplication/CRunFrame;->bkdLevObjCol_TestPoint(IIII)Z

    move-result p1

    return p1

    .line 2434
    :cond_0
    iget-object v4, p0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v4, :cond_1

    invoke-virtual {v4, p1, p2, p4}, LSprites/CColMask;->testPoint(III)Z

    move-result v4

    if-eqz v4, :cond_1

    return v2

    .line 2442
    :cond_1
    iget v4, p0, LApplication/CRunFrame;->nLayers:I

    if-ne v4, v2, :cond_2

    return v3

    .line 2448
    :cond_2
    iget v4, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_3

    .line 2451
    invoke-virtual {p0, p1, p2, p3, p4}, LApplication/CRunFrame;->bkdLevObjCol_TestPoint(IIII)Z

    move-result p1

    return p1

    :cond_3
    if-ne p4, v2, :cond_4

    const/16 v9, 0xa

    goto :goto_0

    :cond_4
    const/16 v9, 0x9

    .line 2466
    :goto_0
    iget-object p4, p0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v4, p4, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v5, 0x0

    int-to-short v6, p3

    move v7, p1

    move v8, p2

    invoke-virtual/range {v4 .. v9}, LSprites/CSpriteGen;->spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object p1

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    :goto_1
    return v2

    :cond_6
    if-nez p3, :cond_9

    .line 2474
    iget-object p3, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object p3, p3, v3

    .line 2475
    iget v0, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_7

    iget p3, p3, LFrame/CLayer;->dwOptions:I

    and-int/lit8 p3, p3, 0x60

    if-eqz p3, :cond_7

    .line 2486
    invoke-virtual {p0, p1, p2, v3, p4}, LApplication/CRunFrame;->bkdLevObjCol_TestPoint(IIII)Z

    move-result p1

    return p1

    .line 2491
    :cond_7
    iget-object p3, p0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz p3, :cond_8

    invoke-virtual {p3, p1, p2, p4}, LSprites/CColMask;->testPoint(III)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    const/4 v2, 0x0

    :goto_2
    return v2

    .line 2496
    :cond_9
    iget v4, p0, LApplication/CRunFrame;->nLayers:I

    if-ne v4, v2, :cond_a

    return v3

    .line 2502
    :cond_a
    iget v4, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_b

    .line 2505
    invoke-virtual {p0, p1, p2, p3, p4}, LApplication/CRunFrame;->bkdLevObjCol_TestPoint(IIII)Z

    move-result p1

    return p1

    :cond_b
    if-ne p4, v2, :cond_c

    const/16 v9, 0xa

    goto :goto_3

    :cond_c
    const/16 v9, 0x9

    .line 2519
    :goto_3
    iget-object p3, p0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v4, p3, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v5, 0x0

    const/4 v6, -0x1

    move v7, p1

    move v8, p2

    invoke-virtual/range {v4 .. v9}, LSprites/CSpriteGen;->spriteCol_TestPoint(LSprites/CSprite;SIII)LSprites/CSprite;

    move-result-object p1

    if-eqz p1, :cond_d

    goto :goto_4

    :cond_d
    const/4 v2, 0x0

    :goto_4
    return v2
.end method

.method public bkdCol_TestRect(IIIIII)Z
    .locals 17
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
            "x",
            "y",
            "nWidth",
            "nHeight",
            "nLayer",
            "nPlane"
        }
    .end annotation

    move-object/from16 v7, p0

    move/from16 v0, p5

    move/from16 v8, p6

    const/16 v9, 0xa

    const/16 v10, 0x9

    const/16 v16, 0x0

    const/4 v15, 0x1

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 2538
    iget-object v1, v7, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v1, v16

    .line 2539
    iget v2, v7, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_0

    iget v1, v1, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v1, v1, 0x60

    if-eqz v1, :cond_0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v6, p6

    .line 2550
    invoke-virtual/range {v0 .. v6}, LApplication/CRunFrame;->bkdLevObjCol_TestRect(IIIIII)Z

    move-result v0

    return v0

    .line 2555
    :cond_0
    iget-object v1, v7, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_1

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p6

    invoke-virtual/range {v1 .. v6}, LSprites/CColMask;->testRect(IIIII)Z

    move-result v1

    if-eqz v1, :cond_1

    return v15

    .line 2563
    :cond_1
    iget v1, v7, LApplication/CRunFrame;->nLayers:I

    if-ne v1, v15, :cond_2

    return v16

    .line 2569
    :cond_2
    iget v1, v7, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_3

    .line 2580
    invoke-virtual/range {p0 .. p6}, LApplication/CRunFrame;->bkdLevObjCol_TestRect(IIIIII)Z

    move-result v0

    return v0

    :cond_3
    if-ne v8, v15, :cond_4

    const/16 v1, 0xa

    goto :goto_0

    :cond_4
    const/16 v1, 0x9

    .line 2603
    :goto_0
    iget-object v2, v7, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v8, v2, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v9, 0x0

    move/from16 v10, p5

    move/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    const/4 v6, 0x1

    move v15, v1

    invoke-virtual/range {v8 .. v15}, LSprites/CSpriteGen;->spriteCol_TestRect(LSprites/CSprite;IIIIII)LSprites/CSprite;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v16, 0x1

    :cond_5
    return v16

    :cond_6
    const/4 v6, 0x1

    if-nez v0, :cond_9

    .line 2611
    iget-object v0, v7, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v0, v0, v16

    .line 2612
    iget v1, v7, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_7

    iget v0, v0, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v0, v0, 0x60

    if-eqz v0, :cond_7

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v6, p6

    .line 2623
    invoke-virtual/range {v0 .. v6}, LApplication/CRunFrame;->bkdLevObjCol_TestRect(IIIIII)Z

    move-result v0

    return v0

    .line 2636
    :cond_7
    iget-object v0, v7, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v0, :cond_8

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p6

    invoke-virtual/range {v0 .. v5}, LSprites/CColMask;->testRect(IIIII)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v16, 0x1

    :cond_8
    return v16

    .line 2641
    :cond_9
    iget v1, v7, LApplication/CRunFrame;->nLayers:I

    if-ne v1, v6, :cond_a

    return v16

    .line 2647
    :cond_a
    iget v1, v7, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_b

    .line 2658
    invoke-virtual/range {p0 .. p6}, LApplication/CRunFrame;->bkdLevObjCol_TestRect(IIIIII)Z

    move-result v0

    return v0

    :cond_b
    if-ne v8, v6, :cond_c

    const/16 v15, 0xa

    goto :goto_1

    :cond_c
    const/16 v15, 0x9

    .line 2672
    :goto_1
    iget-object v0, v7, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v8, v0, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    const/4 v9, 0x0

    const/4 v10, -0x1

    move/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    invoke-virtual/range {v8 .. v15}, LSprites/CSpriteGen;->spriteCol_TestRect(LSprites/CSprite;IIIIII)LSprites/CSprite;

    move-result-object v0

    if-eqz v0, :cond_d

    const/16 v16, 0x1

    :cond_d
    return v16
.end method

.method public bkdCol_TestSprite(LSprites/CSprite;IIIFFFII)Z
    .locals 13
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
            "pSpr",
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "subHt",
            "nPlane"
        }
    .end annotation

    move-object v10, p0

    move v0, p2

    move-object v1, p1

    .line 2678
    iget-short v2, v1, LSprites/CSprite;->sprLayer:S

    div-int/lit8 v2, v2, 0x2

    const/4 v11, 0x0

    if-nez v2, :cond_1

    .line 2686
    iget-object v2, v10, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v2, v2, v11

    .line 2687
    iget v3, v10, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_0

    iget v2, v2, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v2, v2, 0x60

    if-eqz v2, :cond_0

    int-to-short v2, v0

    move-object v0, p0

    move-object v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    .line 2698
    invoke-virtual/range {v0 .. v9}, LApplication/CRunFrame;->bkdLevObjCol_TestSprite(LSprites/CSprite;SIIFFFII)Z

    move-result v0

    return v0

    :cond_0
    int-to-short v2, v0

    move-object v0, p0

    move-object v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    .line 2711
    invoke-virtual/range {v0 .. v9}, LApplication/CRunFrame;->colMask_TestSprite(LSprites/CSprite;IIIFFFII)Z

    move-result v0

    return v0

    .line 2716
    :cond_1
    iget v2, v10, LApplication/CRunFrame;->nLayers:I

    const/4 v12, 0x1

    if-ne v2, v12, :cond_2

    return v11

    .line 2722
    :cond_2
    iget v2, v10, LApplication/CRunFrame;->leFlags:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_3

    int-to-short v2, v0

    move-object v0, p0

    move-object v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    .line 2733
    invoke-virtual/range {v0 .. v9}, LApplication/CRunFrame;->bkdLevObjCol_TestSprite(LSprites/CSprite;SIIFFFII)Z

    move-result v0

    return v0

    :cond_3
    move/from16 v2, p9

    if-ne v2, v12, :cond_4

    const/16 v2, 0xa

    const/16 v9, 0xa

    goto :goto_0

    :cond_4
    const/16 v2, 0x9

    const/16 v9, 0x9

    .line 2747
    :goto_0
    iget-object v2, v10, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    int-to-short v3, v0

    move-object v0, v2

    move-object v1, p1

    move v2, v3

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, LSprites/CSpriteGen;->spriteCol_TestSprite(LSprites/CSprite;SIIFFFII)LSprites/CSprite;

    move-result-object v0

    if-eqz v0, :cond_5

    const/4 v11, 0x1

    :cond_5
    return v11
.end method

.method public bkdLevObjCol_TestPoint(IIII)Z
    .locals 35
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
            "nTestLayer",
            "nPlane"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 453
    new-instance v4, LServices/CRect;

    invoke-direct {v4}, LServices/CRect;-><init>()V

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v3, v5, :cond_0

    .line 460
    iget v3, v0, LApplication/CRunFrame;->nLayers:I

    sub-int/2addr v3, v7

    move v5, v3

    const/4 v3, 0x1

    goto :goto_0

    .line 464
    :cond_0
    iget v5, v0, LApplication/CRunFrame;->nLayers:I

    if-lt v3, v5, :cond_1

    return v6

    :cond_1
    move v5, v3

    .line 471
    :goto_0
    iget v8, v0, LApplication/CRunFrame;->leWidth:I

    .line 472
    iget v9, v0, LApplication/CRunFrame;->leHeight:I

    :goto_1
    if-gt v3, v5, :cond_5b

    .line 476
    iget-object v10, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v10, v10, v3

    .line 478
    iget v11, v10, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v11, v11, 0x20

    if-eqz v11, :cond_2

    const/4 v11, 0x1

    goto :goto_2

    :cond_2
    const/4 v11, 0x0

    .line 479
    :goto_2
    iget v12, v10, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v12, v12, 0x40

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v12, 0x0

    :goto_3
    or-int v13, v11, v12

    .line 484
    iget v14, v0, LApplication/CRunFrame;->leX:I

    .line 485
    iget v15, v0, LApplication/CRunFrame;->leY:I

    .line 486
    iget v6, v10, LFrame/CLayer;->dwOptions:I

    const/4 v7, 0x3

    and-int/2addr v6, v7

    const/4 v7, 0x2

    if-eqz v6, :cond_5

    .line 488
    iget v6, v10, LFrame/CLayer;->dwOptions:I

    const/16 v16, 0x1

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_4

    int-to-float v6, v14

    .line 490
    iget v14, v10, LFrame/CLayer;->xCoef:F

    mul-float v6, v6, v14

    float-to-int v14, v6

    .line 492
    :cond_4
    iget v6, v10, LFrame/CLayer;->dwOptions:I

    and-int/2addr v6, v7

    if-eqz v6, :cond_5

    int-to-float v6, v15

    .line 494
    iget v15, v10, LFrame/CLayer;->yCoef:F

    mul-float v6, v6, v15

    float-to-int v15, v6

    .line 499
    :cond_5
    iget v6, v10, LFrame/CLayer;->x:I

    add-int/2addr v14, v6

    .line 500
    iget v6, v10, LFrame/CLayer;->y:I

    add-int/2addr v15, v6

    if-eqz v11, :cond_6

    .line 505
    rem-int/2addr v14, v8

    :cond_6
    if-eqz v12, :cond_7

    .line 509
    rem-int/2addr v15, v9

    .line 515
    :cond_7
    iget v6, v10, LFrame/CLayer;->nBkdLOs:I

    const/16 v17, 0x0

    if-nez v13, :cond_8

    .line 527
    iget-object v7, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v7, v3}, LRunLoop/CRun;->getLayerZones(I)LServices/CArrayList;

    move-result-object v7

    move/from16 v19, v5

    .line 530
    iget-object v5, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leWidth:I

    add-int/lit16 v5, v5, 0x200

    const/16 v16, 0x1

    add-int/lit8 v5, v5, -0x1

    div-int/lit16 v5, v5, 0x200

    const/16 v18, 0x2

    add-int/lit8 v5, v5, 0x2

    move/from16 v20, v5

    .line 531
    iget-object v5, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v5, v5, LApplication/CRunFrame;->leHeight:I

    add-int/lit16 v5, v5, 0x200

    add-int/lit8 v5, v5, -0x1

    div-int/lit16 v5, v5, 0x200

    add-int/lit8 v5, v5, 0x2

    goto :goto_4

    :cond_8
    move/from16 v19, v5

    const/16 v16, 0x1

    move-object/from16 v7, v17

    const/4 v5, 0x0

    const/16 v20, 0x0

    :goto_4
    if-eqz v7, :cond_c

    add-int v6, v2, v15

    if-ltz v6, :cond_9

    .line 539
    div-int/lit16 v6, v6, 0x200

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, -0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_5
    add-int v6, v1, v14

    if-ltz v6, :cond_a

    .line 542
    div-int/lit16 v6, v6, 0x200

    add-int/lit8 v6, v6, 0x1

    move/from16 v21, v3

    add-int/lit8 v3, v20, -0x1

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_6

    :cond_a
    move/from16 v21, v3

    const/4 v3, 0x0

    :goto_6
    mul-int v5, v5, v20

    add-int/2addr v5, v3

    .line 545
    invoke-virtual {v7, v5}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LServices/CArrayList;

    if-eqz v3, :cond_b

    .line 547
    invoke-virtual {v3}, LServices/CArrayList;->size()I

    move-result v6

    goto :goto_7

    :cond_b
    const/4 v6, 0x0

    goto :goto_7

    :cond_c
    move/from16 v21, v3

    move-object/from16 v3, v17

    :goto_7
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v20, 0x0

    :goto_8
    if-ge v7, v6, :cond_37

    .line 554
    iget-object v2, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    move/from16 v23, v6

    iget v6, v10, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v6, v7

    int-to-short v6, v6

    invoke-virtual {v2, v6}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v2

    if-eqz v3, :cond_d

    .line 558
    iget-object v2, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v3, v7}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->shortValue()S

    move-result v6

    invoke-virtual {v2, v6}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v2

    .line 560
    :cond_d
    iget-object v6, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->OIList:LOI/COIList;

    move-object/from16 v24, v3

    iget-short v3, v2, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v6, v3}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v3

    if-eqz v3, :cond_34

    .line 561
    iget-object v6, v3, LOI/COI;->oiOC:LOI/COC;

    if-nez v6, :cond_e

    goto/16 :goto_17

    .line 566
    :cond_e
    iget-object v6, v3, LOI/COI;->oiOC:LOI/COC;

    .line 567
    iget-short v3, v3, LOI/COI;->oiType:S

    move-object/from16 v25, v10

    .line 570
    iget v10, v2, LFrame/CLO;->loX:I

    sub-int/2addr v10, v14

    iput v10, v4, LServices/CRect;->left:I

    .line 571
    iget v10, v2, LFrame/CLO;->loY:I

    sub-int/2addr v10, v15

    iput v10, v4, LServices/CRect;->top:I

    const/4 v10, 0x2

    if-ge v3, v10, :cond_11

    .line 576
    iget-short v2, v6, LOI/COC;->ocObstacleType:S

    if-eqz v2, :cond_10

    const/4 v10, 0x3

    if-eq v2, v10, :cond_10

    const/4 v10, 0x4

    if-ne v2, v10, :cond_f

    goto :goto_9

    .line 582
    :cond_f
    iget-short v10, v6, LOI/COC;->ocColMode:S

    move/from16 v22, v2

    .line 583
    iget v2, v4, LServices/CRect;->left:I

    move/from16 v26, v10

    iget v10, v6, LOI/COC;->ocCx:I

    add-int/2addr v2, v10

    iput v2, v4, LServices/CRect;->right:I

    .line 584
    iget v2, v4, LServices/CRect;->top:I

    iget v10, v6, LOI/COC;->ocCy:I

    add-int/2addr v2, v10

    iput v2, v4, LServices/CRect;->bottom:I

    move/from16 v27, v14

    move/from16 v2, v22

    move/from16 v10, v26

    move/from16 v22, v7

    move/from16 v26, v15

    move-object/from16 v7, v17

    goto :goto_b

    :cond_10
    :goto_9
    move/from16 v22, v7

    goto/16 :goto_18

    .line 588
    :cond_11
    move-object v10, v6

    check-cast v10, LOI/CObjectCommon;

    move/from16 v26, v15

    .line 590
    iget v15, v10, LOI/CObjectCommon;->ocOEFlags:I

    const/16 v18, 0x2

    and-int/lit8 v15, v15, 0x2

    if-eqz v15, :cond_33

    iget-object v15, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-short v2, v2, LFrame/CLO;->loHandle:S

    invoke-virtual {v15, v2}, LRunLoop/CRun;->find_HeaderObject(S)LObjects/CObject;

    move-result-object v2

    if-nez v2, :cond_12

    goto/16 :goto_16

    .line 594
    :cond_12
    iget-short v15, v10, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v15, v15, 0x30

    move/from16 v27, v14

    const/4 v14, 0x4

    shr-int/2addr v15, v14

    if-eqz v15, :cond_32

    move/from16 v22, v7

    const/4 v7, 0x3

    if-eq v15, v7, :cond_35

    if-ne v15, v14, :cond_13

    goto/16 :goto_19

    .line 600
    :cond_13
    iget-short v7, v10, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v7, v14

    if-eqz v7, :cond_14

    const/4 v7, 0x1

    goto :goto_a

    :cond_14
    const/4 v7, 0x0

    .line 601
    :goto_a
    iget v10, v2, LObjects/CObject;->hoX:I

    iget v14, v0, LApplication/CRunFrame;->leX:I

    sub-int/2addr v10, v14

    iget v14, v2, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v10, v14

    iput v10, v4, LServices/CRect;->left:I

    .line 602
    iget v10, v2, LObjects/CObject;->hoY:I

    iget v14, v0, LApplication/CRunFrame;->leY:I

    sub-int/2addr v10, v14

    iget v14, v2, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v10, v14

    iput v10, v4, LServices/CRect;->top:I

    .line 603
    iget v10, v4, LServices/CRect;->left:I

    iget v14, v2, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v10, v14

    iput v10, v4, LServices/CRect;->right:I

    .line 604
    iget v10, v4, LServices/CRect;->top:I

    iget v14, v2, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v10, v14

    iput v10, v4, LServices/CRect;->bottom:I

    move v10, v7

    move-object v7, v2

    move v2, v15

    :goto_b
    if-eqz v13, :cond_27

    if-eqz v5, :cond_21

    const/4 v14, 0x1

    if-eq v5, v14, :cond_1d

    const/4 v14, 0x2

    if-eq v5, v14, :cond_1a

    const/4 v14, 0x3

    if-eq v5, v14, :cond_15

    goto/16 :goto_12

    .line 696
    :cond_15
    iget v5, v4, LServices/CRect;->left:I

    if-gez v5, :cond_16

    .line 699
    iget v5, v4, LServices/CRect;->left:I

    add-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->left:I

    .line 700
    iget v5, v4, LServices/CRect;->right:I

    add-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->right:I

    goto :goto_c

    .line 702
    :cond_16
    iget v5, v4, LServices/CRect;->right:I

    if-le v5, v8, :cond_17

    .line 705
    iget v5, v4, LServices/CRect;->left:I

    sub-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->left:I

    .line 706
    iget v5, v4, LServices/CRect;->right:I

    sub-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->right:I

    .line 708
    :cond_17
    :goto_c
    iget v5, v4, LServices/CRect;->top:I

    if-gez v5, :cond_18

    .line 711
    iget v5, v4, LServices/CRect;->top:I

    add-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->top:I

    .line 712
    iget v5, v4, LServices/CRect;->bottom:I

    add-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->bottom:I

    goto :goto_d

    .line 714
    :cond_18
    iget v5, v4, LServices/CRect;->bottom:I

    if-le v5, v9, :cond_19

    .line 717
    iget v5, v4, LServices/CRect;->top:I

    sub-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->top:I

    .line 718
    iget v5, v4, LServices/CRect;->bottom:I

    sub-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->bottom:I

    :cond_19
    :goto_d
    and-int/lit8 v5, v20, -0x5

    goto/16 :goto_11

    .line 669
    :cond_1a
    iget v5, v4, LServices/CRect;->top:I

    if-gez v5, :cond_1b

    .line 672
    iget v5, v4, LServices/CRect;->top:I

    add-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->top:I

    .line 673
    iget v5, v4, LServices/CRect;->bottom:I

    add-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->bottom:I

    goto :goto_e

    .line 675
    :cond_1b
    iget v5, v4, LServices/CRect;->bottom:I

    if-le v5, v9, :cond_1c

    .line 678
    iget v5, v4, LServices/CRect;->top:I

    sub-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->top:I

    .line 679
    iget v5, v4, LServices/CRect;->bottom:I

    sub-int/2addr v5, v9

    iput v5, v4, LServices/CRect;->bottom:I

    :cond_1c
    :goto_e
    and-int/lit8 v5, v20, -0x3

    and-int/lit8 v14, v5, 0x1

    if-eqz v14, :cond_20

    goto :goto_10

    .line 642
    :cond_1d
    iget v5, v4, LServices/CRect;->left:I

    if-gez v5, :cond_1e

    .line 645
    iget v5, v4, LServices/CRect;->left:I

    add-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->left:I

    .line 646
    iget v5, v4, LServices/CRect;->right:I

    add-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->right:I

    goto :goto_f

    .line 648
    :cond_1e
    iget v5, v4, LServices/CRect;->right:I

    if-le v5, v8, :cond_1f

    .line 651
    iget v5, v4, LServices/CRect;->left:I

    sub-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->left:I

    .line 652
    iget v5, v4, LServices/CRect;->right:I

    sub-int/2addr v5, v8

    iput v5, v4, LServices/CRect;->right:I

    :cond_1f
    :goto_f
    and-int/lit8 v5, v20, -0x2

    and-int/lit8 v14, v5, 0x2

    if-eqz v14, :cond_20

    goto :goto_11

    :cond_20
    move/from16 v20, v5

    const/4 v5, 0x0

    goto :goto_12

    :cond_21
    if-eqz v11, :cond_25

    .line 615
    iget v14, v4, LServices/CRect;->left:I

    if-ltz v14, :cond_22

    iget v14, v4, LServices/CRect;->right:I

    if-le v14, v8, :cond_25

    :cond_22
    if-eqz v12, :cond_24

    .line 618
    iget v5, v4, LServices/CRect;->top:I

    if-ltz v5, :cond_23

    iget v5, v4, LServices/CRect;->bottom:I

    if-le v5, v9, :cond_24

    :cond_23
    or-int/lit8 v5, v20, 0x7

    move/from16 v20, v5

    const/4 v5, 0x3

    goto :goto_12

    :cond_24
    or-int/lit8 v5, v20, 0x1

    :goto_10
    move/from16 v20, v5

    const/4 v5, 0x1

    goto :goto_12

    :cond_25
    if-eqz v12, :cond_27

    .line 632
    iget v14, v4, LServices/CRect;->top:I

    if-ltz v14, :cond_26

    iget v14, v4, LServices/CRect;->bottom:I

    if-le v14, v9, :cond_27

    :cond_26
    or-int/lit8 v5, v20, 0x2

    :goto_11
    move/from16 v20, v5

    const/4 v5, 0x2

    .line 732
    :cond_27
    :goto_12
    iget v14, v4, LServices/CRect;->left:I

    if-lt v1, v14, :cond_30

    iget v14, v4, LServices/CRect;->top:I

    move/from16 v15, p2

    if-ge v15, v14, :cond_28

    goto :goto_15

    .line 738
    :cond_28
    iget v14, v4, LServices/CRect;->right:I

    if-ge v1, v14, :cond_31

    iget v14, v4, LServices/CRect;->bottom:I

    if-lt v15, v14, :cond_29

    goto :goto_15

    :cond_29
    const/4 v14, 0x2

    if-ne v2, v14, :cond_2a

    if-nez p4, :cond_2a

    goto :goto_15

    :cond_2a
    if-eqz v10, :cond_2b

    const/4 v10, 0x1

    return v10

    :cond_2b
    if-ne v2, v14, :cond_2c

    const/4 v2, 0x1

    goto :goto_13

    :cond_2c
    const/4 v2, 0x0

    :goto_13
    if-ge v3, v14, :cond_2e

    .line 769
    iget-object v3, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    check-cast v6, LOI/COCBackground;

    iget-short v6, v6, LOI/COCBackground;->ocImage:S

    invoke-virtual {v3, v6}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v28

    if-eqz v28, :cond_2d

    const/16 v30, 0x0

    const-wide/high16 v31, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v33, 0x3ff0000000000000L    # 1.0

    move/from16 v29, v2

    .line 771
    invoke-virtual/range {v28 .. v34}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v2

    goto :goto_14

    :cond_2d
    move-object/from16 v2, v17

    goto :goto_14

    .line 775
    :cond_2e
    invoke-virtual {v7, v2}, LObjects/CObject;->getCollisionMask(I)LSprites/CMask;

    move-result-object v2

    :goto_14
    if-nez v2, :cond_2f

    const/4 v3, 0x1

    return v3

    :cond_2f
    const/4 v3, 0x1

    if-eqz v2, :cond_31

    .line 782
    iget v6, v4, LServices/CRect;->left:I

    sub-int v6, v1, v6

    iget v7, v4, LServices/CRect;->top:I

    sub-int v7, v15, v7

    invoke-virtual {v2, v6, v7}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_31

    return v3

    :cond_30
    move/from16 v15, p2

    :cond_31
    :goto_15
    if-eqz v20, :cond_36

    add-int/lit8 v7, v22, -0x1

    goto :goto_1b

    :cond_32
    move/from16 v15, p2

    move/from16 v22, v7

    goto :goto_1a

    :cond_33
    :goto_16
    move/from16 v15, p2

    move/from16 v22, v7

    move/from16 v27, v14

    goto :goto_1a

    :cond_34
    :goto_17
    move/from16 v22, v7

    move-object/from16 v25, v10

    :goto_18
    move/from16 v27, v14

    move/from16 v26, v15

    :cond_35
    :goto_19
    move/from16 v15, p2

    :cond_36
    :goto_1a
    move/from16 v7, v22

    :goto_1b
    const/4 v2, 0x1

    add-int/2addr v7, v2

    move/from16 v6, v23

    move-object/from16 v3, v24

    move-object/from16 v10, v25

    move/from16 v15, v26

    move/from16 v14, v27

    goto/16 :goto_8

    :cond_37
    move-object v2, v10

    move/from16 v27, v14

    move/from16 v26, v15

    const/4 v3, 0x4

    move/from16 v15, p2

    .line 796
    iget-object v5, v2, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v5, :cond_5a

    .line 803
    iget-object v5, v2, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_1c
    if-ge v7, v5, :cond_5a

    .line 806
    iget-object v14, v2, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LRunLoop/CBkd2;

    if-nez v14, :cond_38

    goto/16 :goto_28

    .line 812
    :cond_38
    iget v3, v14, LRunLoop/CBkd2;->x:I

    sub-int v3, v3, v27

    iput v3, v4, LServices/CRect;->left:I

    .line 813
    iget v3, v14, LRunLoop/CBkd2;->y:I

    sub-int v3, v3, v26

    iput v3, v4, LServices/CRect;->top:I

    .line 815
    iget-short v3, v14, LRunLoop/CBkd2;->obstacleType:S

    if-eqz v3, :cond_57

    move-object/from16 v25, v2

    const/4 v2, 0x3

    if-eq v3, v2, :cond_58

    const/4 v2, 0x4

    if-ne v3, v2, :cond_39

    goto/16 :goto_29

    .line 820
    :cond_39
    iget-short v2, v14, LRunLoop/CBkd2;->colMode:S

    move/from16 v17, v5

    if-nez v2, :cond_3a

    const/4 v2, 0x1

    goto :goto_1d

    :cond_3a
    const/4 v2, 0x0

    .line 823
    :goto_1d
    iget v5, v4, LServices/CRect;->left:I

    move/from16 v20, v7

    iget v7, v14, LRunLoop/CBkd2;->width:I

    add-int/2addr v5, v7

    iput v5, v4, LServices/CRect;->right:I

    .line 824
    iget v5, v4, LServices/CRect;->top:I

    iget v7, v14, LRunLoop/CBkd2;->height:I

    add-int/2addr v5, v7

    iput v5, v4, LServices/CRect;->bottom:I

    if-eqz v13, :cond_4d

    if-eqz v6, :cond_47

    const/4 v5, 0x1

    if-eq v6, v5, :cond_43

    const/4 v5, 0x2

    if-eq v6, v5, :cond_40

    const/4 v5, 0x3

    if-eq v6, v5, :cond_3b

    goto/16 :goto_24

    .line 915
    :cond_3b
    iget v6, v4, LServices/CRect;->left:I

    if-gez v6, :cond_3c

    .line 918
    iget v6, v4, LServices/CRect;->left:I

    add-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->left:I

    .line 919
    iget v6, v4, LServices/CRect;->right:I

    add-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->right:I

    goto :goto_1e

    .line 921
    :cond_3c
    iget v6, v4, LServices/CRect;->right:I

    if-le v6, v8, :cond_3d

    .line 924
    iget v6, v4, LServices/CRect;->left:I

    sub-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->left:I

    .line 925
    iget v6, v4, LServices/CRect;->right:I

    sub-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->right:I

    .line 927
    :cond_3d
    :goto_1e
    iget v6, v4, LServices/CRect;->top:I

    if-gez v6, :cond_3e

    .line 930
    iget v6, v4, LServices/CRect;->top:I

    add-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->top:I

    .line 931
    iget v6, v4, LServices/CRect;->bottom:I

    add-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->bottom:I

    goto :goto_1f

    .line 933
    :cond_3e
    iget v6, v4, LServices/CRect;->bottom:I

    if-le v6, v9, :cond_3f

    .line 936
    iget v6, v4, LServices/CRect;->top:I

    sub-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->top:I

    .line 937
    iget v6, v4, LServices/CRect;->bottom:I

    sub-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->bottom:I

    :cond_3f
    :goto_1f
    and-int/lit8 v6, v10, -0x5

    goto/16 :goto_23

    :cond_40
    const/4 v5, 0x3

    .line 888
    iget v6, v4, LServices/CRect;->top:I

    if-gez v6, :cond_41

    .line 891
    iget v6, v4, LServices/CRect;->top:I

    add-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->top:I

    .line 892
    iget v6, v4, LServices/CRect;->bottom:I

    add-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->bottom:I

    goto :goto_20

    .line 894
    :cond_41
    iget v6, v4, LServices/CRect;->bottom:I

    if-le v6, v9, :cond_42

    .line 897
    iget v6, v4, LServices/CRect;->top:I

    sub-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->top:I

    .line 898
    iget v6, v4, LServices/CRect;->bottom:I

    sub-int/2addr v6, v9

    iput v6, v4, LServices/CRect;->bottom:I

    :cond_42
    :goto_20
    and-int/lit8 v6, v10, -0x3

    and-int/lit8 v7, v6, 0x1

    if-eqz v7, :cond_46

    goto :goto_22

    :cond_43
    const/4 v5, 0x3

    .line 861
    iget v6, v4, LServices/CRect;->left:I

    if-gez v6, :cond_44

    .line 864
    iget v6, v4, LServices/CRect;->left:I

    add-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->left:I

    .line 865
    iget v6, v4, LServices/CRect;->right:I

    add-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->right:I

    goto :goto_21

    .line 867
    :cond_44
    iget v6, v4, LServices/CRect;->right:I

    if-le v6, v8, :cond_45

    .line 870
    iget v6, v4, LServices/CRect;->left:I

    sub-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->left:I

    .line 871
    iget v6, v4, LServices/CRect;->right:I

    sub-int/2addr v6, v8

    iput v6, v4, LServices/CRect;->right:I

    :cond_45
    :goto_21
    and-int/lit8 v6, v10, -0x2

    and-int/lit8 v7, v6, 0x2

    if-eqz v7, :cond_46

    goto :goto_23

    :cond_46
    move v10, v6

    const/4 v6, 0x0

    goto :goto_24

    :cond_47
    const/4 v5, 0x3

    if-eqz v11, :cond_4b

    .line 834
    iget v7, v4, LServices/CRect;->left:I

    if-ltz v7, :cond_48

    iget v7, v4, LServices/CRect;->right:I

    if-le v7, v8, :cond_4b

    :cond_48
    if-eqz v12, :cond_4a

    .line 837
    iget v6, v4, LServices/CRect;->top:I

    if-ltz v6, :cond_49

    iget v6, v4, LServices/CRect;->bottom:I

    if-le v6, v9, :cond_4a

    :cond_49
    or-int/lit8 v6, v10, 0x7

    move v10, v6

    const/4 v6, 0x3

    goto :goto_24

    :cond_4a
    or-int/lit8 v6, v10, 0x1

    :goto_22
    move v10, v6

    const/4 v6, 0x1

    goto :goto_24

    :cond_4b
    if-eqz v12, :cond_4e

    .line 851
    iget v7, v4, LServices/CRect;->top:I

    if-ltz v7, :cond_4c

    iget v7, v4, LServices/CRect;->bottom:I

    if-le v7, v9, :cond_4e

    :cond_4c
    or-int/lit8 v6, v10, 0x2

    :goto_23
    move v10, v6

    const/4 v6, 0x2

    goto :goto_24

    :cond_4d
    const/4 v5, 0x3

    .line 952
    :cond_4e
    :goto_24
    iget v7, v4, LServices/CRect;->left:I

    if-lt v1, v7, :cond_55

    iget v7, v4, LServices/CRect;->top:I

    if-ge v15, v7, :cond_4f

    goto :goto_26

    .line 957
    :cond_4f
    iget v7, v4, LServices/CRect;->right:I

    if-ge v1, v7, :cond_55

    iget v7, v4, LServices/CRect;->bottom:I

    if-lt v15, v7, :cond_50

    goto :goto_26

    :cond_50
    const/4 v7, 0x2

    if-ne v3, v7, :cond_51

    if-nez p4, :cond_51

    goto :goto_27

    :cond_51
    if-eqz v2, :cond_52

    const/4 v2, 0x1

    return v2

    :cond_52
    if-ne v3, v7, :cond_53

    const/16 v29, 0x1

    goto :goto_25

    :cond_53
    const/16 v29, 0x0

    .line 981
    :goto_25
    iget-object v2, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v3, v14, LRunLoop/CBkd2;->img:S

    invoke-virtual {v2, v3}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v28

    const/16 v30, 0x0

    const-wide/high16 v31, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v33, 0x3ff0000000000000L    # 1.0

    .line 982
    invoke-virtual/range {v28 .. v34}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v2

    if-nez v2, :cond_54

    const/4 v3, 0x1

    return v3

    :cond_54
    const/4 v3, 0x1

    .line 987
    iget v14, v4, LServices/CRect;->left:I

    sub-int v14, v1, v14

    iget v5, v4, LServices/CRect;->top:I

    sub-int v5, v15, v5

    invoke-virtual {v2, v14, v5}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_56

    return v3

    :cond_55
    :goto_26
    const/4 v7, 0x2

    :cond_56
    :goto_27
    if-eqz v10, :cond_59

    add-int/lit8 v2, v20, -0x1

    move/from16 v20, v2

    goto :goto_2a

    :cond_57
    :goto_28
    move-object/from16 v25, v2

    :cond_58
    :goto_29
    move/from16 v17, v5

    move/from16 v20, v7

    const/4 v7, 0x2

    :cond_59
    :goto_2a
    const/4 v2, 0x1

    add-int/lit8 v3, v20, 0x1

    move v7, v3

    move/from16 v5, v17

    move-object/from16 v2, v25

    const/4 v3, 0x4

    goto/16 :goto_1c

    :cond_5a
    const/4 v2, 0x1

    add-int/lit8 v3, v21, 0x1

    move v2, v15

    move/from16 v5, v19

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_1

    :cond_5b
    const/4 v3, 0x0

    return v3
.end method

.method public bkdLevObjCol_TestRect(IIIIII)Z
    .locals 45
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
            "x",
            "y",
            "nWidth",
            "nHeight",
            "nTestLayer",
            "nPlane"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p5

    .line 1015
    new-instance v9, LServices/CRect;

    invoke-direct {v9}, LServices/CRect;-><init>()V

    const/4 v4, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v3, v4, :cond_0

    .line 1022
    iget v3, v0, LApplication/CRunFrame;->nLayers:I

    sub-int/2addr v3, v11

    move v12, v3

    const/4 v3, 0x1

    goto :goto_0

    .line 1026
    :cond_0
    iget v4, v0, LApplication/CRunFrame;->nLayers:I

    if-lt v3, v4, :cond_1

    return v10

    :cond_1
    move v12, v3

    .line 1033
    :goto_0
    iget v13, v0, LApplication/CRunFrame;->leWidth:I

    .line 1034
    iget v14, v0, LApplication/CRunFrame;->leHeight:I

    move v8, v3

    const/4 v3, 0x0

    :goto_1
    if-gt v8, v12, :cond_61

    .line 1038
    iget-object v4, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v7, v4, v8

    .line 1040
    iget v4, v7, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_2

    const/16 v16, 0x1

    goto :goto_2

    :cond_2
    const/16 v16, 0x0

    .line 1041
    :goto_2
    iget v4, v7, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_3

    const/16 v17, 0x1

    goto :goto_3

    :cond_3
    const/16 v17, 0x0

    :goto_3
    or-int v18, v16, v17

    .line 1046
    iget v4, v0, LApplication/CRunFrame;->leX:I

    .line 1047
    iget v5, v0, LApplication/CRunFrame;->leY:I

    .line 1048
    iget v6, v7, LFrame/CLayer;->dwOptions:I

    const/4 v15, 0x3

    and-int/2addr v6, v15

    const/4 v10, 0x2

    if-eqz v6, :cond_5

    .line 1050
    iget v6, v7, LFrame/CLayer;->dwOptions:I

    and-int/2addr v6, v11

    if-eqz v6, :cond_4

    int-to-float v4, v4

    .line 1052
    iget v6, v7, LFrame/CLayer;->xCoef:F

    mul-float v4, v4, v6

    float-to-int v4, v4

    .line 1054
    :cond_4
    iget v6, v7, LFrame/CLayer;->dwOptions:I

    and-int/2addr v6, v10

    if-eqz v6, :cond_5

    int-to-float v5, v5

    .line 1056
    iget v6, v7, LFrame/CLayer;->yCoef:F

    mul-float v5, v5, v6

    float-to-int v5, v5

    .line 1061
    :cond_5
    iget v6, v7, LFrame/CLayer;->x:I

    add-int/2addr v4, v6

    .line 1062
    iget v6, v7, LFrame/CLayer;->y:I

    add-int/2addr v5, v6

    if-eqz v16, :cond_6

    .line 1067
    rem-int/2addr v4, v13

    :cond_6
    move/from16 v19, v4

    if-eqz v17, :cond_7

    .line 1071
    rem-int/2addr v5, v14

    :cond_7
    move/from16 v20, v5

    .line 1076
    iget v4, v7, LFrame/CLayer;->nBkdLOs:I

    if-nez v18, :cond_8

    .line 1088
    iget-object v5, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {v5, v8}, LRunLoop/CRun;->getLayerZones(I)LServices/CArrayList;

    move-result-object v5

    .line 1091
    iget-object v6, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v6, v6, LApplication/CRunFrame;->leWidth:I

    add-int/lit16 v6, v6, 0x200

    sub-int/2addr v6, v11

    div-int/lit16 v6, v6, 0x200

    add-int/2addr v6, v10

    .line 1092
    iget-object v15, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v15, v15, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v15, v15, LApplication/CRunFrame;->leHeight:I

    add-int/lit16 v15, v15, 0x200

    sub-int/2addr v15, v11

    div-int/lit16 v15, v15, 0x200

    add-int/2addr v15, v10

    move/from16 v22, v6

    move/from16 v44, v15

    move-object v15, v5

    move/from16 v5, v44

    goto :goto_4

    :cond_8
    const/4 v5, 0x0

    const/4 v15, 0x0

    const/16 v22, 0x0

    :goto_4
    if-eqz v15, :cond_a

    add-int v6, v2, v20

    if-ltz v6, :cond_9

    .line 1101
    div-int/lit16 v6, v6, 0x200

    add-int/2addr v6, v11

    add-int/lit8 v10, v5, -0x1

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_5

    :cond_9
    const/4 v6, 0x0

    :goto_5
    add-int v10, v2, p4

    sub-int/2addr v10, v11

    add-int v10, v10, v20

    if-ltz v10, :cond_b

    .line 1103
    div-int/lit16 v10, v10, 0x200

    add-int/2addr v10, v11

    add-int/lit8 v5, v5, -0x1

    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v10, v5

    goto :goto_6

    :cond_a
    const/4 v6, 0x0

    :cond_b
    const/4 v10, 0x0

    :goto_6
    move/from16 v26, v4

    const/4 v5, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    :goto_7
    if-gt v6, v10, :cond_3c

    if-eqz v15, :cond_e

    add-int v4, v1, v19

    if-ltz v4, :cond_c

    .line 1112
    div-int/lit16 v4, v4, 0x200

    add-int/2addr v4, v11

    add-int/lit8 v11, v22, -0x1

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_8

    :cond_c
    const/4 v4, 0x0

    :goto_8
    add-int v11, v1, p3

    const/16 v28, 0x1

    add-int/lit8 v11, v11, -0x1

    add-int v11, v11, v19

    if-ltz v11, :cond_d

    .line 1114
    div-int/lit16 v11, v11, 0x200

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v29, v3

    add-int/lit8 v3, v22, -0x1

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v11, v3

    goto :goto_a

    :cond_d
    move-object/from16 v29, v3

    goto :goto_9

    :cond_e
    move-object/from16 v29, v3

    const/4 v4, 0x0

    :goto_9
    const/4 v11, 0x0

    :goto_a
    move-object/from16 v3, v29

    move-object/from16 v44, v5

    move v5, v4

    move-object/from16 v4, v44

    :goto_b
    if-gt v5, v11, :cond_3b

    if-eqz v15, :cond_10

    mul-int v4, v6, v22

    add-int/2addr v4, v5

    .line 1122
    invoke-virtual {v15, v4}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LServices/CArrayList;

    if-nez v4, :cond_f

    move/from16 v29, v6

    move-object/from16 v43, v7

    move/from16 v32, v8

    move/from16 v30, v10

    move/from16 v31, v11

    move/from16 v27, v12

    move/from16 v35, v26

    const/4 v10, 0x4

    move/from16 v26, v5

    goto/16 :goto_20

    .line 1125
    :cond_f
    invoke-virtual {v4}, LServices/CArrayList;->size()I

    move-result v26

    :cond_10
    move/from16 v30, v10

    move/from16 v10, v26

    move/from16 v31, v11

    const/4 v11, 0x0

    move/from16 v44, v24

    move-object/from16 v24, v3

    move/from16 v3, v44

    :goto_c
    if-ge v11, v10, :cond_3a

    move/from16 v29, v5

    .line 1130
    iget-object v5, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    move/from16 v32, v6

    iget v6, v7, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v6, v11

    int-to-short v6, v6

    invoke-virtual {v5, v6}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v5

    if-eqz v4, :cond_11

    .line 1134
    iget-object v5, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v5, v5, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v4, v11}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->shortValue()S

    move-result v6

    invoke-virtual {v5, v6}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v5

    .line 1136
    :cond_11
    iget-object v6, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->OIList:LOI/COIList;

    move-object/from16 v26, v4

    iget-short v4, v5, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v6, v4}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v4

    if-eqz v4, :cond_39

    .line 1137
    iget-object v6, v4, LOI/COI;->oiOC:LOI/COC;

    if-nez v6, :cond_12

    goto/16 :goto_1d

    .line 1142
    :cond_12
    iget-object v6, v4, LOI/COI;->oiOC:LOI/COC;

    .line 1143
    iget-short v4, v4, LOI/COI;->oiType:S

    move-object/from16 v33, v7

    .line 1146
    iget v7, v5, LFrame/CLO;->loX:I

    sub-int v7, v7, v19

    iput v7, v9, LServices/CRect;->left:I

    .line 1147
    iget v7, v5, LFrame/CLO;->loY:I

    sub-int v7, v7, v20

    iput v7, v9, LServices/CRect;->top:I

    const/4 v7, 0x2

    if-ge v4, v7, :cond_15

    .line 1152
    iget-short v5, v6, LOI/COC;->ocObstacleType:S

    if-eqz v5, :cond_14

    const/4 v7, 0x3

    if-eq v5, v7, :cond_14

    const/4 v7, 0x4

    if-ne v5, v7, :cond_13

    goto :goto_d

    .line 1158
    :cond_13
    iget-short v7, v6, LOI/COC;->ocColMode:S

    move/from16 v34, v5

    .line 1159
    iget v5, v9, LServices/CRect;->left:I

    move/from16 v35, v7

    iget v7, v6, LOI/COC;->ocCx:I

    add-int/2addr v5, v7

    iput v5, v9, LServices/CRect;->right:I

    .line 1160
    iget v5, v9, LServices/CRect;->top:I

    iget v7, v6, LOI/COC;->ocCy:I

    add-int/2addr v5, v7

    iput v5, v9, LServices/CRect;->bottom:I

    move/from16 v27, v12

    move/from16 v5, v34

    const/4 v7, 0x0

    move/from16 v34, v8

    move/from16 v8, v35

    move/from16 v35, v10

    goto/16 :goto_f

    :cond_14
    :goto_d
    move/from16 v35, v10

    move/from16 v27, v12

    move-object/from16 v12, v26

    move/from16 v26, v29

    move/from16 v29, v32

    move-object/from16 v43, v33

    goto/16 :goto_1e

    .line 1164
    :cond_15
    move-object v7, v6

    check-cast v7, LOI/CObjectCommon;

    move/from16 v34, v8

    .line 1166
    iget v8, v7, LOI/CObjectCommon;->ocOEFlags:I

    const/16 v23, 0x2

    and-int/lit8 v8, v8, 0x2

    if-eqz v8, :cond_38

    iget-object v8, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-short v5, v5, LFrame/CLO;->loHandle:S

    invoke-virtual {v8, v5}, LRunLoop/CRun;->find_HeaderObject(S)LObjects/CObject;

    move-result-object v5

    if-nez v5, :cond_16

    goto/16 :goto_1c

    .line 1170
    :cond_16
    iget-short v8, v7, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v8, v8, 0x30

    move/from16 v35, v10

    const/4 v10, 0x4

    shr-int/2addr v8, v10

    move/from16 v27, v12

    if-eqz v8, :cond_37

    const/4 v12, 0x3

    if-eq v8, v12, :cond_37

    if-ne v8, v10, :cond_17

    goto/16 :goto_1b

    .line 1176
    :cond_17
    iget-short v7, v7, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v7, v10

    if-eqz v7, :cond_18

    const/4 v7, 0x1

    goto :goto_e

    :cond_18
    const/4 v7, 0x0

    .line 1177
    :goto_e
    iget v12, v5, LObjects/CObject;->hoX:I

    iget v10, v0, LApplication/CRunFrame;->leX:I

    sub-int/2addr v12, v10

    iget v10, v5, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v12, v10

    iput v12, v9, LServices/CRect;->left:I

    .line 1178
    iget v10, v5, LObjects/CObject;->hoY:I

    iget v12, v0, LApplication/CRunFrame;->leY:I

    sub-int/2addr v10, v12

    iget v12, v5, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v10, v12

    iput v10, v9, LServices/CRect;->top:I

    .line 1179
    iget v10, v9, LServices/CRect;->left:I

    iget v12, v5, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v10, v12

    iput v10, v9, LServices/CRect;->right:I

    .line 1180
    iget v10, v9, LServices/CRect;->top:I

    iget v12, v5, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v10, v12

    iput v10, v9, LServices/CRect;->bottom:I

    move/from16 v44, v7

    move-object v7, v5

    move v5, v8

    move/from16 v8, v44

    :goto_f
    if-eqz v18, :cond_2b

    if-eqz v3, :cond_25

    const/4 v10, 0x1

    if-eq v3, v10, :cond_21

    const/4 v10, 0x2

    if-eq v3, v10, :cond_1e

    const/4 v10, 0x3

    if-eq v3, v10, :cond_19

    goto/16 :goto_16

    .line 1272
    :cond_19
    iget v3, v9, LServices/CRect;->left:I

    if-gez v3, :cond_1a

    .line 1275
    iget v3, v9, LServices/CRect;->left:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1276
    iget v3, v9, LServices/CRect;->right:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    goto :goto_10

    .line 1278
    :cond_1a
    iget v3, v9, LServices/CRect;->right:I

    if-le v3, v13, :cond_1b

    .line 1281
    iget v3, v9, LServices/CRect;->left:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1282
    iget v3, v9, LServices/CRect;->right:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    .line 1284
    :cond_1b
    :goto_10
    iget v3, v9, LServices/CRect;->top:I

    if-gez v3, :cond_1c

    .line 1287
    iget v3, v9, LServices/CRect;->top:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1288
    iget v3, v9, LServices/CRect;->bottom:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    goto :goto_11

    .line 1290
    :cond_1c
    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_1d

    .line 1293
    iget v3, v9, LServices/CRect;->top:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1294
    iget v3, v9, LServices/CRect;->bottom:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    :cond_1d
    :goto_11
    and-int/lit8 v25, v25, -0x5

    goto/16 :goto_15

    .line 1245
    :cond_1e
    iget v3, v9, LServices/CRect;->top:I

    if-gez v3, :cond_1f

    .line 1248
    iget v3, v9, LServices/CRect;->top:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1249
    iget v3, v9, LServices/CRect;->bottom:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    goto :goto_12

    .line 1251
    :cond_1f
    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_20

    .line 1254
    iget v3, v9, LServices/CRect;->top:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1255
    iget v3, v9, LServices/CRect;->bottom:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    :cond_20
    :goto_12
    and-int/lit8 v25, v25, -0x3

    and-int/lit8 v3, v25, 0x1

    if-eqz v3, :cond_24

    goto :goto_14

    .line 1218
    :cond_21
    iget v3, v9, LServices/CRect;->left:I

    if-gez v3, :cond_22

    .line 1221
    iget v3, v9, LServices/CRect;->left:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1222
    iget v3, v9, LServices/CRect;->right:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    goto :goto_13

    .line 1224
    :cond_22
    iget v3, v9, LServices/CRect;->right:I

    if-le v3, v13, :cond_23

    .line 1227
    iget v3, v9, LServices/CRect;->left:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1228
    iget v3, v9, LServices/CRect;->right:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    :cond_23
    :goto_13
    and-int/lit8 v25, v25, -0x2

    and-int/lit8 v3, v25, 0x2

    if-eqz v3, :cond_24

    goto :goto_15

    :cond_24
    const/4 v10, 0x0

    goto :goto_17

    :cond_25
    if-eqz v16, :cond_29

    .line 1191
    iget v10, v9, LServices/CRect;->left:I

    if-ltz v10, :cond_26

    iget v10, v9, LServices/CRect;->right:I

    if-le v10, v13, :cond_29

    :cond_26
    if-eqz v17, :cond_28

    .line 1194
    iget v3, v9, LServices/CRect;->top:I

    if-ltz v3, :cond_27

    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_28

    :cond_27
    or-int/lit8 v25, v25, 0x7

    const/4 v10, 0x3

    goto :goto_17

    :cond_28
    or-int/lit8 v25, v25, 0x1

    :goto_14
    const/4 v10, 0x1

    goto :goto_17

    :cond_29
    if-eqz v17, :cond_2b

    .line 1208
    iget v10, v9, LServices/CRect;->top:I

    if-ltz v10, :cond_2a

    iget v10, v9, LServices/CRect;->bottom:I

    if-le v10, v14, :cond_2b

    :cond_2a
    or-int/lit8 v25, v25, 0x2

    :goto_15
    const/4 v10, 0x2

    goto :goto_17

    :cond_2b
    :goto_16
    move v10, v3

    :goto_17
    add-int v3, v1, p3

    .line 1307
    iget v12, v9, LServices/CRect;->left:I

    if-le v3, v12, :cond_34

    add-int v3, v2, p4

    iget v12, v9, LServices/CRect;->top:I

    if-gt v3, v12, :cond_2c

    goto/16 :goto_1a

    .line 1313
    :cond_2c
    iget v3, v9, LServices/CRect;->right:I

    if-ge v1, v3, :cond_34

    iget v3, v9, LServices/CRect;->bottom:I

    if-lt v2, v3, :cond_2d

    goto :goto_1a

    :cond_2d
    const/4 v3, 0x2

    if-ne v5, v3, :cond_2e

    if-nez p6, :cond_2e

    goto :goto_1a

    :cond_2e
    if-eqz v8, :cond_2f

    const/4 v8, 0x1

    return v8

    :cond_2f
    if-ne v5, v3, :cond_30

    const/4 v5, 0x1

    goto :goto_18

    :cond_30
    const/4 v5, 0x0

    :goto_18
    if-ge v4, v3, :cond_31

    .line 1343
    iget-object v3, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    check-cast v6, LOI/COCBackground;

    iget-short v4, v6, LOI/COCBackground;->ocImage:S

    invoke-virtual {v3, v4}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v36

    if-eqz v36, :cond_32

    const/16 v38, 0x0

    const-wide/high16 v39, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v41, 0x3ff0000000000000L    # 1.0

    move/from16 v37, v5

    .line 1345
    invoke-virtual/range {v36 .. v42}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v3

    goto :goto_19

    .line 1349
    :cond_31
    invoke-virtual {v7, v5}, LObjects/CObject;->getCollisionMask(I)LSprites/CMask;

    move-result-object v3

    :goto_19
    move-object/from16 v24, v3

    :cond_32
    if-nez v24, :cond_33

    const/4 v3, 0x1

    return v3

    :cond_33
    if-eqz v24, :cond_34

    const/4 v4, 0x0

    .line 1357
    iget v3, v9, LServices/CRect;->left:I

    sub-int v5, v1, v3

    iget v3, v9, LServices/CRect;->top:I

    sub-int v6, v2, v3

    move-object/from16 v3, v24

    move-object/from16 v12, v26

    const/4 v8, 0x4

    move/from16 v26, v29

    move/from16 v29, v32

    move-object/from16 v43, v33

    move/from16 v7, p3

    move/from16 v33, v10

    move/from16 v32, v34

    const/4 v10, 0x4

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v8}, LSprites/CMask;->testRect(IIIII)Z

    move-result v3

    if-eqz v3, :cond_35

    const/4 v3, 0x1

    return v3

    :cond_34
    :goto_1a
    move-object/from16 v12, v26

    move/from16 v26, v29

    move/from16 v29, v32

    move-object/from16 v43, v33

    move/from16 v32, v34

    move/from16 v33, v10

    const/4 v10, 0x4

    :cond_35
    move-object/from16 v3, v24

    if-eqz v25, :cond_36

    add-int/lit8 v11, v11, -0x1

    :cond_36
    move-object/from16 v24, v3

    move/from16 v3, v33

    goto :goto_1f

    :cond_37
    :goto_1b
    move-object/from16 v12, v26

    move/from16 v26, v29

    move/from16 v29, v32

    move-object/from16 v43, v33

    move/from16 v32, v34

    goto :goto_1f

    :cond_38
    :goto_1c
    move/from16 v35, v10

    move/from16 v27, v12

    move-object/from16 v12, v26

    move/from16 v26, v29

    move/from16 v29, v32

    move-object/from16 v43, v33

    move/from16 v32, v34

    const/4 v10, 0x4

    goto :goto_1f

    :cond_39
    :goto_1d
    move-object/from16 v43, v7

    move/from16 v35, v10

    move/from16 v27, v12

    move-object/from16 v12, v26

    move/from16 v26, v29

    move/from16 v29, v32

    :goto_1e
    const/4 v10, 0x4

    move/from16 v32, v8

    :goto_1f
    const/4 v4, 0x1

    add-int/2addr v11, v4

    move-object v4, v12

    move/from16 v5, v26

    move/from16 v12, v27

    move/from16 v6, v29

    move/from16 v8, v32

    move/from16 v10, v35

    move-object/from16 v7, v43

    goto/16 :goto_c

    :cond_3a
    move/from16 v26, v5

    move/from16 v29, v6

    move-object/from16 v43, v7

    move/from16 v32, v8

    move/from16 v35, v10

    move/from16 v27, v12

    const/4 v10, 0x4

    move-object v12, v4

    move-object/from16 v44, v24

    move/from16 v24, v3

    move-object/from16 v3, v44

    :goto_20
    add-int/lit8 v5, v26, 0x1

    move/from16 v12, v27

    move/from16 v6, v29

    move/from16 v10, v30

    move/from16 v11, v31

    move/from16 v8, v32

    move/from16 v26, v35

    move-object/from16 v7, v43

    goto/16 :goto_b

    :cond_3b
    move/from16 v29, v6

    move-object/from16 v43, v7

    move/from16 v32, v8

    move/from16 v30, v10

    move/from16 v27, v12

    add-int/lit8 v6, v29, 0x1

    move-object v5, v4

    const/4 v11, 0x1

    goto/16 :goto_7

    :cond_3c
    move-object/from16 v29, v3

    move-object v11, v7

    move/from16 v32, v8

    move/from16 v27, v12

    const/4 v10, 0x4

    .line 1374
    iget-object v3, v11, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v3, :cond_60

    .line 1380
    iget-object v3, v11, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v12

    move-object/from16 v3, v29

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_21
    if-ge v15, v12, :cond_5f

    .line 1383
    iget-object v6, v11, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LRunLoop/CBkd2;

    if-nez v6, :cond_3d

    goto/16 :goto_2d

    .line 1388
    :cond_3d
    iget v7, v6, LRunLoop/CBkd2;->x:I

    sub-int v7, v7, v19

    iput v7, v9, LServices/CRect;->left:I

    .line 1389
    iget v7, v6, LRunLoop/CBkd2;->y:I

    sub-int v7, v7, v20

    iput v7, v9, LServices/CRect;->top:I

    .line 1391
    iget-short v7, v6, LRunLoop/CBkd2;->obstacleType:S

    if-eqz v7, :cond_5e

    const/4 v8, 0x3

    if-eq v7, v8, :cond_5e

    if-ne v7, v10, :cond_3e

    goto/16 :goto_2d

    .line 1396
    :cond_3e
    iget-short v8, v6, LRunLoop/CBkd2;->colMode:S

    if-nez v8, :cond_3f

    const/4 v8, 0x1

    goto :goto_22

    :cond_3f
    const/4 v8, 0x0

    .line 1410
    :goto_22
    iget v10, v9, LServices/CRect;->left:I

    move-object/from16 v22, v3

    iget v3, v6, LRunLoop/CBkd2;->width:I

    add-int/2addr v10, v3

    iput v10, v9, LServices/CRect;->right:I

    .line 1411
    iget v3, v9, LServices/CRect;->top:I

    iget v10, v6, LRunLoop/CBkd2;->height:I

    add-int/2addr v3, v10

    iput v3, v9, LServices/CRect;->bottom:I

    if-eqz v18, :cond_52

    if-eqz v4, :cond_4c

    const/4 v3, 0x1

    if-eq v4, v3, :cond_48

    const/4 v3, 0x2

    if-eq v4, v3, :cond_45

    const/4 v10, 0x3

    if-eq v4, v10, :cond_40

    goto/16 :goto_29

    .line 1503
    :cond_40
    iget v3, v9, LServices/CRect;->left:I

    if-gez v3, :cond_41

    .line 1506
    iget v3, v9, LServices/CRect;->left:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1507
    iget v3, v9, LServices/CRect;->right:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    goto :goto_23

    .line 1509
    :cond_41
    iget v3, v9, LServices/CRect;->right:I

    if-le v3, v13, :cond_42

    .line 1512
    iget v3, v9, LServices/CRect;->left:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1513
    iget v3, v9, LServices/CRect;->right:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    .line 1515
    :cond_42
    :goto_23
    iget v3, v9, LServices/CRect;->top:I

    if-gez v3, :cond_43

    .line 1518
    iget v3, v9, LServices/CRect;->top:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1519
    iget v3, v9, LServices/CRect;->bottom:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    goto :goto_24

    .line 1521
    :cond_43
    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_44

    .line 1524
    iget v3, v9, LServices/CRect;->top:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1525
    iget v3, v9, LServices/CRect;->bottom:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    :cond_44
    :goto_24
    and-int/lit8 v3, v5, -0x5

    goto/16 :goto_28

    :cond_45
    const/4 v10, 0x3

    .line 1476
    iget v3, v9, LServices/CRect;->top:I

    if-gez v3, :cond_46

    .line 1479
    iget v3, v9, LServices/CRect;->top:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1480
    iget v3, v9, LServices/CRect;->bottom:I

    add-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    goto :goto_25

    .line 1482
    :cond_46
    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_47

    .line 1485
    iget v3, v9, LServices/CRect;->top:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->top:I

    .line 1486
    iget v3, v9, LServices/CRect;->bottom:I

    sub-int/2addr v3, v14

    iput v3, v9, LServices/CRect;->bottom:I

    :cond_47
    :goto_25
    and-int/lit8 v3, v5, -0x3

    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_4b

    goto :goto_27

    :cond_48
    const/4 v10, 0x3

    .line 1449
    iget v3, v9, LServices/CRect;->left:I

    if-gez v3, :cond_49

    .line 1452
    iget v3, v9, LServices/CRect;->left:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1453
    iget v3, v9, LServices/CRect;->right:I

    add-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    goto :goto_26

    .line 1455
    :cond_49
    iget v3, v9, LServices/CRect;->right:I

    if-le v3, v13, :cond_4a

    .line 1458
    iget v3, v9, LServices/CRect;->left:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->left:I

    .line 1459
    iget v3, v9, LServices/CRect;->right:I

    sub-int/2addr v3, v13

    iput v3, v9, LServices/CRect;->right:I

    :cond_4a
    :goto_26
    and-int/lit8 v3, v5, -0x2

    and-int/lit8 v4, v3, 0x2

    if-eqz v4, :cond_4b

    goto :goto_28

    :cond_4b
    move/from16 v21, v3

    const/16 v24, 0x0

    goto :goto_2a

    :cond_4c
    const/4 v10, 0x3

    if-eqz v16, :cond_50

    .line 1421
    iget v3, v9, LServices/CRect;->left:I

    if-ltz v3, :cond_4d

    iget v3, v9, LServices/CRect;->right:I

    if-le v3, v13, :cond_50

    :cond_4d
    if-eqz v17, :cond_4f

    .line 1424
    iget v3, v9, LServices/CRect;->top:I

    if-ltz v3, :cond_4e

    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_4f

    :cond_4e
    or-int/lit8 v3, v5, 0x7

    move/from16 v21, v3

    const/16 v24, 0x3

    goto :goto_2a

    :cond_4f
    or-int/lit8 v3, v5, 0x1

    :goto_27
    move/from16 v21, v3

    const/16 v24, 0x1

    goto :goto_2a

    :cond_50
    if-eqz v17, :cond_53

    .line 1439
    iget v3, v9, LServices/CRect;->top:I

    if-ltz v3, :cond_51

    iget v3, v9, LServices/CRect;->bottom:I

    if-le v3, v14, :cond_53

    :cond_51
    or-int/lit8 v3, v5, 0x2

    :goto_28
    move/from16 v21, v3

    const/16 v24, 0x2

    goto :goto_2a

    :cond_52
    const/4 v10, 0x3

    :cond_53
    :goto_29
    move/from16 v24, v4

    move/from16 v21, v5

    :goto_2a
    add-int v3, v1, p3

    .line 1540
    iget v4, v9, LServices/CRect;->left:I

    if-le v3, v4, :cond_5b

    add-int v3, v2, p4

    iget v4, v9, LServices/CRect;->top:I

    if-gt v3, v4, :cond_54

    goto :goto_2c

    .line 1545
    :cond_54
    iget v3, v9, LServices/CRect;->right:I

    if-ge v1, v3, :cond_5b

    iget v3, v9, LServices/CRect;->bottom:I

    if-lt v2, v3, :cond_55

    goto :goto_2c

    :cond_55
    const/4 v5, 0x2

    if-ne v7, v5, :cond_56

    if-nez p6, :cond_56

    goto :goto_2c

    :cond_56
    if-eqz v8, :cond_57

    const/4 v3, 0x1

    return v3

    :cond_57
    if-ne v7, v5, :cond_58

    const/16 v37, 0x1

    goto :goto_2b

    :cond_58
    const/16 v37, 0x0

    .line 1569
    :goto_2b
    iget-object v3, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v4, v6, LRunLoop/CBkd2;->img:S

    invoke-virtual {v3, v4}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v36

    if-eqz v36, :cond_59

    const/16 v38, 0x0

    const-wide/high16 v39, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v41, 0x3ff0000000000000L    # 1.0

    .line 1571
    invoke-virtual/range {v36 .. v42}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v3

    move-object/from16 v22, v3

    :cond_59
    if-nez v22, :cond_5a

    const/4 v3, 0x1

    return v3

    :cond_5a
    const/4 v4, 0x0

    .line 1576
    iget v3, v9, LServices/CRect;->left:I

    sub-int v6, v1, v3

    iget v3, v9, LServices/CRect;->top:I

    sub-int v7, v2, v3

    move-object/from16 v3, v22

    const/16 v23, 0x2

    move v5, v6

    move v6, v7

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v8}, LSprites/CMask;->testRect(IIIII)Z

    move-result v3

    if-eqz v3, :cond_5c

    const/4 v3, 0x1

    return v3

    :cond_5b
    :goto_2c
    const/16 v23, 0x2

    :cond_5c
    move-object/from16 v3, v22

    if-eqz v21, :cond_5d

    add-int/lit8 v15, v15, -0x1

    :cond_5d
    move/from16 v5, v21

    move/from16 v4, v24

    goto :goto_2e

    :cond_5e
    :goto_2d
    move-object/from16 v22, v3

    const/4 v10, 0x3

    const/16 v23, 0x2

    move-object/from16 v3, v22

    :goto_2e
    const/4 v6, 0x1

    add-int/2addr v15, v6

    const/4 v10, 0x4

    goto/16 :goto_21

    :cond_5f
    move-object/from16 v22, v3

    const/4 v6, 0x1

    goto :goto_2f

    :cond_60
    const/4 v6, 0x1

    move-object/from16 v3, v29

    :goto_2f
    add-int/lit8 v8, v32, 0x1

    move/from16 v12, v27

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto/16 :goto_1

    :cond_61
    const/4 v3, 0x0

    return v3
.end method

.method public bkdLevObjCol_TestSprite(LSprites/CSprite;SIIFFFII)Z
    .locals 46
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
            "pSpr",
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "subHt",
            "nPlane"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move/from16 v11, p8

    .line 1598
    new-instance v12, LServices/CRect;

    invoke-direct {v12}, LServices/CRect;-><init>()V

    .line 1601
    iget-short v1, v10, LSprites/CSprite;->sprLayer:S

    const/4 v13, 0x2

    div-int/lit8 v14, v1, 0x2

    .line 1603
    iget-object v1, v0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v15, v1, v14

    .line 1605
    iget v1, v15, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v1, v1, 0x20

    const/16 v16, 0x0

    const/4 v8, 0x1

    if-eqz v1, :cond_0

    const/16 v17, 0x1

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    .line 1606
    :goto_0
    iget v1, v15, LFrame/CLayer;->dwOptions:I

    and-int/lit8 v1, v1, 0x40

    if-eqz v1, :cond_1

    const/16 v18, 0x1

    goto :goto_1

    :cond_1
    const/16 v18, 0x0

    :goto_1
    or-int v19, v17, v18

    .line 1610
    iget v9, v0, LApplication/CRunFrame;->leWidth:I

    .line 1611
    iget v6, v0, LApplication/CRunFrame;->leHeight:I

    .line 1615
    iget v1, v0, LApplication/CRunFrame;->leX:I

    .line 1616
    iget v2, v0, LApplication/CRunFrame;->leY:I

    .line 1617
    iget v3, v15, LFrame/CLayer;->dwOptions:I

    const/4 v7, 0x3

    and-int/2addr v3, v7

    if-eqz v3, :cond_3

    .line 1619
    iget v3, v15, LFrame/CLayer;->dwOptions:I

    and-int/2addr v3, v8

    if-eqz v3, :cond_2

    int-to-float v1, v1

    .line 1621
    iget v3, v15, LFrame/CLayer;->xCoef:F

    mul-float v1, v1, v3

    float-to-int v1, v1

    .line 1623
    :cond_2
    iget v3, v15, LFrame/CLayer;->dwOptions:I

    and-int/2addr v3, v13

    if-eqz v3, :cond_3

    int-to-float v2, v2

    .line 1625
    iget v3, v15, LFrame/CLayer;->yCoef:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 1630
    :cond_3
    iget v3, v15, LFrame/CLayer;->x:I

    add-int/2addr v1, v3

    .line 1631
    iget v3, v15, LFrame/CLayer;->y:I

    add-int/2addr v2, v3

    if-eqz v17, :cond_4

    .line 1636
    rem-int/2addr v1, v9

    :cond_4
    move/from16 v20, v1

    if-eqz v18, :cond_5

    .line 1640
    rem-int/2addr v2, v6

    :cond_5
    move/from16 v21, v2

    .line 1644
    iget v1, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_6

    const/16 v22, 0x1

    goto :goto_2

    :cond_6
    const/16 v22, 0x0

    .line 1648
    :goto_2
    new-instance v5, LServices/CRect;

    invoke-direct {v5}, LServices/CRect;-><init>()V

    move/from16 v2, p3

    .line 1652
    iput v2, v5, LServices/CRect;->left:I

    move/from16 v2, p4

    .line 1653
    iput v2, v5, LServices/CRect;->top:I

    if-nez p2, :cond_7

    .line 1656
    iget-short v2, v10, LSprites/CSprite;->sprImg:S

    goto :goto_3

    :cond_7
    move/from16 v2, p2

    :goto_3
    const/16 v23, 0x0

    if-nez v22, :cond_a

    .line 1668
    iget-object v1, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    int-to-short v3, v2

    const/16 v4, 0x1000

    move/from16 v2, p6

    float-to-double v7, v2

    move/from16 v2, p7

    move/from16 v27, v14

    float-to-double v13, v2

    move-object/from16 v2, p1

    move-object/from16 v28, v5

    move/from16 v5, p5

    move/from16 v29, v6

    move-wide v6, v7

    move/from16 v30, v9

    move-object/from16 v25, v12

    const/4 v12, 0x1

    move-wide v8, v13

    invoke-virtual/range {v1 .. v9}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v1

    if-nez v1, :cond_8

    .line 1671
    iget v2, v10, LSprites/CSprite;->sprX1new:I

    move-object/from16 v3, v28

    iput v2, v3, LServices/CRect;->left:I

    .line 1672
    iget v2, v10, LSprites/CSprite;->sprX2new:I

    iput v2, v3, LServices/CRect;->right:I

    .line 1673
    iget v2, v10, LSprites/CSprite;->sprY1new:I

    iput v2, v3, LServices/CRect;->top:I

    .line 1674
    iget v2, v10, LSprites/CSprite;->sprY2new:I

    iput v2, v3, LServices/CRect;->bottom:I

    .line 1675
    iget v2, v3, LServices/CRect;->right:I

    iget v4, v3, LServices/CRect;->left:I

    sub-int/2addr v2, v4

    .line 1676
    iget v4, v3, LServices/CRect;->bottom:I

    iget v5, v3, LServices/CRect;->top:I

    sub-int/2addr v4, v5

    const/4 v8, 0x1

    goto/16 :goto_7

    :cond_8
    move-object/from16 v3, v28

    .line 1682
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    const/high16 v4, 0x400000

    and-int/2addr v2, v4

    if-nez v2, :cond_9

    .line 1684
    iget v2, v3, LServices/CRect;->left:I

    invoke-virtual {v1}, LSprites/CMask;->getSpotX()I

    move-result v4

    sub-int/2addr v2, v4

    iput v2, v3, LServices/CRect;->left:I

    .line 1685
    iget v2, v3, LServices/CRect;->top:I

    invoke-virtual {v1}, LSprites/CMask;->getSpotY()I

    move-result v4

    sub-int/2addr v2, v4

    iput v2, v3, LServices/CRect;->top:I

    .line 1687
    :cond_9
    invoke-virtual {v1}, LSprites/CMask;->getWidth()I

    move-result v2

    .line 1688
    invoke-virtual {v1}, LSprites/CMask;->getHeight()I

    move-result v4

    .line 1689
    iget v5, v3, LServices/CRect;->left:I

    add-int/2addr v5, v2

    iput v5, v3, LServices/CRect;->right:I

    .line 1690
    iget v5, v3, LServices/CRect;->top:I

    add-int/2addr v5, v4

    iput v5, v3, LServices/CRect;->bottom:I

    move/from16 v8, v22

    goto/16 :goto_7

    :cond_a
    move-object v3, v5

    move/from16 v29, v6

    move/from16 v30, v9

    move-object/from16 v25, v12

    move/from16 v27, v14

    const/4 v12, 0x1

    if-eqz v2, :cond_d

    .line 1696
    iget-short v4, v10, LSprites/CSprite;->sprImg:S

    if-eq v2, v4, :cond_d

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_b

    goto :goto_4

    .line 1707
    :cond_b
    iget-object v1, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    int-to-short v2, v2

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 1710
    iget v2, v3, LServices/CRect;->left:I

    invoke-virtual {v1}, LBanks/CImage;->getXSpot()I

    move-result v4

    sub-int/2addr v2, v4

    iput v2, v3, LServices/CRect;->left:I

    .line 1711
    iget v2, v3, LServices/CRect;->top:I

    invoke-virtual {v1}, LBanks/CImage;->getYSpot()I

    move-result v4

    sub-int/2addr v2, v4

    iput v2, v3, LServices/CRect;->top:I

    .line 1712
    invoke-virtual {v1}, LBanks/CImage;->getWidth()I

    move-result v2

    .line 1713
    invoke-virtual {v1}, LBanks/CImage;->getHeight()I

    move-result v4

    .line 1714
    iget v1, v3, LServices/CRect;->left:I

    add-int/2addr v1, v2

    iput v1, v3, LServices/CRect;->right:I

    .line 1715
    iget v1, v3, LServices/CRect;->top:I

    add-int/2addr v1, v4

    iput v1, v3, LServices/CRect;->bottom:I

    goto :goto_6

    .line 1719
    :cond_c
    iget v1, v10, LSprites/CSprite;->sprX1new:I

    iput v1, v3, LServices/CRect;->left:I

    .line 1720
    iget v1, v10, LSprites/CSprite;->sprX2new:I

    iput v1, v3, LServices/CRect;->right:I

    .line 1721
    iget v1, v10, LSprites/CSprite;->sprY1new:I

    iput v1, v3, LServices/CRect;->top:I

    .line 1722
    iget v1, v10, LSprites/CSprite;->sprY2new:I

    iput v1, v3, LServices/CRect;->bottom:I

    .line 1723
    iget v1, v3, LServices/CRect;->right:I

    iget v2, v3, LServices/CRect;->left:I

    sub-int v2, v1, v2

    .line 1724
    iget v1, v3, LServices/CRect;->bottom:I

    iget v4, v3, LServices/CRect;->top:I

    goto :goto_5

    .line 1698
    :cond_d
    :goto_4
    iget v1, v10, LSprites/CSprite;->sprX1new:I

    iput v1, v3, LServices/CRect;->left:I

    .line 1699
    iget v1, v10, LSprites/CSprite;->sprX2new:I

    iput v1, v3, LServices/CRect;->right:I

    .line 1700
    iget v1, v10, LSprites/CSprite;->sprY1new:I

    iput v1, v3, LServices/CRect;->top:I

    .line 1701
    iget v1, v10, LSprites/CSprite;->sprY2new:I

    iput v1, v3, LServices/CRect;->bottom:I

    .line 1702
    iget v1, v3, LServices/CRect;->right:I

    iget v2, v3, LServices/CRect;->left:I

    sub-int v2, v1, v2

    .line 1703
    iget v1, v3, LServices/CRect;->bottom:I

    iget v4, v3, LServices/CRect;->top:I

    :goto_5
    sub-int v4, v1, v4

    :goto_6
    move/from16 v8, v22

    move-object/from16 v1, v23

    :goto_7
    if-eqz v11, :cond_10

    if-le v11, v4, :cond_e

    move v11, v4

    .line 1736
    :cond_e
    iget v5, v3, LServices/CRect;->top:I

    sub-int/2addr v4, v11

    add-int/2addr v5, v4

    iput v5, v3, LServices/CRect;->top:I

    if-eqz v1, :cond_f

    goto :goto_8

    :cond_f
    const/4 v4, 0x0

    :goto_8
    move v5, v4

    move v4, v11

    goto :goto_9

    :cond_10
    const/4 v5, 0x0

    .line 1747
    :goto_9
    iget v6, v15, LFrame/CLayer;->nBkdLOs:I

    if-nez v19, :cond_11

    .line 1759
    iget-object v7, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v7, v7, LApplication/CRunApp;->run:LRunLoop/CRun;

    move/from16 v9, v27

    invoke-virtual {v7, v9}, LRunLoop/CRun;->getLayerZones(I)LServices/CArrayList;

    move-result-object v7

    .line 1762
    iget-object v9, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v9, v9, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v9, v9, LApplication/CRunFrame;->leWidth:I

    add-int/lit16 v9, v9, 0x200

    sub-int/2addr v9, v12

    div-int/lit16 v9, v9, 0x200

    const/4 v10, 0x2

    add-int/2addr v9, v10

    .line 1763
    iget-object v13, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v13, v13, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget v13, v13, LApplication/CRunFrame;->leHeight:I

    add-int/lit16 v13, v13, 0x200

    sub-int/2addr v13, v12

    div-int/lit16 v13, v13, 0x200

    add-int/2addr v13, v10

    goto :goto_a

    :cond_11
    move-object/from16 v7, v23

    const/4 v9, 0x0

    const/4 v13, 0x0

    :goto_a
    if-eqz v7, :cond_13

    .line 1771
    iget v10, v3, LServices/CRect;->top:I

    add-int v10, v10, v21

    if-ltz v10, :cond_12

    .line 1772
    iget v10, v3, LServices/CRect;->top:I

    add-int v10, v10, v21

    div-int/lit16 v10, v10, 0x200

    add-int/2addr v10, v12

    add-int/lit8 v14, v13, -0x1

    invoke-static {v10, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    goto :goto_b

    :cond_12
    const/4 v10, 0x0

    .line 1773
    :goto_b
    iget v14, v3, LServices/CRect;->bottom:I

    add-int v14, v14, v21

    if-ltz v14, :cond_14

    .line 1774
    iget v14, v3, LServices/CRect;->bottom:I

    add-int v14, v14, v21

    div-int/lit16 v14, v14, 0x200

    add-int/2addr v14, v12

    sub-int/2addr v13, v12

    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    goto :goto_c

    :cond_13
    const/4 v10, 0x0

    :cond_14
    const/4 v13, 0x0

    :goto_c
    move-object/from16 v14, v23

    move-object/from16 v24, v14

    const/16 v22, 0x0

    const/16 v27, 0x0

    :goto_d
    if-gt v10, v13, :cond_4e

    if-eqz v7, :cond_17

    .line 1782
    iget v12, v3, LServices/CRect;->left:I

    add-int v12, v12, v20

    if-ltz v12, :cond_15

    .line 1783
    iget v12, v3, LServices/CRect;->left:I

    add-int v12, v12, v20

    div-int/lit16 v12, v12, 0x200

    const/16 v28, 0x1

    add-int/lit8 v12, v12, 0x1

    move/from16 p1, v5

    add-int/lit8 v5, v9, -0x1

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    goto :goto_e

    :cond_15
    move/from16 p1, v5

    const/4 v5, 0x0

    .line 1784
    :goto_e
    iget v12, v3, LServices/CRect;->right:I

    add-int v12, v12, v20

    if-ltz v12, :cond_16

    .line 1785
    iget v12, v3, LServices/CRect;->right:I

    add-int v12, v12, v20

    div-int/lit16 v12, v12, 0x200

    const/16 v28, 0x1

    add-int/lit8 v12, v12, 0x1

    move/from16 p2, v5

    add-int/lit8 v5, v9, -0x1

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v12, v5

    move/from16 v5, p2

    goto :goto_10

    :cond_16
    move/from16 p2, v5

    goto :goto_f

    :cond_17
    move/from16 p1, v5

    const/4 v5, 0x0

    :goto_f
    const/4 v12, 0x0

    :goto_10
    move/from16 v31, v27

    move-object/from16 v27, v24

    move/from16 v24, v22

    move-object/from16 v22, v14

    move v14, v11

    move v11, v6

    move/from16 v6, p1

    :goto_11
    if-gt v5, v12, :cond_4d

    if-eqz v7, :cond_19

    mul-int v22, v10, v9

    move/from16 p1, v6

    add-int v6, v22, v5

    .line 1793
    invoke-virtual {v7, v6}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v22, v6

    check-cast v22, LServices/CArrayList;

    if-nez v22, :cond_18

    move/from16 v6, p1

    move-object/from16 v32, v7

    move/from16 v33, v9

    move/from16 v38, v10

    move/from16 v34, v12

    move/from16 v35, v13

    move-object/from16 v37, v15

    move-object/from16 v10, v25

    move/from16 v9, v30

    move/from16 v25, v5

    move/from16 v30, v29

    goto/16 :goto_2c

    .line 1799
    :cond_18
    invoke-virtual/range {v22 .. v22}, LServices/CArrayList;->size()I

    move-result v6

    move v11, v6

    goto :goto_12

    :cond_19
    move/from16 p1, v6

    :goto_12
    move-object/from16 v6, v22

    move-object/from16 v32, v7

    move/from16 v33, v9

    move/from16 v34, v12

    move v9, v14

    move/from16 v7, v24

    const/4 v12, 0x0

    move/from16 v14, p1

    :goto_13
    if-ge v12, v11, :cond_4c

    move/from16 v22, v11

    .line 1804
    iget-object v11, v0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    move/from16 v35, v13

    iget v13, v15, LFrame/CLayer;->nFirstLOIndex:I

    add-int/2addr v13, v12

    int-to-short v13, v13

    invoke-virtual {v11, v13}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v11

    if-eqz v6, :cond_1a

    .line 1807
    iget-object v11, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v11, v11, LApplication/CRunApp;->frame:LApplication/CRunFrame;

    iget-object v11, v11, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    invoke-virtual {v6, v12}, LServices/CArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->shortValue()S

    move-result v13

    invoke-virtual {v11, v13}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v11

    .line 1809
    :cond_1a
    iget-object v13, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v13, v13, LApplication/CRunApp;->OIList:LOI/COIList;

    move-object/from16 v36, v6

    iget-short v6, v11, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v13, v6}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v6

    if-eqz v6, :cond_4b

    .line 1810
    iget-object v13, v6, LOI/COI;->oiOC:LOI/COC;

    if-nez v13, :cond_1b

    goto/16 :goto_28

    .line 1815
    :cond_1b
    iget-object v13, v6, LOI/COI;->oiOC:LOI/COC;

    .line 1816
    iget-short v6, v6, LOI/COI;->oiType:S

    move-object/from16 v37, v15

    .line 1819
    iget v15, v11, LFrame/CLO;->loX:I

    sub-int v15, v15, v20

    move/from16 v38, v10

    move-object/from16 v10, v25

    iput v15, v10, LServices/CRect;->left:I

    .line 1820
    iget v15, v11, LFrame/CLO;->loY:I

    sub-int v15, v15, v21

    iput v15, v10, LServices/CRect;->top:I

    const/4 v15, 0x2

    if-ge v6, v15, :cond_1e

    .line 1827
    iget-short v11, v13, LOI/COC;->ocObstacleType:S

    if-eqz v11, :cond_1d

    const/4 v15, 0x3

    if-eq v11, v15, :cond_1d

    const/4 v15, 0x4

    if-ne v11, v15, :cond_1c

    goto :goto_14

    .line 1832
    :cond_1c
    iget-short v15, v13, LOI/COC;->ocColMode:S

    move/from16 v24, v11

    .line 1833
    iget v11, v10, LServices/CRect;->left:I

    move/from16 v25, v15

    iget v15, v13, LOI/COC;->ocCx:I

    add-int/2addr v11, v15

    iput v11, v10, LServices/CRect;->right:I

    .line 1834
    iget v11, v10, LServices/CRect;->top:I

    iget v15, v13, LOI/COC;->ocCy:I

    add-int/2addr v11, v15

    iput v11, v10, LServices/CRect;->bottom:I

    move/from16 p7, v9

    move/from16 v11, v24

    move/from16 v15, v25

    move/from16 v25, v5

    move/from16 v24, v12

    move-object/from16 v5, v23

    goto :goto_16

    :cond_1d
    :goto_14
    move/from16 v25, v5

    goto/16 :goto_27

    .line 1839
    :cond_1e
    move-object v15, v13

    check-cast v15, LOI/CObjectCommon;

    move/from16 v25, v5

    .line 1840
    iget v5, v15, LOI/CObjectCommon;->ocOEFlags:I

    const/16 v24, 0x2

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_4a

    iget-object v5, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-short v11, v11, LFrame/CLO;->loHandle:S

    invoke-virtual {v5, v11}, LRunLoop/CRun;->find_HeaderObject(S)LObjects/CObject;

    move-result-object v5

    if-nez v5, :cond_1f

    goto/16 :goto_27

    .line 1844
    :cond_1f
    iget-short v11, v15, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v11, v11, 0x30

    move/from16 v24, v12

    const/4 v12, 0x4

    shr-int/2addr v11, v12

    if-eqz v11, :cond_49

    move/from16 p7, v9

    const/4 v9, 0x3

    if-eq v11, v9, :cond_48

    if-ne v11, v12, :cond_20

    goto/16 :goto_26

    .line 1850
    :cond_20
    iget-short v9, v15, LOI/CObjectCommon;->ocFlags2:S

    and-int/2addr v9, v12

    if-eqz v9, :cond_21

    const/4 v9, 0x1

    goto :goto_15

    :cond_21
    const/4 v9, 0x0

    .line 1851
    :goto_15
    iget v12, v5, LObjects/CObject;->hoX:I

    iget v15, v0, LApplication/CRunFrame;->leX:I

    sub-int/2addr v12, v15

    iget v15, v5, LObjects/CObject;->hoImgXSpot:I

    sub-int/2addr v12, v15

    iput v12, v10, LServices/CRect;->left:I

    .line 1852
    iget v12, v5, LObjects/CObject;->hoY:I

    iget v15, v0, LApplication/CRunFrame;->leY:I

    sub-int/2addr v12, v15

    iget v15, v5, LObjects/CObject;->hoImgYSpot:I

    sub-int/2addr v12, v15

    iput v12, v10, LServices/CRect;->top:I

    .line 1853
    iget v12, v10, LServices/CRect;->left:I

    iget v15, v5, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v12, v15

    iput v12, v10, LServices/CRect;->right:I

    .line 1854
    iget v12, v10, LServices/CRect;->top:I

    iget v15, v5, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v12, v15

    iput v12, v10, LServices/CRect;->bottom:I

    move v15, v9

    :goto_16
    if-eqz v19, :cond_34

    if-eqz v7, :cond_2e

    const/4 v9, 0x1

    if-eq v7, v9, :cond_2a

    const/4 v9, 0x2

    if-eq v7, v9, :cond_27

    const/4 v9, 0x3

    if-eq v7, v9, :cond_22

    goto/16 :goto_1d

    .line 1946
    :cond_22
    iget v7, v10, LServices/CRect;->left:I

    if-gez v7, :cond_23

    .line 1949
    iget v7, v10, LServices/CRect;->left:I

    move/from16 v9, v30

    add-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->left:I

    .line 1950
    iget v7, v10, LServices/CRect;->right:I

    add-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->right:I

    goto :goto_17

    :cond_23
    move/from16 v9, v30

    .line 1952
    iget v7, v10, LServices/CRect;->right:I

    if-le v7, v9, :cond_24

    .line 1955
    iget v7, v10, LServices/CRect;->left:I

    sub-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->left:I

    .line 1956
    iget v7, v10, LServices/CRect;->right:I

    sub-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->right:I

    .line 1958
    :cond_24
    :goto_17
    iget v7, v10, LServices/CRect;->top:I

    if-gez v7, :cond_25

    .line 1961
    iget v7, v10, LServices/CRect;->top:I

    move/from16 v12, v29

    add-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->top:I

    .line 1962
    iget v7, v10, LServices/CRect;->bottom:I

    add-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->bottom:I

    goto :goto_18

    :cond_25
    move/from16 v12, v29

    .line 1964
    iget v7, v10, LServices/CRect;->bottom:I

    if-le v7, v12, :cond_26

    .line 1967
    iget v7, v10, LServices/CRect;->top:I

    sub-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->top:I

    .line 1968
    iget v7, v10, LServices/CRect;->bottom:I

    sub-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->bottom:I

    :cond_26
    :goto_18
    and-int/lit8 v31, v31, -0x5

    goto/16 :goto_1c

    :cond_27
    move/from16 v12, v29

    move/from16 v9, v30

    .line 1919
    iget v7, v10, LServices/CRect;->top:I

    if-gez v7, :cond_28

    .line 1922
    iget v7, v10, LServices/CRect;->top:I

    add-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->top:I

    .line 1923
    iget v7, v10, LServices/CRect;->bottom:I

    add-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->bottom:I

    goto :goto_19

    .line 1925
    :cond_28
    iget v7, v10, LServices/CRect;->bottom:I

    if-le v7, v12, :cond_29

    .line 1928
    iget v7, v10, LServices/CRect;->top:I

    sub-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->top:I

    .line 1929
    iget v7, v10, LServices/CRect;->bottom:I

    sub-int/2addr v7, v12

    iput v7, v10, LServices/CRect;->bottom:I

    :cond_29
    :goto_19
    and-int/lit8 v31, v31, -0x3

    and-int/lit8 v7, v31, 0x1

    if-eqz v7, :cond_2d

    goto :goto_1b

    :cond_2a
    move/from16 v12, v29

    move/from16 v9, v30

    .line 1892
    iget v7, v10, LServices/CRect;->left:I

    if-gez v7, :cond_2b

    .line 1895
    iget v7, v10, LServices/CRect;->left:I

    add-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->left:I

    .line 1896
    iget v7, v10, LServices/CRect;->right:I

    add-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->right:I

    goto :goto_1a

    .line 1898
    :cond_2b
    iget v7, v10, LServices/CRect;->right:I

    if-le v7, v9, :cond_2c

    .line 1901
    iget v7, v10, LServices/CRect;->left:I

    sub-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->left:I

    .line 1902
    iget v7, v10, LServices/CRect;->right:I

    sub-int/2addr v7, v9

    iput v7, v10, LServices/CRect;->right:I

    :cond_2c
    :goto_1a
    and-int/lit8 v31, v31, -0x2

    and-int/lit8 v7, v31, 0x2

    if-eqz v7, :cond_2d

    goto :goto_1c

    :cond_2d
    const/16 v29, 0x0

    goto :goto_1e

    :cond_2e
    move/from16 v12, v29

    move/from16 v9, v30

    move/from16 p1, v7

    if-eqz v17, :cond_32

    .line 1865
    iget v7, v10, LServices/CRect;->left:I

    if-ltz v7, :cond_2f

    iget v7, v10, LServices/CRect;->right:I

    if-le v7, v9, :cond_32

    :cond_2f
    if-eqz v18, :cond_31

    .line 1868
    iget v7, v10, LServices/CRect;->top:I

    if-ltz v7, :cond_30

    iget v7, v10, LServices/CRect;->bottom:I

    if-le v7, v12, :cond_31

    :cond_30
    or-int/lit8 v31, v31, 0x7

    const/16 v29, 0x3

    goto :goto_1e

    :cond_31
    or-int/lit8 v31, v31, 0x1

    :goto_1b
    const/16 v29, 0x1

    goto :goto_1e

    :cond_32
    if-eqz v18, :cond_35

    .line 1882
    iget v7, v10, LServices/CRect;->top:I

    if-ltz v7, :cond_33

    iget v7, v10, LServices/CRect;->bottom:I

    if-le v7, v12, :cond_35

    :cond_33
    or-int/lit8 v31, v31, 0x2

    :goto_1c
    const/16 v29, 0x2

    goto :goto_1e

    :cond_34
    :goto_1d
    move/from16 p1, v7

    move/from16 v12, v29

    move/from16 v9, v30

    :cond_35
    move/from16 v29, p1

    .line 1982
    :goto_1e
    iget v7, v3, LServices/CRect;->right:I

    move/from16 v30, v12

    iget v12, v10, LServices/CRect;->left:I

    if-le v7, v12, :cond_40

    iget v7, v3, LServices/CRect;->bottom:I

    iget v12, v10, LServices/CRect;->top:I

    if-gt v7, v12, :cond_36

    goto/16 :goto_22

    .line 1988
    :cond_36
    iget v7, v3, LServices/CRect;->left:I

    iget v12, v10, LServices/CRect;->right:I

    if-ge v7, v12, :cond_40

    iget v7, v3, LServices/CRect;->top:I

    iget v12, v10, LServices/CRect;->bottom:I

    if-lt v7, v12, :cond_37

    goto/16 :goto_22

    :cond_37
    const/4 v7, 0x2

    if-ne v11, v7, :cond_38

    if-nez p9, :cond_38

    goto/16 :goto_22

    :cond_38
    if-eqz v15, :cond_3b

    if-eqz v8, :cond_39

    const/4 v5, 0x1

    return v5

    :cond_39
    const/4 v5, 0x1

    if-nez v1, :cond_3a

    if-nez v1, :cond_3a

    return v5

    .line 2029
    :cond_3a
    iget v5, v10, LServices/CRect;->left:I

    iget v6, v3, LServices/CRect;->left:I

    sub-int/2addr v5, v6

    iget v6, v10, LServices/CRect;->top:I

    iget v7, v3, LServices/CRect;->top:I

    sub-int/2addr v6, v7

    iget v7, v10, LServices/CRect;->right:I

    iget v11, v10, LServices/CRect;->left:I

    sub-int/2addr v7, v11

    iget v11, v10, LServices/CRect;->bottom:I

    iget v12, v10, LServices/CRect;->top:I

    sub-int/2addr v11, v12

    move-object/from16 p1, v1

    move/from16 p2, v14

    move/from16 p3, v5

    move/from16 p4, v6

    move/from16 p5, v7

    move/from16 p6, v11

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v5

    if-eqz v5, :cond_40

    const/4 v5, 0x1

    return v5

    :cond_3b
    const/4 v7, 0x2

    if-ne v11, v7, :cond_3c

    const/4 v11, 0x1

    goto :goto_1f

    :cond_3c
    const/4 v11, 0x0

    :goto_1f
    if-ge v6, v7, :cond_3e

    .line 2051
    iget-object v5, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    check-cast v13, LOI/COCBackground;

    iget-short v6, v13, LOI/COCBackground;->ocImage:S

    invoke-virtual {v5, v6}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v39

    if-eqz v39, :cond_3d

    const/16 v41, 0x0

    const-wide/high16 v42, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v44, 0x3ff0000000000000L    # 1.0

    move/from16 v40, v11

    .line 2053
    invoke-virtual/range {v39 .. v45}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v5

    goto :goto_20

    :cond_3d
    move-object/from16 v27, v23

    goto :goto_21

    .line 2057
    :cond_3e
    invoke-virtual {v5, v11}, LObjects/CObject;->getCollisionMask(I)LSprites/CMask;

    move-result-object v5

    :goto_20
    move-object/from16 v27, v5

    :goto_21
    if-eqz v8, :cond_41

    if-nez v27, :cond_3f

    const/4 v5, 0x1

    return v5

    :cond_3f
    const/4 v5, 0x0

    .line 2069
    iget v6, v3, LServices/CRect;->left:I

    iget v7, v10, LServices/CRect;->left:I

    sub-int/2addr v6, v7

    iget v7, v3, LServices/CRect;->top:I

    iget v11, v10, LServices/CRect;->top:I

    sub-int/2addr v7, v11

    move-object/from16 p1, v27

    move/from16 p2, v5

    move/from16 p3, v6

    move/from16 p4, v7

    move/from16 p5, v2

    move/from16 p6, v4

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v5

    if-eqz v5, :cond_40

    const/4 v5, 0x1

    return v5

    :cond_40
    :goto_22
    move/from16 v5, p7

    goto/16 :goto_24

    :cond_41
    move/from16 v5, p7

    if-eqz p7, :cond_43

    if-le v5, v4, :cond_42

    move v5, v4

    :cond_42
    sub-int v6, v4, v5

    move v14, v6

    goto :goto_23

    :cond_43
    const/4 v14, 0x0

    :goto_23
    if-nez v27, :cond_44

    .line 2091
    iget v6, v10, LServices/CRect;->left:I

    iget v7, v3, LServices/CRect;->left:I

    sub-int/2addr v6, v7

    iget v7, v10, LServices/CRect;->top:I

    iget v11, v3, LServices/CRect;->top:I

    sub-int/2addr v7, v11

    iget v11, v10, LServices/CRect;->right:I

    iget v12, v10, LServices/CRect;->left:I

    sub-int/2addr v11, v12

    iget v12, v10, LServices/CRect;->bottom:I

    iget v13, v10, LServices/CRect;->top:I

    sub-int/2addr v12, v13

    move-object/from16 p1, v1

    move/from16 p2, v14

    move/from16 p3, v6

    move/from16 p4, v7

    move/from16 p5, v11

    move/from16 p6, v12

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v6

    if-eqz v6, :cond_46

    const/4 v6, 0x1

    return v6

    :cond_44
    if-nez v1, :cond_45

    const/4 v6, 0x0

    .line 2102
    iget v7, v3, LServices/CRect;->left:I

    iget v11, v10, LServices/CRect;->left:I

    sub-int/2addr v7, v11

    iget v11, v3, LServices/CRect;->top:I

    iget v12, v10, LServices/CRect;->top:I

    sub-int/2addr v11, v12

    move-object/from16 p1, v27

    move/from16 p2, v6

    move/from16 p3, v7

    move/from16 p4, v11

    move/from16 p5, v2

    move/from16 p6, v4

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v6

    if-eqz v6, :cond_46

    const/4 v6, 0x1

    return v6

    :cond_45
    const/4 v6, 0x0

    .line 2110
    iget v7, v10, LServices/CRect;->left:I

    iget v11, v10, LServices/CRect;->top:I

    iget v12, v3, LServices/CRect;->left:I

    iget v13, v3, LServices/CRect;->top:I

    move-object/from16 p1, v27

    move/from16 p2, v6

    move/from16 p3, v7

    move/from16 p4, v11

    move-object/from16 p5, v1

    move/from16 p6, v14

    move/from16 p7, v12

    move/from16 p8, v13

    invoke-virtual/range {p1 .. p8}, LSprites/CMask;->testMask(IIILSprites/CMask;III)Z

    move-result v6

    if-eqz v6, :cond_46

    const/4 v6, 0x1

    return v6

    :cond_46
    :goto_24
    if-eqz v31, :cond_47

    add-int/lit8 v12, v24, -0x1

    goto :goto_25

    :cond_47
    move/from16 v12, v24

    :goto_25
    move/from16 v7, v29

    goto :goto_2b

    :cond_48
    :goto_26
    move/from16 v5, p7

    move/from16 p1, v7

    goto :goto_2a

    :cond_49
    move/from16 p1, v7

    goto :goto_29

    :cond_4a
    :goto_27
    move/from16 p1, v7

    move v5, v9

    move/from16 v24, v12

    goto :goto_2a

    :cond_4b
    :goto_28
    move/from16 p1, v7

    move/from16 v38, v10

    move/from16 v24, v12

    move-object/from16 v37, v15

    move-object/from16 v10, v25

    move/from16 v25, v5

    :goto_29
    move v5, v9

    :goto_2a
    move/from16 v9, v30

    move/from16 v30, v29

    move/from16 v7, p1

    move/from16 v12, v24

    :goto_2b
    const/4 v6, 0x1

    add-int/2addr v12, v6

    move/from16 v11, v22

    move/from16 v29, v30

    move/from16 v13, v35

    move-object/from16 v6, v36

    move-object/from16 v15, v37

    move/from16 v30, v9

    move v9, v5

    move/from16 v5, v25

    move-object/from16 v25, v10

    move/from16 v10, v38

    goto/16 :goto_13

    :cond_4c
    move-object/from16 v36, v6

    move/from16 p1, v7

    move/from16 v38, v10

    move/from16 v22, v11

    move/from16 v35, v13

    move-object/from16 v37, v15

    move-object/from16 v10, v25

    move/from16 v25, v5

    move v5, v9

    move/from16 v9, v30

    move/from16 v30, v29

    move/from16 v24, p1

    move v6, v14

    move-object/from16 v22, v36

    move v14, v5

    :goto_2c
    add-int/lit8 v5, v25, 0x1

    move-object/from16 v25, v10

    move/from16 v29, v30

    move-object/from16 v7, v32

    move/from16 v12, v34

    move/from16 v13, v35

    move-object/from16 v15, v37

    move/from16 v10, v38

    move/from16 v30, v9

    move/from16 v9, v33

    goto/16 :goto_11

    :cond_4d
    move/from16 p1, v6

    move-object/from16 v32, v7

    move/from16 v33, v9

    move/from16 v38, v10

    move/from16 v35, v13

    move-object/from16 v37, v15

    move-object/from16 v10, v25

    move/from16 v9, v30

    move/from16 v30, v29

    add-int/lit8 v5, v38, 0x1

    move v6, v11

    move v11, v14

    move-object/from16 v14, v22

    move/from16 v22, v24

    move-object/from16 v24, v27

    move/from16 v27, v31

    move v10, v5

    move/from16 v30, v9

    move/from16 v9, v33

    move/from16 v5, p1

    goto/16 :goto_d

    :cond_4e
    move/from16 p1, v5

    move-object v5, v15

    move-object/from16 v10, v25

    move/from16 v9, v30

    move/from16 v30, v29

    .line 2130
    iget-object v6, v5, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    if-eqz v6, :cond_78

    .line 2136
    iget-object v6, v5, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v7, p1

    move v12, v11

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_2d
    if-ge v13, v6, :cond_78

    .line 2139
    iget-object v15, v5, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, LRunLoop/CBkd2;

    if-nez v15, :cond_4f

    move-object/from16 v37, v5

    move/from16 v22, v6

    goto/16 :goto_3e

    :cond_4f
    move-object/from16 v37, v5

    .line 2145
    iget v5, v15, LRunLoop/CBkd2;->x:I

    sub-int v5, v5, v20

    iput v5, v10, LServices/CRect;->left:I

    .line 2146
    iget v5, v15, LRunLoop/CBkd2;->y:I

    sub-int v5, v5, v21

    iput v5, v10, LServices/CRect;->top:I

    .line 2148
    iget-short v5, v15, LRunLoop/CBkd2;->obstacleType:S

    move/from16 v22, v6

    if-eqz v5, :cond_76

    const/4 v6, 0x3

    if-eq v5, v6, :cond_76

    const/4 v6, 0x4

    if-ne v5, v6, :cond_50

    goto/16 :goto_3e

    .line 2153
    :cond_50
    iget-short v6, v15, LRunLoop/CBkd2;->colMode:S

    move/from16 v23, v13

    if-nez v6, :cond_51

    const/4 v6, 0x1

    goto :goto_2e

    :cond_51
    const/4 v6, 0x0

    .line 2156
    :goto_2e
    iget v13, v10, LServices/CRect;->left:I

    move/from16 v25, v12

    iget v12, v15, LRunLoop/CBkd2;->width:I

    add-int/2addr v13, v12

    iput v13, v10, LServices/CRect;->right:I

    .line 2157
    iget v12, v10, LServices/CRect;->top:I

    iget v13, v15, LRunLoop/CBkd2;->height:I

    add-int/2addr v12, v13

    iput v12, v10, LServices/CRect;->bottom:I

    if-eqz v19, :cond_64

    if-eqz v11, :cond_5e

    const/4 v12, 0x1

    if-eq v11, v12, :cond_5a

    const/4 v12, 0x2

    if-eq v11, v12, :cond_57

    const/4 v12, 0x3

    if-eq v11, v12, :cond_52

    goto/16 :goto_35

    .line 2249
    :cond_52
    iget v11, v10, LServices/CRect;->left:I

    if-gez v11, :cond_53

    .line 2252
    iget v11, v10, LServices/CRect;->left:I

    add-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->left:I

    .line 2253
    iget v11, v10, LServices/CRect;->right:I

    add-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->right:I

    goto :goto_2f

    .line 2255
    :cond_53
    iget v11, v10, LServices/CRect;->right:I

    if-le v11, v9, :cond_54

    .line 2258
    iget v11, v10, LServices/CRect;->left:I

    sub-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->left:I

    .line 2259
    iget v11, v10, LServices/CRect;->right:I

    sub-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->right:I

    .line 2261
    :cond_54
    :goto_2f
    iget v11, v10, LServices/CRect;->top:I

    if-gez v11, :cond_55

    .line 2264
    iget v11, v10, LServices/CRect;->top:I

    add-int v11, v11, v30

    iput v11, v10, LServices/CRect;->top:I

    .line 2265
    iget v11, v10, LServices/CRect;->bottom:I

    add-int v11, v11, v30

    iput v11, v10, LServices/CRect;->bottom:I

    move/from16 v13, v30

    goto :goto_30

    .line 2267
    :cond_55
    iget v11, v10, LServices/CRect;->bottom:I

    move/from16 v13, v30

    if-le v11, v13, :cond_56

    .line 2270
    iget v11, v10, LServices/CRect;->top:I

    sub-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->top:I

    .line 2271
    iget v11, v10, LServices/CRect;->bottom:I

    sub-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->bottom:I

    :cond_56
    :goto_30
    and-int/lit8 v11, v14, -0x5

    goto/16 :goto_34

    :cond_57
    move/from16 v13, v30

    const/4 v12, 0x3

    .line 2222
    iget v11, v10, LServices/CRect;->top:I

    if-gez v11, :cond_58

    .line 2225
    iget v11, v10, LServices/CRect;->top:I

    add-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->top:I

    .line 2226
    iget v11, v10, LServices/CRect;->bottom:I

    add-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->bottom:I

    goto :goto_31

    .line 2228
    :cond_58
    iget v11, v10, LServices/CRect;->bottom:I

    if-le v11, v13, :cond_59

    .line 2231
    iget v11, v10, LServices/CRect;->top:I

    sub-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->top:I

    .line 2232
    iget v11, v10, LServices/CRect;->bottom:I

    sub-int/2addr v11, v13

    iput v11, v10, LServices/CRect;->bottom:I

    :cond_59
    :goto_31
    and-int/lit8 v11, v14, -0x3

    and-int/lit8 v14, v11, 0x1

    if-eqz v14, :cond_5d

    goto :goto_33

    :cond_5a
    move/from16 v13, v30

    const/4 v12, 0x3

    .line 2195
    iget v11, v10, LServices/CRect;->left:I

    if-gez v11, :cond_5b

    .line 2198
    iget v11, v10, LServices/CRect;->left:I

    add-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->left:I

    .line 2199
    iget v11, v10, LServices/CRect;->right:I

    add-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->right:I

    goto :goto_32

    .line 2201
    :cond_5b
    iget v11, v10, LServices/CRect;->right:I

    if-le v11, v9, :cond_5c

    .line 2204
    iget v11, v10, LServices/CRect;->left:I

    sub-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->left:I

    .line 2205
    iget v11, v10, LServices/CRect;->right:I

    sub-int/2addr v11, v9

    iput v11, v10, LServices/CRect;->right:I

    :cond_5c
    :goto_32
    and-int/lit8 v11, v14, -0x2

    and-int/lit8 v14, v11, 0x2

    if-eqz v14, :cond_5d

    goto :goto_34

    :cond_5d
    move v14, v11

    const/4 v11, 0x0

    goto :goto_36

    :cond_5e
    move/from16 v13, v30

    const/4 v12, 0x3

    if-eqz v17, :cond_62

    .line 2167
    iget v12, v10, LServices/CRect;->left:I

    if-ltz v12, :cond_5f

    iget v12, v10, LServices/CRect;->right:I

    if-le v12, v9, :cond_62

    :cond_5f
    if-eqz v18, :cond_61

    .line 2170
    iget v11, v10, LServices/CRect;->top:I

    if-ltz v11, :cond_60

    iget v11, v10, LServices/CRect;->bottom:I

    if-le v11, v13, :cond_61

    :cond_60
    or-int/lit8 v11, v14, 0x7

    move v14, v11

    const/4 v11, 0x3

    goto :goto_36

    :cond_61
    or-int/lit8 v11, v14, 0x1

    :goto_33
    move v14, v11

    const/4 v11, 0x1

    goto :goto_36

    :cond_62
    if-eqz v18, :cond_65

    .line 2185
    iget v12, v10, LServices/CRect;->top:I

    if-ltz v12, :cond_63

    iget v12, v10, LServices/CRect;->bottom:I

    if-le v12, v13, :cond_65

    :cond_63
    or-int/lit8 v11, v14, 0x2

    :goto_34
    move v14, v11

    const/4 v11, 0x2

    goto :goto_36

    :cond_64
    :goto_35
    move/from16 v13, v30

    .line 2286
    :cond_65
    :goto_36
    iget v12, v3, LServices/CRect;->right:I

    move/from16 v30, v9

    iget v9, v10, LServices/CRect;->left:I

    if-le v12, v9, :cond_74

    iget v9, v3, LServices/CRect;->bottom:I

    iget v12, v10, LServices/CRect;->top:I

    if-gt v9, v12, :cond_66

    goto/16 :goto_3c

    .line 2291
    :cond_66
    iget v9, v3, LServices/CRect;->left:I

    iget v12, v10, LServices/CRect;->right:I

    if-ge v9, v12, :cond_74

    iget v9, v3, LServices/CRect;->top:I

    iget v12, v10, LServices/CRect;->bottom:I

    if-lt v9, v12, :cond_67

    goto/16 :goto_3c

    :cond_67
    const/4 v9, 0x2

    if-ne v5, v9, :cond_68

    if-nez p9, :cond_68

    goto/16 :goto_3c

    :cond_68
    if-nez v6, :cond_6a

    if-ne v5, v9, :cond_69

    const/4 v5, 0x1

    goto :goto_37

    :cond_69
    const/4 v5, 0x0

    .line 2313
    :goto_37
    iget-object v12, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v12, v12, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v15, v15, LRunLoop/CBkd2;->img:S

    invoke-virtual {v12, v15}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v12

    if-eqz v12, :cond_6a

    const/4 v15, 0x0

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v31, 0x3ff0000000000000L    # 1.0

    move-object/from16 p1, v12

    move/from16 p2, v5

    move/from16 p3, v15

    move-wide/from16 p4, v26

    move-wide/from16 p6, v31

    .line 2315
    invoke-virtual/range {p1 .. p7}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v24

    :cond_6a
    if-nez v6, :cond_6f

    if-nez v24, :cond_6b

    goto :goto_39

    :cond_6b
    if-eqz v8, :cond_6d

    const/4 v5, 0x0

    .line 2356
    iget v6, v3, LServices/CRect;->left:I

    iget v12, v10, LServices/CRect;->left:I

    sub-int/2addr v6, v12

    iget v12, v3, LServices/CRect;->top:I

    iget v15, v10, LServices/CRect;->top:I

    sub-int/2addr v12, v15

    move-object/from16 p1, v24

    move/from16 p2, v5

    move/from16 p3, v6

    move/from16 p4, v12

    move/from16 p5, v2

    move/from16 p6, v4

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v5

    if-eqz v5, :cond_6c

    const/4 v5, 0x1

    return v5

    :cond_6c
    const/4 v5, 0x1

    goto :goto_38

    :cond_6d
    const/4 v5, 0x1

    if-nez v1, :cond_6e

    if-nez v1, :cond_6e

    return v5

    :cond_6e
    const/4 v5, 0x0

    .line 2383
    iget v6, v10, LServices/CRect;->left:I

    iget v12, v10, LServices/CRect;->top:I

    iget v15, v3, LServices/CRect;->left:I

    iget v9, v3, LServices/CRect;->top:I

    move-object/from16 p1, v24

    move/from16 p2, v5

    move/from16 p3, v6

    move/from16 p4, v12

    move-object/from16 p5, v1

    move/from16 p6, v7

    move/from16 p7, v15

    move/from16 p8, v9

    invoke-virtual/range {p1 .. p8}, LSprites/CMask;->testMask(IIILSprites/CMask;III)Z

    move-result v5

    if-eqz v5, :cond_6c

    const/4 v5, 0x1

    return v5

    :goto_38
    move/from16 v12, v25

    goto :goto_3d

    :cond_6f
    :goto_39
    const/4 v5, 0x1

    if-eqz v8, :cond_70

    return v5

    :cond_70
    if-nez v1, :cond_71

    return v5

    :cond_71
    move/from16 v5, v25

    if-eqz v25, :cond_73

    if-le v5, v4, :cond_72

    move v12, v4

    goto :goto_3a

    :cond_72
    move v12, v5

    :goto_3a
    sub-int v5, v4, v12

    move v7, v5

    goto :goto_3b

    :cond_73
    move v12, v5

    const/4 v7, 0x0

    .line 2344
    :goto_3b
    iget v5, v10, LServices/CRect;->left:I

    iget v6, v3, LServices/CRect;->left:I

    sub-int/2addr v5, v6

    iget v6, v10, LServices/CRect;->top:I

    iget v9, v3, LServices/CRect;->top:I

    sub-int/2addr v6, v9

    iget v9, v10, LServices/CRect;->right:I

    iget v15, v10, LServices/CRect;->left:I

    sub-int/2addr v9, v15

    iget v15, v10, LServices/CRect;->bottom:I

    iget v0, v10, LServices/CRect;->top:I

    sub-int v0, v15, v0

    move-object/from16 p1, v1

    move/from16 p2, v7

    move/from16 p3, v5

    move/from16 p4, v6

    move/from16 p5, v9

    move/from16 p6, v0

    invoke-virtual/range {p1 .. p6}, LSprites/CMask;->testRect(IIIII)Z

    move-result v0

    if-eqz v0, :cond_75

    const/4 v0, 0x1

    return v0

    :cond_74
    :goto_3c
    move/from16 v5, v25

    move v12, v5

    :cond_75
    :goto_3d
    if-eqz v14, :cond_77

    add-int/lit8 v0, v23, -0x1

    move/from16 v23, v0

    goto :goto_3f

    :cond_76
    :goto_3e
    move v5, v12

    move/from16 v23, v13

    move/from16 v13, v30

    move/from16 v30, v9

    move v12, v5

    :cond_77
    :goto_3f
    const/4 v0, 0x1

    add-int/lit8 v5, v23, 0x1

    move-object/from16 v0, p0

    move/from16 v6, v22

    move/from16 v9, v30

    move/from16 v30, v13

    move v13, v5

    move-object/from16 v5, v37

    goto/16 :goto_2d

    :cond_78
    return v16
.end method

.method colMask_TestSprite(LSprites/CSprite;IIIFFFII)Z
    .locals 13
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
            "pSpr",
            "newImg",
            "newX",
            "newY",
            "newAngle",
            "newScaleX",
            "newScaleY",
            "subHt",
            "nPlane"
        }
    .end annotation

    move-object v0, p0

    move-object v10, p1

    move/from16 v11, p8

    const/4 v12, 0x0

    if-eqz v10, :cond_d

    .line 2755
    iget-object v1, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 2763
    :cond_0
    iget-object v1, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-short v1, v1, LSprites/CSpriteGen;->colMode:S

    if-nez p2, :cond_1

    .line 2769
    iget-short v2, v10, LSprites/CSprite;->sprImg:S

    goto :goto_0

    :cond_1
    move v2, p2

    :goto_0
    if-eqz v1, :cond_6

    .line 2773
    iget v1, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x100

    if-nez v1, :cond_6

    .line 2780
    iget-object v1, v0, LApplication/CRunFrame;->rhPtr:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    int-to-short v3, v2

    const/16 v4, 0x1000

    move/from16 v2, p6

    float-to-double v6, v2

    move/from16 v2, p7

    float-to-double v8, v2

    move-object v2, p1

    move/from16 v5, p5

    invoke-virtual/range {v1 .. v9}, LSprites/CSpriteGen;->getSpriteMask(LSprites/CSprite;SIFDD)LSprites/CMask;

    move-result-object v1

    if-nez v1, :cond_2

    .line 2783
    iget v2, v10, LSprites/CSprite;->sprX:I

    iget v3, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v2, v3

    sub-int v2, p3, v2

    .line 2784
    iget v3, v10, LSprites/CSprite;->sprY:I

    iget v4, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v3, v4

    sub-int v3, p4, v3

    .line 2785
    iget v4, v10, LSprites/CSprite;->sprX2:I

    iget v5, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v4, v5

    .line 2786
    iget v5, v10, LSprites/CSprite;->sprY2:I

    iget v6, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v5, v6

    goto :goto_2

    .line 2791
    :cond_2
    iget v2, v10, LSprites/CSprite;->sprFlags:I

    const/high16 v3, 0x400000

    and-int/2addr v2, v3

    if-nez v2, :cond_3

    .line 2793
    invoke-virtual {v1}, LSprites/CMask;->getSpotX()I

    move-result v2

    sub-int v2, p3, v2

    .line 2794
    invoke-virtual {v1}, LSprites/CMask;->getSpotY()I

    move-result v3

    sub-int v3, p4, v3

    goto :goto_1

    :cond_3
    move/from16 v2, p3

    move/from16 v3, p4

    .line 2796
    :goto_1
    invoke-virtual {v1}, LSprites/CMask;->getWidth()I

    move-result v4

    .line 2797
    invoke-virtual {v1}, LSprites/CMask;->getHeight()I

    move-result v5

    :goto_2
    if-eqz v1, :cond_a

    if-eqz v11, :cond_5

    if-le v11, v5, :cond_4

    move v11, v5

    :cond_4
    sub-int v12, v5, v11

    add-int/2addr v3, v12

    .line 2816
    :cond_5
    iget-object v4, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    move-object p1, v4

    move-object p2, v1

    move/from16 p3, v12

    move/from16 p4, v2

    move/from16 p5, v3

    move/from16 p6, p9

    invoke-virtual/range {p1 .. p6}, LSprites/CColMask;->testMask(LSprites/CMask;IIII)Z

    move-result v1

    return v1

    :cond_6
    if-eqz v2, :cond_9

    .line 2822
    iget-short v1, v10, LSprites/CSprite;->sprImg:S

    if-eq v2, v1, :cond_9

    iget v1, v10, LSprites/CSprite;->sprFlags:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_7

    goto :goto_3

    .line 2831
    :cond_7
    iget-object v1, v0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    int-to-short v2, v2

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 2834
    invoke-virtual {v1}, LBanks/CImage;->getXSpot()I

    move-result v2

    sub-int v2, p3, v2

    .line 2835
    invoke-virtual {v1}, LBanks/CImage;->getYSpot()I

    move-result v3

    sub-int v3, p4, v3

    .line 2836
    invoke-virtual {v1}, LBanks/CImage;->getWidth()I

    move-result v4

    .line 2837
    invoke-virtual {v1}, LBanks/CImage;->getHeight()I

    move-result v5

    goto :goto_5

    .line 2841
    :cond_8
    iget v1, v10, LSprites/CSprite;->sprX:I

    iget v2, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v1, v2

    sub-int v2, p3, v1

    .line 2842
    iget v1, v10, LSprites/CSprite;->sprY:I

    iget v3, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v1, v3

    sub-int v3, p4, v1

    .line 2843
    iget v1, v10, LSprites/CSprite;->sprX2:I

    iget v4, v10, LSprites/CSprite;->sprX1:I

    sub-int v4, v1, v4

    .line 2844
    iget v1, v10, LSprites/CSprite;->sprY2:I

    iget v5, v10, LSprites/CSprite;->sprY1:I

    goto :goto_4

    .line 2824
    :cond_9
    :goto_3
    iget v1, v10, LSprites/CSprite;->sprX:I

    iget v2, v10, LSprites/CSprite;->sprX1:I

    sub-int/2addr v1, v2

    sub-int v2, p3, v1

    .line 2825
    iget v1, v10, LSprites/CSprite;->sprY:I

    iget v3, v10, LSprites/CSprite;->sprY1:I

    sub-int/2addr v1, v3

    sub-int v3, p4, v1

    .line 2826
    iget v1, v10, LSprites/CSprite;->sprX2:I

    iget v4, v10, LSprites/CSprite;->sprX1:I

    sub-int v4, v1, v4

    .line 2827
    iget v1, v10, LSprites/CSprite;->sprY2:I

    iget v5, v10, LSprites/CSprite;->sprY1:I

    :goto_4
    sub-int v5, v1, v5

    :cond_a
    :goto_5
    if-eqz v11, :cond_c

    if-le v11, v5, :cond_b

    move v11, v5

    :cond_b
    sub-int/2addr v5, v11

    add-int/2addr v3, v5

    goto :goto_6

    :cond_c
    move v11, v5

    .line 2860
    :goto_6
    iget-object v1, v0, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    move-object p1, v1

    move p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move/from16 p5, v11

    move/from16 p6, p9

    invoke-virtual/range {p1 .. p6}, LSprites/CColMask;->testRect(IIIII)Z

    move-result v1

    return v1

    :cond_d
    :goto_7
    return v12
.end method

.method public getMaskBits()I
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 401
    :goto_0
    iget-object v2, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v2, v2, LFrame/CLOList;->nIndex:I

    if-ge v0, v2, :cond_5

    .line 403
    iget-object v2, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    int-to-short v3, v0

    invoke-virtual {v2, v3}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v2

    .line 404
    iget-short v3, v2, LFrame/CLO;->loLayer:S

    if-lez v3, :cond_0

    goto :goto_2

    .line 407
    :cond_0
    iget-object v3, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v2, v2, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v3, v2}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v2

    .line 408
    iget-short v3, v2, LOI/COI;->oiType:S

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ge v3, v5, :cond_1

    .line 410
    iget-object v2, v2, LOI/COI;->oiOC:LOI/COC;

    .line 411
    iget-short v2, v2, LOI/COC;->ocObstacleType:S

    if-eq v2, v4, :cond_3

    if-eq v2, v5, :cond_2

    goto :goto_1

    .line 423
    :cond_1
    iget-object v2, v2, LOI/COI;->oiOC:LOI/COC;

    check-cast v2, LOI/CObjectCommon;

    .line 424
    iget v3, v2, LOI/CObjectCommon;->ocOEFlags:I

    and-int/2addr v3, v5

    if-eqz v3, :cond_4

    .line 426
    iget-short v2, v2, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit8 v2, v2, 0x30

    shr-int/lit8 v2, v2, 0x4

    if-eq v2, v4, :cond_3

    if-eq v2, v5, :cond_2

    goto :goto_1

    :cond_2
    or-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_3
    or-int/lit8 v1, v1, 0x1

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return v1
.end method

.method public initSize()V
    .locals 2

    .line 339
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-short v0, v0, LApplication/CRunApp;->gaFlags:S

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->widthSetting:I

    iget v1, p0, LApplication/CRunFrame;->leWidth:I

    if-gt v0, v1, :cond_0

    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->heightSetting:I

    iget v1, p0, LApplication/CRunFrame;->leHeight:I

    if-le v0, v1, :cond_1

    .line 341
    :cond_0
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v1, p0, LApplication/CRunFrame;->leWidth:I

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 342
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v1, p0, LApplication/CRunFrame;->leHeight:I

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    goto :goto_0

    .line 345
    :cond_1
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->widthSetting:I

    iput v1, v0, LApplication/CRunApp;->gaCxWin:I

    .line 346
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->heightSetting:I

    iput v1, v0, LApplication/CRunApp;->gaCyWin:I

    :goto_0
    return-void
.end method

.method public loadFullFrame(I)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    .line 163
    iput v0, p0, LApplication/CRunFrame;->frame_number:I

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loading frame #:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LApplication/CRunFrame;->frame_number:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->frameOffsets:[J

    aget-wide v2, v1, p1

    long-to-int p1, v2

    invoke-virtual {v0, p1}, LServices/CFile;->seek(I)V

    .line 169
    new-instance p1, LEvents/CEventProgram;

    invoke-direct {p1}, LEvents/CEventProgram;-><init>()V

    iput-object p1, p0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    .line 170
    new-instance p1, LFrame/CLOList;

    invoke-direct {p1}, LFrame/CLOList;-><init>()V

    iput-object p1, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    .line 171
    new-instance p1, LServices/CRect;

    invoke-direct {p1}, LServices/CRect;-><init>()V

    iput-object p1, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    .line 173
    new-instance p1, LServices/CChunk;

    invoke-direct {p1}, LServices/CChunk;-><init>()V

    const/4 v0, -0x1

    .line 177
    iput-short v0, p0, LApplication/CRunFrame;->m_wRandomSeed:S

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 178
    :goto_0
    iget-short v3, p1, LServices/CChunk;->chID:S

    const/16 v4, 0x7f7f

    if-eq v3, v4, :cond_e

    .line 180
    iget-object v3, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1, v3}, LServices/CChunk;->readHeader(LServices/CFile;)S

    .line 181
    iget v3, p1, LServices/CChunk;->chSize:I

    if-nez v3, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    iget-object v3, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->getFilePointer()I

    move-result v3

    iget v4, p1, LServices/CChunk;->chSize:I

    add-int/2addr v3, v4

    int-to-long v3, v3

    .line 184
    iget-short v5, p1, LServices/CChunk;->chID:S

    const/16 v6, 0x3334

    if-eq v5, v6, :cond_b

    const/16 v6, 0x3335

    if-eq v5, v6, :cond_a

    const/16 v6, 0x3338

    if-eq v5, v6, :cond_9

    const/16 v6, 0x333d

    if-eq v5, v6, :cond_8

    const/16 v6, 0x3341

    if-eq v5, v6, :cond_7

    const/16 v6, 0x3342

    if-eq v5, v6, :cond_3

    const/16 v6, 0x3349

    if-eq v5, v6, :cond_2

    const/16 v6, 0x334a

    if-eq v5, v6, :cond_1

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_1

    .line 228
    :pswitch_0
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAInt()I

    move-result v5

    iput v5, p0, LApplication/CRunFrame;->m_dwMvtTimerBase:I

    goto/16 :goto_1

    .line 267
    :pswitch_1
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAInt()I

    move-result v5

    iput v5, p0, LApplication/CRunFrame;->frameAlpha:I

    .line 268
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAInt()I

    move-result v5

    iput v5, p0, LApplication/CRunFrame;->keyTimeOut:I

    goto/16 :goto_1

    .line 247
    :pswitch_2
    invoke-virtual {p0}, LApplication/CRunFrame;->loadLayerEffects()V

    goto/16 :goto_1

    .line 223
    :pswitch_3
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, p0, LApplication/CRunFrame;->m_wRandomSeed:S

    goto/16 :goto_1

    .line 280
    :cond_1
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, p0, LApplication/CRunFrame;->joystick:S

    .line 281
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAShort()S

    move-result v5

    iput-short v5, p0, LApplication/CRunFrame;->iPhoneOptions:S

    goto/16 :goto_1

    .line 274
    :cond_2
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAInt()I

    move-result v5

    iput v5, p0, LApplication/CRunFrame;->frameInkEffect:I

    .line 275
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAInt()I

    move-result v5

    iput v5, p0, LApplication/CRunFrame;->frameInkEffectParam:I

    goto/16 :goto_1

    .line 211
    :cond_3
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget-object v6, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v6, v6, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5, v6}, LServices/CRect;->load(LServices/CFile;)V

    .line 212
    iget v5, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_d

    .line 214
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->right:I

    iget-object v6, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v6, LServices/CRect;->left:I

    sub-int/2addr v5, v6

    if-eq v5, v1, :cond_4

    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->right:I

    iget-object v6, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v6, LServices/CRect;->left:I

    sub-int/2addr v5, v6

    iget v6, p0, LApplication/CRunFrame;->leWidth:I

    if-ge v5, v6, :cond_5

    .line 215
    :cond_4
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v5, LServices/CRect;->left:I

    iget v7, p0, LApplication/CRunFrame;->leWidth:I

    add-int/2addr v6, v7

    iput v6, v5, LServices/CRect;->right:I

    .line 216
    :cond_5
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->bottom:I

    iget-object v6, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v6, LServices/CRect;->top:I

    sub-int/2addr v5, v6

    if-eq v5, v2, :cond_6

    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v5, v5, LServices/CRect;->bottom:I

    iget-object v6, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v6, LServices/CRect;->top:I

    sub-int/2addr v5, v6

    iget v6, p0, LApplication/CRunFrame;->leHeight:I

    if-ge v5, v6, :cond_d

    .line 217
    :cond_6
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, v5, LServices/CRect;->top:I

    iget v7, p0, LApplication/CRunFrame;->leHeight:I

    add-int/2addr v6, v7

    iput v6, v5, LServices/CRect;->bottom:I

    goto :goto_1

    .line 242
    :cond_7
    invoke-virtual {p0}, LApplication/CRunFrame;->loadLayers()V

    goto :goto_1

    .line 261
    :cond_8
    iget-object v5, p0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    iget-object v6, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    invoke-virtual {v5, v6}, LEvents/CEventProgram;->load(LApplication/CRunApp;)V

    .line 262
    iget-object v5, p0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    iget-short v5, v5, LEvents/CEventProgram;->maxObjects:S

    iput-short v5, p0, LApplication/CRunFrame;->maxObjects:S

    goto :goto_1

    .line 252
    :cond_9
    iget-object v5, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget-object v6, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    invoke-virtual {v5, v6}, LFrame/CLOList;->load(LApplication/CRunApp;)V

    goto :goto_1

    .line 233
    :cond_a
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v5}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, LApplication/CRunFrame;->frameName:Ljava/lang/String;

    goto :goto_1

    .line 188
    :cond_b
    invoke-virtual {p0}, LApplication/CRunFrame;->loadHeader()V

    .line 190
    iget v5, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_c

    .line 192
    iget v1, p0, LApplication/CRunFrame;->leWidth:I

    .line 193
    iget v2, p0, LApplication/CRunFrame;->leHeight:I

    .line 195
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->gaCxWin:I

    iput v5, p0, LApplication/CRunFrame;->leWidth:I

    .line 196
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->gaCyWin:I

    iput v5, p0, LApplication/CRunFrame;->leHeight:I

    .line 199
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iput v0, v5, LServices/CRect;->top:I

    iput v0, v5, LServices/CRect;->left:I

    .line 200
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, p0, LApplication/CRunFrame;->leWidth:I

    iput v6, v5, LServices/CRect;->right:I

    .line 201
    iget-object v5, p0, LApplication/CRunFrame;->leVirtualRect:LServices/CRect;

    iget v6, p0, LApplication/CRunFrame;->leHeight:I

    iput v6, v5, LServices/CRect;->bottom:I

    .line 204
    :cond_c
    invoke-virtual {p0}, LApplication/CRunFrame;->initSize()V

    .line 205
    invoke-virtual {p0}, LApplication/CRunFrame;->updateSize()V

    .line 298
    :cond_d
    :goto_1
    iget-object v5, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->file:LServices/CFile;

    long-to-int v4, v3

    invoke-virtual {v5, v4}, LServices/CFile;->seek(I)V

    goto/16 :goto_0

    .line 302
    :cond_e
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {p1}, LOI/COIList;->resetToLoad()V

    const/4 p1, 0x0

    .line 304
    :goto_2
    iget-object v1, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget v1, v1, LFrame/CLOList;->nIndex:I

    if-ge p1, v1, :cond_f

    .line 306
    iget-object v1, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    int-to-short v2, p1

    invoke-virtual {v1, v2}, LFrame/CLOList;->getLOFromIndex(S)LFrame/CLO;

    move-result-object v1

    .line 307
    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short v1, v1, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v2, v1}, LOI/COIList;->setToLoad(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 312
    :cond_f
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {p1}, LBanks/CImageBank;->resetToLoad()V

    .line 313
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {p1}, LBanks/CFontBank;->resetToLoad()V

    .line 314
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1, v1}, LOI/COIList;->load(LServices/CFile;)V

    .line 316
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {p1, v1, v2}, LOI/COIList;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 317
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {p1}, LBanks/CImageBank;->load()V

    .line 318
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1, v1}, LBanks/CFontBank;->load(LServices/CFile;)V

    .line 320
    iget-object p1, p0, LApplication/CRunFrame;->evtProg:LEvents/CEventProgram;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->musicBank:LBanks/CMusicBank;

    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->soundBank:LBanks/CSoundBank;

    invoke-virtual {p1, v1, v2}, LEvents/CEventProgram;->enumSounds(LBanks/IEnum;LBanks/IEnum;)V

    .line 321
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->soundBank:LBanks/CSoundBank;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    invoke-virtual {p1, v1}, LBanks/CSoundBank;->load(LApplication/CRunApp;)V

    .line 322
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->musicBank:LBanks/CMusicBank;

    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    invoke-virtual {p1, v1}, LBanks/CMusicBank;->load(LApplication/CRunApp;)V

    .line 325
    iget-object p1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {p1}, LOI/COIList;->resetOICurrent()V

    .line 326
    :goto_3
    iget-object p1, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget p1, p1, LFrame/CLOList;->nIndex:I

    if-ge v0, p1, :cond_11

    .line 328
    iget-object p1, p0, LApplication/CRunFrame;->LOList:LFrame/CLOList;

    iget-object p1, p1, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object p1, p1, v0

    .line 329
    iget-short v1, p1, LFrame/CLO;->loType:S

    const/4 v2, 0x2

    if-lt v1, v2, :cond_10

    .line 331
    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-short p1, p1, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v1, p1}, LOI/COIList;->setOICurrent(I)V

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_11
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x3344
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public loadHeader()V
    .locals 1

    .line 389
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leWidth:I

    .line 390
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leHeight:I

    .line 391
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leBackground:I

    .line 392
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leFlags:I

    return-void
.end method

.method public loadLayerEffects()V
    .locals 3

    const/4 v0, 0x0

    .line 378
    :goto_0
    iget v1, p0, LApplication/CRunFrame;->nLayers:I

    if-ge v0, v1, :cond_0

    .line 380
    iget-object v1, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v1, v0

    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    iput-short v2, v1, LFrame/CLayer;->effect:S

    .line 381
    iget-object v1, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v1, v0

    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    iput-short v2, v1, LFrame/CLayer;->effectParam:S

    .line 382
    iget-object v1, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->file:LServices/CFile;

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, LServices/CFile;->skipBytes(I)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public loadLayers()V
    .locals 3

    .line 363
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->nLayers:I

    .line 364
    new-array v0, v0, [LFrame/CLayer;

    iput-object v0, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    const/4 v0, 0x0

    .line 367
    :goto_0
    iget v1, p0, LApplication/CRunFrame;->nLayers:I

    if-ge v0, v1, :cond_0

    .line 369
    iget-object v1, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    new-instance v2, LFrame/CLayer;

    invoke-direct {v2}, LFrame/CLayer;-><init>()V

    aput-object v2, v1, v0

    .line 370
    iget-object v1, p0, LApplication/CRunFrame;->layers:[LFrame/CLayer;

    aget-object v1, v1, v0

    iget-object v2, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1, v2}, LFrame/CLayer;->load(LServices/CFile;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateSize()V
    .locals 2

    .line 352
    iget v0, p0, LApplication/CRunFrame;->leFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    .line 353
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    iput v0, p0, LApplication/CRunFrame;->leEditWinWidth:I

    .line 354
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    iput v0, p0, LApplication/CRunFrame;->leEditWinHeight:I

    goto :goto_0

    .line 356
    :cond_0
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCxWin:I

    iget v1, p0, LApplication/CRunFrame;->leWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leEditWinWidth:I

    .line 357
    iget-object v0, p0, LApplication/CRunFrame;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaCyWin:I

    iget v1, p0, LApplication/CRunFrame;->leHeight:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, LApplication/CRunFrame;->leEditWinHeight:I

    :goto_0
    return-void
.end method
