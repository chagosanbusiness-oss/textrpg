.class public LServices/CoreMath$Mat3f;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CoreMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mat3f"
.end annotation


# instance fields
.field a:D

.field b:D

.field c:D

.field d:D

.field e:D

.field f:D

.field g:D

.field h:D

.field i:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static identity()LServices/CoreMath$Mat3f;
    .locals 5

    .line 151
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 153
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v3, 0x0

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->g:D

    .line 154
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->h:D

    .line 155
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static identityFlippedY()LServices/CoreMath$Mat3f;
    .locals 7

    .line 173
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 175
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v3, 0x0

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->g:D

    .line 176
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->b:D

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    iput-wide v5, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->h:D

    .line 177
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static maskspaceToMaskspace(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;DLServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;D)LServices/CoreMath$Mat3f;
    .locals 42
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
            "positionA",
            "hotspotA",
            "scaleA",
            "angleA",
            "positionB",
            "hotspotB",
            "scaleB",
            "angleB"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-wide/from16 v6, p3

    neg-double v6, v6

    const-wide v8, 0x3f91df46a0000000L    # 0.01745329238474369

    mul-double v6, v6, v8

    .line 416
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .line 417
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 418
    iget-wide v12, v2, LServices/CoreMath$Vec2f;->x:D

    .line 419
    iget-wide v14, v2, LServices/CoreMath$Vec2f;->y:D

    .line 420
    iget-wide v8, v0, LServices/CoreMath$Vec2f;->x:D

    move-wide/from16 v16, v8

    .line 421
    iget-wide v8, v0, LServices/CoreMath$Vec2f;->y:D

    move-wide/from16 v18, v8

    .line 422
    iget-wide v8, v1, LServices/CoreMath$Vec2f;->x:D

    .line 423
    iget-wide v0, v1, LServices/CoreMath$Vec2f;->y:D

    const-wide v20, 0x3f91df46a0000000L    # 0.01745329238474369

    mul-double v20, v20, p8

    move-wide/from16 p2, v8

    .line 426
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    .line 427
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v20

    move-wide/from16 p0, v0

    .line 428
    iget-wide v0, v5, LServices/CoreMath$Vec2f;->x:D

    move-wide/from16 v22, v14

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    div-double v0, v14, v0

    move-wide/from16 v24, v6

    .line 429
    iget-wide v5, v5, LServices/CoreMath$Vec2f;->y:D

    div-double v5, v14, v5

    .line 430
    iget-wide v14, v3, LServices/CoreMath$Vec2f;->x:D

    .line 431
    iget-wide v2, v3, LServices/CoreMath$Vec2f;->y:D

    move-wide/from16 v26, v5

    .line 432
    iget-wide v5, v4, LServices/CoreMath$Vec2f;->x:D

    move-wide/from16 p4, v2

    .line 433
    iget-wide v2, v4, LServices/CoreMath$Vec2f;->y:D

    .line 435
    new-instance v4, LServices/CoreMath$Mat3f;

    invoke-direct {v4}, LServices/CoreMath$Mat3f;-><init>()V

    mul-double v28, v10, v8

    mul-double v30, v28, v12

    mul-double v30, v30, v0

    mul-double v32, v24, v20

    mul-double v34, v32, v12

    mul-double v34, v34, v0

    move-wide/from16 p6, v2

    sub-double v2, v30, v34

    .line 437
    iput-wide v2, v4, LServices/CoreMath$Mat3f;->a:D

    neg-double v2, v10

    mul-double v2, v2, v20

    mul-double v2, v2, v0

    mul-double v2, v2, v22

    mul-double v30, v8, v24

    mul-double v34, v30, v0

    mul-double v34, v34, v22

    sub-double v2, v2, v34

    .line 438
    iput-wide v2, v4, LServices/CoreMath$Mat3f;->d:D

    move-wide/from16 v2, p0

    mul-double v34, v2, v20

    mul-double v34, v34, v0

    mul-double v34, v34, v22

    move-wide/from16 v36, p2

    mul-double v38, v8, v36

    mul-double v38, v38, v12

    mul-double v38, v38, v0

    sub-double v34, v34, v38

    mul-double v34, v34, v10

    mul-double v38, v2, v24

    mul-double v40, v38, v22

    add-double v40, v40, v16

    sub-double v40, v40, v14

    mul-double v40, v40, v8

    mul-double v40, v40, v0

    add-double v34, v34, v40

    mul-double v24, v24, v36

    mul-double v40, v24, v20

    mul-double v40, v40, v12

    mul-double v40, v40, v0

    add-double v34, v34, v40

    add-double v34, v34, v5

    move-wide/from16 v5, p4

    sub-double v40, v18, v5

    mul-double v40, v40, v20

    mul-double v40, v40, v0

    sub-double v0, v34, v40

    .line 439
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->g:D

    mul-double v0, v10, v20

    mul-double v0, v0, v12

    mul-double v0, v0, v26

    mul-double v30, v30, v12

    mul-double v30, v30, v26

    add-double v0, v0, v30

    .line 441
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->b:D

    mul-double v28, v28, v22

    mul-double v28, v28, v26

    mul-double v32, v32, v22

    mul-double v32, v32, v26

    sub-double v0, v28, v32

    .line 442
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->e:D

    neg-double v0, v8

    mul-double v0, v0, v2

    mul-double v0, v0, v22

    mul-double v0, v0, v26

    mul-double v2, v36, v20

    mul-double v2, v2, v12

    mul-double v2, v2, v26

    sub-double/2addr v0, v2

    mul-double v10, v10, v0

    mul-double v24, v24, v12

    sub-double v24, v24, v18

    add-double v24, v24, v5

    mul-double v8, v8, v24

    mul-double v8, v8, v26

    sub-double/2addr v10, v8

    mul-double v38, v38, v20

    mul-double v38, v38, v22

    mul-double v38, v38, v26

    add-double v10, v10, v38

    move-wide/from16 v0, p6

    add-double/2addr v10, v0

    mul-double v8, v16, v20

    mul-double v8, v8, v26

    add-double/2addr v10, v8

    mul-double v14, v14, v20

    mul-double v14, v14, v26

    sub-double/2addr v10, v14

    .line 443
    iput-wide v10, v4, LServices/CoreMath$Mat3f;->h:D

    const-wide/16 v0, 0x0

    .line 445
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->c:D

    .line 446
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 447
    iput-wide v0, v4, LServices/CoreMath$Mat3f;->i:D

    return-object v4
