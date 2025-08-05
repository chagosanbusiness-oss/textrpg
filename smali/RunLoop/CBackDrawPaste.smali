.class public LRunLoop/CBackDrawPaste;
.super LRunLoop/CBackDraw;
.source "CBackDrawPaste.java"


# instance fields
.field public effectShader:I

.field public img:S

.field public inkEffect:I

.field public inkEffectParam:I

.field public typeObst:S

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LRunLoop/CBackDraw;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 45
    iget-object v1, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v2, v0, LRunLoop/CBackDrawPaste;->img:S

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v1

    .line 47
    iget v2, v0, LRunLoop/CBackDrawPaste;->x:I

    iget v3, v7, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v3

    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {v1}, LBanks/CImage;->getXSpot()I

    move-result v3

    sub-int v3, v2, v3

    .line 52
    invoke-virtual {v1}, LBanks/CImage;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    move v15, v2

    move v14, v3

    goto :goto_0

    :cond_0
    move v14, v2

    move v15, v14

    .line 54
    :goto_0
    iget v2, v0, LRunLoop/CBackDrawPaste;->y:I

    iget v3, v7, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v3

    if-eqz v1, :cond_1

    .line 58
    invoke-virtual {v1}, LBanks/CImage;->getYSpot()I

    move-result v3

    sub-int v3, v2, v3

    .line 59
    invoke-virtual {v1}, LBanks/CImage;->getHeight()I

    move-result v4

    add-int/2addr v2, v4

    move/from16 v16, v2

    move v13, v3

    goto :goto_1

    :cond_1
    move v13, v2

    move/from16 v16, v13

    :goto_1
    if-eqz v1, :cond_2

    .line 63
    invoke-virtual {v1}, LBanks/CImage;->getResampling()Z

    .line 66
    :cond_2
    iget-short v1, v0, LRunLoop/CBackDrawPaste;->typeObst:S

    if-eqz v1, :cond_8

    const/4 v2, 0x1

    if-eq v1, v2, :cond_6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4

    :cond_3
    move v8, v13

    goto/16 :goto_3

    :cond_4
    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v3, v14

    move v4, v13

    move v5, v15

    move/from16 v6, v16

    .line 99
    invoke-virtual/range {v1 .. v6}, LRunLoop/CRun;->y_Ladder_Add(IIIII)V

    .line 100
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_3

    .line 102
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v8, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v1, 0x0

    move v9, v14

    move v10, v13

    move v11, v15

    move/from16 v12, v16

    move v6, v13

    move v13, v1

    invoke-virtual/range {v8 .. v13}, LSprites/CColMask;->fillRectangle(IIIII)V

    goto :goto_2

    :cond_5
    move v6, v13

    .line 90
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_7

    .line 92
    iget-object v1, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v2, v0, LRunLoop/CBackDrawPaste;->img:S

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v15 .. v21}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v1

    .line 93
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v8, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v12, 0x3

    const/4 v13, 0x0

    move-object v9, v1

    move v10, v14

    move v11, v6

    invoke-virtual/range {v8 .. v13}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    .line 94
    iget-object v2, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v2, v2, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    invoke-virtual {v2, v1, v14, v6}, LSprites/CColMask;->orPlatformMask(LSprites/CMask;II)V

    goto :goto_2

    :cond_6
    move v6, v13

    .line 81
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_7

    .line 83
    iget-object v1, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v2, v0, LRunLoop/CBackDrawPaste;->img:S

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v15 .. v21}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v9

    .line 84
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v8, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v12, 0x3

    const/4 v13, 0x3

    move v10, v14

    move v11, v6

    invoke-virtual/range {v8 .. v13}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    :cond_7
    :goto_2
    move v8, v6

    goto :goto_3

    :cond_8
    move v6, v13

    .line 71
    iget-object v1, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v2, v0, LRunLoop/CBackDrawPaste;->img:S

    invoke-virtual {v1, v2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v17 .. v23}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v9

    .line 72
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v1, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    if-eqz v1, :cond_9

    .line 74
    iget-object v1, v7, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iget-object v8, v1, LApplication/CRunFrame;->colMask:LSprites/CColMask;

    const/4 v12, 0x3

    const/4 v13, 0x0

    move v10, v14

    move v11, v6

    invoke-virtual/range {v8 .. v13}, LSprites/CColMask;->orMask(LSprites/CMask;IIII)V

    :cond_9
    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v3, v14

    move v4, v6

    move v5, v15

    move v8, v6

    move/from16 v6, v16

    .line 76
    invoke-virtual/range {v1 .. v6}, LRunLoop/CRun;->y_Ladder_Sub(IIIII)V

    .line 111
    :goto_3
    iget-object v4, v7, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-short v5, v0, LRunLoop/CBackDrawPaste;->img:S

    const/4 v1, 0x0

    iget v9, v0, LRunLoop/CBackDrawPaste;->inkEffect:I

    iget v10, v0, LRunLoop/CBackDrawPaste;->inkEffectParam:I

    iget v11, v0, LRunLoop/CBackDrawPaste;->effectShader:I

    move v6, v14

    move v7, v8

    move v8, v1

    invoke-virtual/range {v4 .. v11}, LSprites/CSpriteGen;->pasteSpriteEffect(SIIIIII)V

    return-void
.end method
