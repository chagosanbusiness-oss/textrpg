.class public LBanks/CImageShape;
.super Ljava/lang/Object;
.source "CImageShape.java"


# instance fields
.field public count:I

.field public image:S

.field public xArray:[I

.field public yArray:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-short v0, p0, LBanks/CImageShape;->image:S

    .line 38
    iput v0, p0, LBanks/CImageShape;->count:I

    return-void
.end method

.method private PointOK(IIIILBanks/CPointTest;)Z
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
            "xNew",
            "yNew",
            "xOld",
            "yOld",
            "angle"
        }
    .end annotation

    sub-int/2addr p1, p3

    sub-int/2addr p2, p4

    .line 304
    iget p3, p5, LBanks/CPointTest;->angle:F

    int-to-double v0, p2

    int-to-double p1, p1

    .line 305
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    const-wide v0, 0x404ca5dc1a47a9e3L    # 57.2957795

    mul-double p1, p1, v0

    double-to-float p1, p1

    iput p1, p5, LBanks/CPointTest;->angle:F

    .line 306
    iget p1, p5, LBanks/CPointTest;->angle:F

    cmpl-float p1, p3, p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public CreateShape(LBanks/CImageBank;S)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bank",
            "img"
        }
    .end annotation

    move-object/from16 v6, p0

    .line 62
    invoke-virtual/range {p1 .. p2}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    .line 63
    invoke-virtual/range {v7 .. v13}, LBanks/CImage;->getMask(IIDD)LSprites/CMask;

    move-result-object v7

    move/from16 v0, p2

    .line 64
    iput-short v0, v6, LBanks/CImageShape;->image:S

    .line 65
    invoke-virtual {v7}, LSprites/CMask;->getWidth()I

    move-result v8

    .line 66
    invoke-virtual {v7}, LSprites/CMask;->getHeight()I

    move-result v9

    const/4 v10, 0x0

    .line 67
    iput v10, v6, LBanks/CImageShape;->count:I

    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 68
    iput-object v1, v6, LBanks/CImageShape;->xArray:[I

    new-array v0, v0, [I

    .line 69
    iput-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v11, v9, -0x1

    const/4 v12, -0x1

    move v0, v11

    const/4 v13, -0x1

    const/4 v14, 0x0

    :goto_0
    if-ltz v0, :cond_2

    add-int/lit8 v1, v8, -0x1

    :goto_1
    if-ltz v1, :cond_1

    .line 79
    invoke-virtual {v7, v1, v0}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_0

    if-le v1, v13, :cond_1

    move v14, v0

    move v13, v1

    goto :goto_2

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    if-ltz v13, :cond_32

    .line 92
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v13, v0, v1

    .line 93
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    aput v14, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 94
    iput v1, v6, LBanks/CImageShape;->count:I

    move v5, v14

    const/4 v0, 0x0

    const/4 v15, -0x1

    :goto_3
    if-ge v0, v9, :cond_5

    add-int/lit8 v1, v8, -0x1

    :goto_4
    if-ltz v1, :cond_4

    .line 101
    invoke-virtual {v7, v1, v0}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_3

    if-le v1, v15, :cond_4

    move v5, v0

    move v15, v1

    goto :goto_5

    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_4
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 112
    :cond_5
    new-instance v4, LBanks/CPointTest;

    invoke-direct {v4}, LBanks/CPointTest;-><init>()V

    const/high16 v0, 0x447a0000    # 1000.0f

    .line 113
    iput v0, v4, LBanks/CPointTest;->angle:F

    move-object/from16 v0, p0

    move v1, v15

    move v2, v5

    move v3, v13

    move-object/from16 v16, v4

    move v4, v14

    move v10, v5

    move-object/from16 v5, v16

    .line 115
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    .line 117
    :goto_6
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_7

    .line 119
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v15, :cond_6

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v10, :cond_6

    goto :goto_7

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_7
    :goto_7
    if-ne v0, v1, :cond_8

    .line 124
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    aput v15, v0, v1

    .line 125
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v10, v0, v1

    move v4, v10

    move v3, v15

    goto :goto_8

    :cond_8
    move v3, v13

    move v4, v14

    :goto_8
    add-int/lit8 v10, v8, -0x1

    const/16 v13, 0x2710

    move v0, v10

    const/16 v14, 0x2710

    :goto_9
    if-ltz v0, :cond_b

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v9, :cond_a

    .line 134
    invoke-virtual {v7, v0, v1}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_9

    if-ge v1, v14, :cond_a

    move v15, v0

    move v14, v1

    goto :goto_b

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_a
    :goto_b
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_b
    const/4 v0, 0x0

    .line 145
    :goto_c
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_d

    .line 147
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v15, :cond_c

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v14, :cond_c

    goto :goto_d

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_d
    :goto_d
    if-ne v0, v1, :cond_f

    move-object/from16 v0, p0

    move v1, v15

    move v2, v14

    move-object/from16 v5, v16

    .line 152
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 153
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 154
    :cond_e
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v15, v0, v1

    .line 155
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v14, v0, v1

    move v4, v14

    move v3, v15

    :cond_f
    const/4 v0, 0x0

    const/16 v14, 0x2710

    :goto_e
    if-ge v0, v8, :cond_12

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v9, :cond_11

    .line 162
    invoke-virtual {v7, v0, v1}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_10

    if-ge v1, v14, :cond_11

    move v15, v0

    move v14, v1

    goto :goto_10

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_11
    :goto_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_12
    const/4 v0, 0x0

    .line 173
    :goto_11
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_14

    .line 175
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v15, :cond_13

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v14, :cond_13

    goto :goto_12

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_14
    :goto_12
    if-ne v0, v1, :cond_16

    move-object/from16 v0, p0

    move v1, v15

    move v2, v14

    move-object/from16 v5, v16

    .line 180
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 181
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 182
    :cond_15
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v15, v0, v1

    .line 183
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v14, v0, v1

    move v4, v14

    move v3, v15

    :cond_16
    const/4 v0, 0x0

    const/16 v15, 0x2710

    :goto_13
    if-ge v0, v9, :cond_19

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v8, :cond_18

    .line 190
    invoke-virtual {v7, v1, v0}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_17

    if-ge v1, v15, :cond_18

    move v14, v0

    move v15, v1

    goto :goto_15

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_18
    :goto_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_19
    const/4 v0, 0x0

    .line 201
    :goto_16
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_1b

    .line 203
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v15, :cond_1a

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v14, :cond_1a

    goto :goto_17

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_1b
    :goto_17
    if-ne v0, v1, :cond_1d

    move-object/from16 v0, p0

    move v1, v15

    move v2, v14

    move-object/from16 v5, v16

    .line 208
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 209
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 210
    :cond_1c
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v15, v0, v1

    .line 211
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v14, v0, v1

    move v4, v14

    move v3, v15

    :cond_1d
    move v0, v11

    :goto_18
    if-ltz v0, :cond_20

    const/4 v1, 0x0

    :goto_19
    if-ge v1, v8, :cond_1f

    .line 218
    invoke-virtual {v7, v1, v0}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_1e

    if-ge v1, v13, :cond_1f

    move v14, v0

    move v13, v1

    goto :goto_1a

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_1f
    :goto_1a
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_20
    const/4 v0, 0x0

    .line 229
    :goto_1b
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_22

    .line 231
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v13, :cond_21

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v14, :cond_21

    goto :goto_1c

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_22
    :goto_1c
    if-ne v0, v1, :cond_24

    move-object/from16 v0, p0

    move v1, v13

    move v2, v14

    move-object/from16 v5, v16

    .line 236
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 237
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 238
    :cond_23
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v13, v0, v1

    .line 239
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v14, v0, v1

    move v3, v13

    move v4, v14

    :cond_24
    const/4 v0, 0x0

    const/4 v9, -0x1

    :goto_1d
    if-ge v0, v8, :cond_27

    move v1, v11

    :goto_1e
    if-ltz v1, :cond_26

    .line 246
    invoke-virtual {v7, v0, v1}, LSprites/CMask;->testPoint(II)Z

    move-result v2

    if-eqz v2, :cond_25

    if-le v1, v9, :cond_26

    move v13, v0

    move v9, v1

    goto :goto_1f

    :cond_25
    add-int/lit8 v1, v1, -0x1

    goto :goto_1e

    :cond_26
    :goto_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_27
    const/4 v0, 0x0

    .line 257
    :goto_20
    iget v1, v6, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_29

    .line 259
    iget-object v2, v6, LBanks/CImageShape;->xArray:[I

    aget v2, v2, v0

    if-ne v2, v13, :cond_28

    iget-object v2, v6, LBanks/CImageShape;->yArray:[I

    aget v2, v2, v0

    if-ne v2, v9, :cond_28

    goto :goto_21

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_29
    :goto_21
    if-ne v0, v1, :cond_2b

    move-object/from16 v0, p0

    move v1, v13

    move v2, v9

    move-object/from16 v5, v16

    .line 264
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 265
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 266
    :cond_2a
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v13, v0, v1

    .line 267
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v9, v0, v1

    move v4, v9

    move v3, v13

    :cond_2b
    :goto_22
    if-ltz v10, :cond_2e

    move v0, v11

    :goto_23
    if-ltz v0, :cond_2d

    .line 274
    invoke-virtual {v7, v10, v0}, LSprites/CMask;->testPoint(II)Z

    move-result v1

    if-eqz v1, :cond_2c

    if-le v0, v12, :cond_2d

    move v12, v0

    move v13, v10

    goto :goto_24

    :cond_2c
    add-int/lit8 v0, v0, -0x1

    goto :goto_23

    :cond_2d
    :goto_24
    add-int/lit8 v10, v10, -0x1

    goto :goto_22

    :cond_2e
    const/4 v10, 0x0

    .line 285
    :goto_25
    iget v0, v6, LBanks/CImageShape;->count:I

    if-ge v10, v0, :cond_30

    .line 287
    iget-object v1, v6, LBanks/CImageShape;->xArray:[I

    aget v1, v1, v10

    if-ne v1, v13, :cond_2f

    iget-object v1, v6, LBanks/CImageShape;->yArray:[I

    aget v1, v1, v10

    if-ne v1, v12, :cond_2f

    goto :goto_26

    :cond_2f
    add-int/lit8 v10, v10, 0x1

    goto :goto_25

    :cond_30
    :goto_26
    if-ne v10, v0, :cond_32

    move-object/from16 v0, p0

    move v1, v13

    move v2, v12

    move-object/from16 v5, v16

    .line 292
    invoke-direct/range {v0 .. v5}, LBanks/CImageShape;->PointOK(IIIILBanks/CPointTest;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 293
    iget v0, v6, LBanks/CImageShape;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v6, LBanks/CImageShape;->count:I

    .line 294
    :cond_31
    iget-object v0, v6, LBanks/CImageShape;->xArray:[I

    iget v1, v6, LBanks/CImageShape;->count:I

    aput v13, v0, v1

    .line 295
    iget-object v0, v6, LBanks/CImageShape;->yArray:[I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, LBanks/CImageShape;->count:I

    aput v12, v0, v1

    :cond_32
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, LBanks/CImageShape;->image:S

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LBanks/CImageShape;->count:I

    const/4 v1, 0x0

    .line 45
    iput-object v1, p0, LBanks/CImageShape;->xArray:[I

    .line 46
    iput-object v1, p0, LBanks/CImageShape;->yArray:[I

    if-eqz v0, :cond_0

    .line 50
    new-array v1, v0, [I

    iput-object v1, p0, LBanks/CImageShape;->xArray:[I

    .line 51
    new-array v0, v0, [I

    iput-object v0, p0, LBanks/CImageShape;->yArray:[I

    const/4 v0, 0x0

    .line 52
    :goto_0
    iget v1, p0, LBanks/CImageShape;->count:I

    if-ge v0, v1, :cond_0

    .line 54
    iget-object v1, p0, LBanks/CImageShape;->xArray:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    aput v2, v1, v0

    .line 55
    iget-object v1, p0, LBanks/CImageShape;->yArray:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