.end method

.method public static maskspaceToWorldspace(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;D)LServices/CoreMath$Mat3f;
    .locals 21
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "hotspot",
            "scale",
            "angle"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    neg-double v3, v3

    const-wide v5, 0x3f91df46a0000000L    # 0.01745329238474369

    mul-double v3, v3, v5

    .line 358
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    .line 359
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    .line 360
    iget-wide v7, v2, LServices/CoreMath$Vec2f;->x:D

    .line 361
    iget-wide v9, v2, LServices/CoreMath$Vec2f;->y:D

    .line 362
    iget-wide v11, v0, LServices/CoreMath$Vec2f;->x:D

    .line 363
    iget-wide v13, v0, LServices/CoreMath$Vec2f;->y:D

    move-wide/from16 p2, v13

    .line 364
    iget-wide v13, v1, LServices/CoreMath$Vec2f;->x:D

    .line 365
    iget-wide v0, v1, LServices/CoreMath$Vec2f;->y:D

    .line 367
    new-instance v2, LServices/CoreMath$Mat3f;

    invoke-direct {v2}, LServices/CoreMath$Mat3f;-><init>()V

    move-wide v15, v11

    mul-double v11, v5, v7

    .line 369
    iput-wide v11, v2, LServices/CoreMath$Mat3f;->a:D

    neg-double v11, v3

    mul-double v11, v11, v9

    .line 370
    iput-wide v11, v2, LServices/CoreMath$Mat3f;->d:D

    neg-double v11, v5

    mul-double v17, v11, v13

    mul-double v17, v17, v7

    mul-double v19, v0, v3

    mul-double v19, v19, v9

    add-double v17, v17, v19

    move-wide/from16 v19, v13

    add-double v13, v17, v15

    .line 371
    iput-wide v13, v2, LServices/CoreMath$Mat3f;->g:D

    mul-double v13, v3, v7

    .line 373
    iput-wide v13, v2, LServices/CoreMath$Mat3f;->b:D

    mul-double v5, v5, v9

    .line 374
    iput-wide v5, v2, LServices/CoreMath$Mat3f;->e:D

    mul-double v11, v11, v0

    mul-double v11, v11, v9

    mul-double v13, v19, v3

    mul-double v13, v13, v7

    sub-double/2addr v11, v13

    move-wide/from16 v0, p2

    add-double/2addr v11, v0

    .line 375
    iput-wide v11, v2, LServices/CoreMath$Mat3f;->h:D

    const-wide/16 v0, 0x0

    .line 377
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->c:D

    .line 378
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 379
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->i:D

    return-object v2
.end method

.method public static multiply(LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;)LServices/CoreMath$Mat3f;
    .locals 25
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 228
    new-instance v2, LServices/CoreMath$Mat3f;

    invoke-direct {v2}, LServices/CoreMath$Mat3f;-><init>()V

    .line 229
    iget-wide v3, v1, LServices/CoreMath$Mat3f;->a:D

    iget-wide v5, v0, LServices/CoreMath$Mat3f;->a:D

    mul-double v3, v3, v5

    iget-wide v5, v1, LServices/CoreMath$Mat3f;->d:D

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->b:D

    mul-double v9, v5, v7

    add-double/2addr v3, v9

    iget-wide v9, v1, LServices/CoreMath$Mat3f;->g:D

    iget-wide v11, v0, LServices/CoreMath$Mat3f;->c:D

    mul-double v13, v9, v11

    add-double/2addr v3, v13

    iput-wide v3, v2, LServices/CoreMath$Mat3f;->a:D

    .line 230
    iget-wide v3, v1, LServices/CoreMath$Mat3f;->b:D

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->a:D

    mul-double v3, v3, v13

    move-wide v15, v9

    iget-wide v9, v1, LServices/CoreMath$Mat3f;->e:D

    mul-double v7, v7, v9

    add-double/2addr v3, v7

    iget-wide v7, v1, LServices/CoreMath$Mat3f;->h:D

    mul-double v17, v7, v11

    add-double v3, v3, v17

    iput-wide v3, v2, LServices/CoreMath$Mat3f;->b:D

    .line 231
    iget-wide v3, v1, LServices/CoreMath$Mat3f;->c:D

    mul-double v3, v3, v13

    iget-wide v13, v1, LServices/CoreMath$Mat3f;->f:D

    move-wide/from16 v17, v7

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->b:D

    mul-double v7, v7, v13

    add-double/2addr v3, v7

    iget-wide v7, v1, LServices/CoreMath$Mat3f;->i:D

    mul-double v11, v11, v7

    add-double/2addr v3, v11

    iput-wide v3, v2, LServices/CoreMath$Mat3f;->c:D

    .line 232
    iget-wide v3, v1, LServices/CoreMath$Mat3f;->a:D

    iget-wide v11, v0, LServices/CoreMath$Mat3f;->d:D

    mul-double v11, v11, v3

    move-wide/from16 v19, v3

    iget-wide v3, v0, LServices/CoreMath$Mat3f;->e:D

    mul-double v5, v5, v3

    add-double/2addr v11, v5

    iget-wide v5, v0, LServices/CoreMath$Mat3f;->f:D

    mul-double v21, v15, v5

    add-double v11, v11, v21

    iput-wide v11, v2, LServices/CoreMath$Mat3f;->d:D

    .line 233
    iget-wide v11, v1, LServices/CoreMath$Mat3f;->b:D

    move-wide/from16 v21, v7

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->d:D

    mul-double v23, v11, v7

    mul-double v9, v9, v3

    add-double v23, v23, v9

    mul-double v3, v17, v5

    add-double v3, v23, v3

    iput-wide v3, v2, LServices/CoreMath$Mat3f;->e:D

    .line 234
    iget-wide v3, v1, LServices/CoreMath$Mat3f;->c:D

    mul-double v7, v7, v3

    iget-wide v9, v0, LServices/CoreMath$Mat3f;->e:D

    mul-double v13, v13, v9

    add-double/2addr v7, v13

    mul-double v5, v5, v21

    add-double/2addr v7, v5

    iput-wide v7, v2, LServices/CoreMath$Mat3f;->f:D

    .line 235
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->g:D

    mul-double v5, v5, v19

    iget-wide v7, v1, LServices/CoreMath$Mat3f;->d:D

    iget-wide v9, v0, LServices/CoreMath$Mat3f;->h:D

    mul-double v7, v7, v9

    add-double/2addr v5, v7

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->i:D

    mul-double v13, v15, v7

    add-double/2addr v5, v13

    iput-wide v5, v2, LServices/CoreMath$Mat3f;->g:D

    .line 236
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->g:D

    mul-double v11, v11, v5

    iget-wide v13, v1, LServices/CoreMath$Mat3f;->e:D

    mul-double v13, v13, v9

    add-double/2addr v11, v13

    mul-double v9, v17, v7

    add-double/2addr v11, v9

    iput-wide v11, v2, LServices/CoreMath$Mat3f;->h:D

    mul-double v3, v3, v5

    .line 237
    iget-wide v5, v1, LServices/CoreMath$Mat3f;->f:D

    iget-wide v0, v0, LServices/CoreMath$Mat3f;->h:D

    mul-double v5, v5, v0

    add-double/2addr v3, v5

    mul-double v7, v7, v21

    add-double/2addr v3, v7

    iput-wide v3, v2, LServices/CoreMath$Mat3f;->i:D

    return-object v2
.end method

.method public static multiply(LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;)LServices/CoreMath$Mat3f;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "c",
            "d"
        }
    .end annotation

    .line 243
    invoke-static {p0, p1}, LServices/CoreMath$Mat3f;->multiply(LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;)LServices/CoreMath$Mat3f;

    move-result-object p0

    .line 244
    invoke-static {p2, p3}, LServices/CoreMath$Mat3f;->multiply(LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;)LServices/CoreMath$Mat3f;

    move-result-object p1

    .line 245
    invoke-static {p0, p1}, LServices/CoreMath$Mat3f;->multiply(LServices/CoreMath$Mat3f;LServices/CoreMath$Mat3f;)LServices/CoreMath$Mat3f;

    move-result-object p0

    return-object p0
.end method

.method public static objectMatrix(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;)LServices/CoreMath$Mat3f;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "size",
            "center"
        }
    .end annotation

    .line 250
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    .line 252
    iget-wide v1, p1, LServices/CoreMath$Vec2f;->x:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v1, 0x0

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->g:D

    .line 253
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->b:D

    iget-wide v3, p1, LServices/CoreMath$Vec2f;->y:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->h:D

    .line 255
    iget-wide v1, p0, LServices/CoreMath$Vec2f;->x:D

    iget-wide v3, p2, LServices/CoreMath$Vec2f;->x:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->c:D

    .line 256
    iget-wide p0, p0, LServices/CoreMath$Vec2f;->y:D

    iget-wide v1, p2, LServices/CoreMath$Vec2f;->y:D

    sub-double/2addr p0, v1

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    .line 257
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static objectRotationMatrix(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;D)LServices/CoreMath$Mat3f;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "size",
            "scale",
            "center",
            "angle"
        }
    .end annotation

    neg-double p4, p4

    const-wide v0, 0x3f91df46a0000000L    # 0.01745329238474369

    mul-double p4, p4, v0

    .line 266
    invoke-static {p4, p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    .line 267
    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    .line 268
    iget-wide v2, p2, LServices/CoreMath$Vec2f;->x:D

    mul-double v2, v2, p4

    .line 269
    iget-wide v4, p2, LServices/CoreMath$Vec2f;->y:D

    mul-double v4, v4, p4

    .line 270
    iget-wide p4, p2, LServices/CoreMath$Vec2f;->x:D

    mul-double p4, p4, v0

    .line 271
    iget-wide v6, p2, LServices/CoreMath$Vec2f;->y:D

    mul-double v6, v6, v0

    .line 273
    new-instance p2, LServices/CoreMath$Mat3f;

    invoke-direct {p2}, LServices/CoreMath$Mat3f;-><init>()V

    .line 275
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v2

    iput-wide v0, p2, LServices/CoreMath$Mat3f;->a:D

    .line 276
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, p4

    iput-wide v0, p2, LServices/CoreMath$Mat3f;->d:D

    const-wide/16 v0, 0x0

    .line 277
    iput-wide v0, p2, LServices/CoreMath$Mat3f;->g:D

    .line 279
    iget-wide v8, p1, LServices/CoreMath$Vec2f;->y:D

    neg-double v8, v8

    mul-double v8, v8, v6

    iput-wide v8, p2, LServices/CoreMath$Mat3f;->b:D

    .line 280
    iget-wide v8, p1, LServices/CoreMath$Vec2f;->y:D

    mul-double v8, v8, v4

    iput-wide v8, p2, LServices/CoreMath$Mat3f;->e:D

    .line 281
    iput-wide v0, p2, LServices/CoreMath$Mat3f;->h:D

    .line 283
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    iget-wide v8, p3, LServices/CoreMath$Vec2f;->x:D

    mul-double v8, v8, v2

    sub-double/2addr v0, v8

    iget-wide v2, p3, LServices/CoreMath$Vec2f;->y:D

    mul-double v2, v2, v6

    add-double/2addr v0, v2

    iput-wide v0, p2, LServices/CoreMath$Mat3f;->c:D

    .line 284
    iget-wide p0, p0, LServices/CoreMath$Vec2f;->y:D

    iget-wide v0, p3, LServices/CoreMath$Vec2f;->y:D

    mul-double v0, v0, v4

    sub-double/2addr p0, v0

    iget-wide v0, p3, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, p4

    sub-double/2addr p0, v0

    iput-wide p0, p2, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    .line 285
    iput-wide p0, p2, LServices/CoreMath$Mat3f;->i:D

    return-object p2
.end method

.method public static orthogonalProjectionMatrix(IIII)LServices/CoreMath$Mat3f;
    .locals 8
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
            "w",
            "h"
        }
    .end annotation

    int-to-double v0, p0

    add-int/2addr p0, p2

    int-to-double v2, p0

    int-to-double v4, p1

    add-int/2addr p1, p3

    int-to-double p0, p1

    .line 296
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double p2, v2, v0

    neg-double p2, p2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v0

    div-double/2addr p2, v2

    .line 297
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    add-double v0, v4, p0

    neg-double v0, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v4, p0

    div-double/2addr v0, v4

    .line 299
    new-instance p0, LServices/CoreMath$Mat3f;

    invoke-direct {p0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double v2, v6, v2

    .line 301
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v2, 0x0

    .line 302
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->d:D

    .line 303
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->g:D

    .line 305
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->b:D

    div-double/2addr v6, v4

    .line 306
    iput-wide v6, p0, LServices/CoreMath$Mat3f;->e:D

    .line 307
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->h:D

    .line 309
    iput-wide p2, p0, LServices/CoreMath$Mat3f;->c:D

    .line 310
    iput-wide v0, p0, LServices/CoreMath$Mat3f;->f:D

    .line 311
    iput-wide v2, p0, LServices/CoreMath$Mat3f;->i:D

    return-object p0
.end method

.method public static scaleMatrix(DD)LServices/CoreMath$Mat3f;
    .locals 1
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

    .line 217
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    .line 219
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 p0, 0x0

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->g:D

    .line 220
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide p2, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->h:D

    .line 221
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static scaleMatrix(DDD)LServices/CoreMath$Mat3f;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "z"
        }
    .end annotation

    .line 206
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    .line 208
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 p0, 0x0

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->g:D

    .line 209
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide p2, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->h:D

    .line 210
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide p0, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide p4, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static textureMatrix(DDDDDD)LServices/CoreMath$Mat3f;
    .locals 2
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
            "w",
            "h",
            "textureWidth",
            "textureHeight"
        }
    .end annotation

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    div-double p8, v0, p8

    div-double p10, v0, p10

    mul-double p0, p0, p8

    mul-double p2, p2, p10

    mul-double p4, p4, p8

    mul-double p6, p6, p10

    .line 326
    new-instance p8, LServices/CoreMath$Mat3f;

    invoke-direct {p8}, LServices/CoreMath$Mat3f;-><init>()V

    .line 328
    iput-wide p4, p8, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 p4, 0x0

    iput-wide p4, p8, LServices/CoreMath$Mat3f;->d:D

    iput-wide p4, p8, LServices/CoreMath$Mat3f;->g:D

    .line 329
    iput-wide p4, p8, LServices/CoreMath$Mat3f;->b:D

    iput-wide p6, p8, LServices/CoreMath$Mat3f;->e:D

    iput-wide p4, p8, LServices/CoreMath$Mat3f;->h:D

    .line 330
    iput-wide p0, p8, LServices/CoreMath$Mat3f;->c:D

    iput-wide p2, p8, LServices/CoreMath$Mat3f;->f:D

    iput-wide v0, p8, LServices/CoreMath$Mat3f;->i:D

    return-object p8
.end method

.method public static textureMatrixFlipped(DDDDDDD)LServices/CoreMath$Mat3f;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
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
            "w",
            "h",
            "o",
            "textureWidth",
            "textureHeight"
        }
    .end annotation

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    div-double p10, v0, p10

    div-double p12, v0, p12

    mul-double p0, p0, p10

    mul-double p2, p2, p12

    mul-double p4, p4, p10

    mul-double p6, p6, p12

    mul-double p8, p8, p12

    .line 346
    new-instance p10, LServices/CoreMath$Mat3f;

    invoke-direct {p10}, LServices/CoreMath$Mat3f;-><init>()V

    .line 348
    iput-wide p4, p10, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 p4, 0x0

    iput-wide p4, p10, LServices/CoreMath$Mat3f;->d:D

    iput-wide p4, p10, LServices/CoreMath$Mat3f;->g:D

    .line 349
    iput-wide p4, p10, LServices/CoreMath$Mat3f;->b:D

    neg-double p6, p6

    iput-wide p6, p10, LServices/CoreMath$Mat3f;->e:D

    iput-wide p4, p10, LServices/CoreMath$Mat3f;->h:D

    .line 350
    iput-wide p0, p10, LServices/CoreMath$Mat3f;->c:D

    sub-double/2addr p8, p2

    iput-wide p8, p10, LServices/CoreMath$Mat3f;->f:D

    iput-wide v0, p10, LServices/CoreMath$Mat3f;->i:D

    return-object p10
.end method

.method public static translationMatrix(DD)LServices/CoreMath$Mat3f;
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

    .line 184
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 186
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v3, 0x0

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->g:D

    .line 187
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->h:D

    .line 188
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide p2, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static translationMatrix(DDD)LServices/CoreMath$Mat3f;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "z"
        }
    .end annotation

    .line 195
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 197
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v3, 0x0

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->g:D

    .line 198
    iput-wide v3, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v3, v0, LServices/CoreMath$Mat3f;->h:D

    .line 199
    iput-wide p0, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide p2, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide p4, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method

.method public static worldspaceToMaskspace(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;D)LServices/CoreMath$Mat3f;
    .locals 19
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "hotspot",
            "scale",
            "angle"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-wide v3, 0x3f91df46a0000000L    # 0.01745329238474369

    mul-double v3, v3, p3

    .line 387
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    .line 388
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    .line 389
    iget-wide v7, v2, LServices/CoreMath$Vec2f;->x:D

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    div-double v7, v9, v7

    .line 390
    iget-wide v11, v2, LServices/CoreMath$Vec2f;->y:D

    div-double v11, v9, v11

    .line 391
    iget-wide v13, v0, LServices/CoreMath$Vec2f;->x:D

    .line 392
    iget-wide v9, v0, LServices/CoreMath$Vec2f;->y:D

    move-wide v15, v11

    .line 393
    iget-wide v11, v1, LServices/CoreMath$Vec2f;->x:D

    .line 394
    iget-wide v0, v1, LServices/CoreMath$Vec2f;->y:D

    .line 396
    new-instance v2, LServices/CoreMath$Mat3f;

    invoke-direct {v2}, LServices/CoreMath$Mat3f;-><init>()V

    move-wide/from16 p0, v0

    mul-double v0, v5, v7

    .line 398
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->a:D

    neg-double v0, v3

    mul-double v0, v0, v7

    .line 399
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->d:D

    neg-double v0, v5

    mul-double v17, v0, v13

    mul-double v17, v17, v7

    add-double v17, v17, v11

    mul-double v11, v9, v3

    mul-double v11, v11, v7

    add-double v7, v17, v11

    .line 400
    iput-wide v7, v2, LServices/CoreMath$Mat3f;->g:D

    mul-double v11, v3, v15

    .line 402
    iput-wide v11, v2, LServices/CoreMath$Mat3f;->b:D

    mul-double v5, v5, v15

    .line 403
    iput-wide v5, v2, LServices/CoreMath$Mat3f;->e:D

    mul-double v0, v0, v9

    mul-double v0, v0, v15

    move-wide/from16 v5, p0

    add-double/2addr v0, v5

    mul-double v13, v13, v3

    mul-double v13, v13, v15

    sub-double/2addr v0, v13

    .line 404
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->h:D

    const-wide/16 v0, 0x0

    .line 406
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->c:D

    .line 407
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 408
    iput-wide v0, v2, LServices/CoreMath$Mat3f;->i:D

    return-object v2
.end method

.method public static zero()LServices/CoreMath$Mat3f;
    .locals 3

    .line 162
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    const-wide/16 v1, 0x0

    .line 164
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->g:D

    .line 165
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->b:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->h:D

    .line 166
    iput-wide v1, v0, LServices/CoreMath$Mat3f;->c:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->f:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method


# virtual methods
.method public determinant()D
    .locals 23

    move-object/from16 v0, p0

    .line 473
    iget-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    iget-wide v3, v0, LServices/CoreMath$Mat3f;->e:D

    mul-double v5, v1, v3

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->i:D

    mul-double v5, v5, v7

    iget-wide v9, v0, LServices/CoreMath$Mat3f;->b:D

    iget-wide v11, v0, LServices/CoreMath$Mat3f;->f:D

    mul-double v13, v9, v11

    move-wide v15, v1

    iget-wide v1, v0, LServices/CoreMath$Mat3f;->g:D

    mul-double v13, v13, v1

    add-double/2addr v5, v13

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->c:D

    move-wide/from16 v17, v11

    iget-wide v11, v0, LServices/CoreMath$Mat3f;->d:D

    mul-double v19, v13, v11

    move-wide/from16 v21, v7

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->h:D

    mul-double v19, v19, v7

    add-double v5, v5, v19

    mul-double v13, v13, v3

    mul-double v13, v13, v1

    sub-double/2addr v5, v13

    mul-double v9, v9, v11

    mul-double v9, v9, v21

    sub-double/2addr v5, v9

    mul-double v1, v15, v17

    mul-double v1, v1, v7

    sub-double/2addr v5, v1

    return-wide v5
.end method

.method public flippedTexCoord(ZZ)LServices/CoreMath$Mat3f;
    .locals 19
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "flipX",
            "flipY"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 494
    iget-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    .line 495
    iget-wide v3, v0, LServices/CoreMath$Mat3f;->e:D

    .line 497
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->c:D

    .line 498
    iget-wide v7, v0, LServices/CoreMath$Mat3f;->f:D

    const-wide/high16 v9, -0x4010000000000000L    # -1.0

    if-eqz p1, :cond_0

    move-wide v13, v9

    goto :goto_0

    :cond_0
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    :goto_0
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    :goto_1
    if-eqz p1, :cond_2

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_2
    const-wide/16 v17, 0x0

    :goto_2
    if-eqz p2, :cond_3

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    goto :goto_3

    :cond_3
    const-wide/16 v15, 0x0

    .line 506
    :goto_3
    new-instance v11, LServices/CoreMath$Mat3f;

    invoke-direct {v11}, LServices/CoreMath$Mat3f;-><init>()V

    mul-double v13, v13, v1

    .line 508
    iput-wide v13, v11, LServices/CoreMath$Mat3f;->a:D

    const-wide/16 v12, 0x0

    iput-wide v12, v11, LServices/CoreMath$Mat3f;->d:D

    iput-wide v12, v11, LServices/CoreMath$Mat3f;->g:D

    .line 509
    iput-wide v12, v11, LServices/CoreMath$Mat3f;->b:D

    mul-double v9, v9, v3

    iput-wide v9, v11, LServices/CoreMath$Mat3f;->e:D

    iput-wide v12, v11, LServices/CoreMath$Mat3f;->h:D

    mul-double v17, v17, v1

    add-double v1, v17, v5

    .line 511
    iput-wide v1, v11, LServices/CoreMath$Mat3f;->c:D

    mul-double v15, v15, v3

    add-double v1, v15, v7

    .line 512
    iput-wide v1, v11, LServices/CoreMath$Mat3f;->f:D

    .line 513
    iput-wide v12, v11, LServices/CoreMath$Mat3f;->i:D

    return-object v11
.end method

.method public inverted()LServices/CoreMath$Mat3f;
    .locals 21

    move-object/from16 v0, p0

    .line 478
    invoke-virtual/range {p0 .. p0}, LServices/CoreMath$Mat3f;->determinant()D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    div-double/2addr v3, v1

    .line 479
    new-instance v1, LServices/CoreMath$Mat3f;

    invoke-direct {v1}, LServices/CoreMath$Mat3f;-><init>()V

    .line 480
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->e:D

    iget-wide v7, v0, LServices/CoreMath$Mat3f;->i:D

    mul-double v9, v5, v7

    iget-wide v11, v0, LServices/CoreMath$Mat3f;->f:D

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->h:D

    mul-double v15, v11, v13

    sub-double/2addr v9, v15

    mul-double v9, v9, v3

    iput-wide v9, v1, LServices/CoreMath$Mat3f;->a:D

    .line 481
    iget-wide v9, v0, LServices/CoreMath$Mat3f;->c:D

    mul-double v15, v9, v13

    move-wide/from16 v17, v13

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->b:D

    mul-double v13, v13, v7

    sub-double/2addr v15, v13

    mul-double v13, v3, v15

    iput-wide v13, v1, LServices/CoreMath$Mat3f;->b:D

    .line 482
    iget-wide v13, v0, LServices/CoreMath$Mat3f;->b:D

    mul-double v15, v13, v11

    mul-double v9, v9, v5

    sub-double/2addr v15, v9

    mul-double v5, v3, v15

    iput-wide v5, v1, LServices/CoreMath$Mat3f;->c:D

    .line 483
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->g:D

    mul-double v9, v11, v5

    move-wide v15, v13

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->d:D

    mul-double v13, v13, v7

    sub-double/2addr v9, v13

    mul-double v9, v9, v3

    iput-wide v9, v1, LServices/CoreMath$Mat3f;->d:D

    .line 484
    iget-wide v9, v0, LServices/CoreMath$Mat3f;->a:D

    mul-double v7, v7, v9

    iget-wide v13, v0, LServices/CoreMath$Mat3f;->c:D

    mul-double v19, v13, v5

    sub-double v7, v7, v19

    mul-double v7, v7, v3

    iput-wide v7, v1, LServices/CoreMath$Mat3f;->e:D

    .line 485
    iget-wide v7, v0, LServices/CoreMath$Mat3f;->d:D

    mul-double v13, v13, v7

    mul-double v11, v11, v9

    sub-double/2addr v13, v11

    mul-double v13, v13, v3

    iput-wide v13, v1, LServices/CoreMath$Mat3f;->f:D

    mul-double v13, v7, v17

    .line 486
    iget-wide v11, v0, LServices/CoreMath$Mat3f;->e:D

    mul-double v5, v5, v11

    sub-double/2addr v13, v5

    mul-double v13, v13, v3

    iput-wide v13, v1, LServices/CoreMath$Mat3f;->g:D

    .line 487
    iget-wide v5, v0, LServices/CoreMath$Mat3f;->g:D

    mul-double v5, v5, v15

    mul-double v13, v9, v17

    sub-double/2addr v5, v13

    mul-double v5, v5, v3

    iput-wide v5, v1, LServices/CoreMath$Mat3f;->h:D

    mul-double v9, v9, v11

    mul-double v13, v15, v7

    sub-double/2addr v9, v13

    mul-double v3, v3, v9

    .line 488
    iput-wide v3, v1, LServices/CoreMath$Mat3f;->i:D

    return-object v1
.end method

.method public transformPoint(LServices/CoreMath$Vec2f;)LServices/CoreMath$Vec2f;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 520
    new-instance v0, LServices/CoreMath$Vec2f;

    iget-wide v1, p0, LServices/CoreMath$Mat3f;->a:D

    iget-wide v3, p1, LServices/CoreMath$Vec2f;->x:D

    mul-double v1, v1, v3

    iget-wide v3, p0, LServices/CoreMath$Mat3f;->b:D

    iget-wide v5, p1, LServices/CoreMath$Vec2f;->y:D

    mul-double v3, v3, v5

    add-double/2addr v1, v3

    iget-wide v3, p0, LServices/CoreMath$Mat3f;->c:D

    add-double/2addr v1, v3

    iget-wide v3, p0, LServices/CoreMath$Mat3f;->d:D

    iget-wide v5, p1, LServices/CoreMath$Vec2f;->x:D

    mul-double v3, v3, v5

    iget-wide v5, p0, LServices/CoreMath$Mat3f;->e:D

    iget-wide v7, p1, LServices/CoreMath$Vec2f;->y:D

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    iget-wide v5, p0, LServices/CoreMath$Mat3f;->f:D

    add-double/2addr v3, v5

    invoke-direct {v0, v1, v2, v3, v4}, LServices/CoreMath$Vec2f;-><init>(DD)V

    return-object v0
.end method

.method public transpose()LServices/CoreMath$Mat3f;
    .locals 3

    .line 454
    new-instance v0, LServices/CoreMath$Mat3f;

    invoke-direct {v0}, LServices/CoreMath$Mat3f;-><init>()V

    .line 456
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->a:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->a:D

    .line 457
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->d:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->d:D

    .line 458
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->g:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->g:D

    .line 460
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->b:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->b:D

    .line 461
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->e:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->e:D

    .line 462
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->h:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->h:D

    .line 464
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->c:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->c:D

    .line 465
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->f:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->f:D

    .line 466
    iget-wide v1, p0, LServices/CoreMath$Mat3f;->i:D

    iput-wide v1, v0, LServices/CoreMath$Mat3f;->i:D

    return-object v0
.end method
