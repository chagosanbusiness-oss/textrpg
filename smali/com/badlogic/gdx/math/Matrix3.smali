.class public Lcom/badlogic/gdx/math/Matrix3;
.super Ljava/lang/Object;
.source "Matrix3.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final DEGREE_TO_RAD:F = 0.017453292f

.field public static final M00:I = 0x0

.field public static final M01:I = 0x3

.field public static final M02:I = 0x6

.field public static final M10:I = 0x1

.field public static final M11:I = 0x4

.field public static final M12:I = 0x7

.field public static final M20:I = 0x2

.field public static final M21:I = 0x5

.field public static final M22:I = 0x8

.field private static final serialVersionUID:J = 0x6dbd5498495b94acL


# instance fields
.field private tmp:[F

.field public val:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v1, v0, [F

    .line 38
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    new-array v0, v0, [F

    .line 39
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    .line 42
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix3;->idt()Lcom/badlogic/gdx/math/Matrix3;

    return-void
.end method

.method public constructor <init>(Lcom/badlogic/gdx/math/Matrix3;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "matrix"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v1, v0, [F

    .line 38
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    new-array v0, v0, [F

    .line 39
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    .line 46
    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix3;->set(Lcom/badlogic/gdx/math/Matrix3;)Lcom/badlogic/gdx/math/Matrix3;

    return-void
.end method

.method private static mul([F[F)V
    .locals 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mata",
            "matb"
        }
    .end annotation

    const/4 v0, 0x0

    .line 435
    aget v1, p0, v0

    aget v2, p1, v0

    mul-float v1, v1, v2

    const/4 v2, 0x3

    aget v3, p0, v2

    const/4 v4, 0x1

    aget v5, p1, v4

    mul-float v3, v3, v5

    add-float/2addr v1, v3

    const/4 v3, 0x6

    aget v5, p0, v3

    const/4 v6, 0x2

    aget v7, p1, v6

    mul-float v5, v5, v7

    add-float/2addr v1, v5

    .line 436
    aget v5, p0, v0

    aget v7, p1, v2

    mul-float v5, v5, v7

    aget v7, p0, v2

    const/4 v8, 0x4

    aget v9, p1, v8

    mul-float v7, v7, v9

    add-float/2addr v5, v7

    aget v7, p0, v3

    const/4 v9, 0x5

    aget v10, p1, v9

    mul-float v7, v7, v10

    add-float/2addr v5, v7

    .line 437
    aget v7, p0, v0

    aget v10, p1, v3

    mul-float v7, v7, v10

    aget v10, p0, v2

    const/4 v11, 0x7

    aget v12, p1, v11

    mul-float v10, v10, v12

    add-float/2addr v7, v10

    aget v10, p0, v3

    const/16 v12, 0x8

    aget v13, p1, v12

    mul-float v10, v10, v13

    add-float/2addr v7, v10

    .line 439
    aget v10, p0, v4

    aget v13, p1, v0

    mul-float v10, v10, v13

    aget v13, p0, v8

    aget v14, p1, v4

    mul-float v13, v13, v14

    add-float/2addr v10, v13

    aget v13, p0, v11

    aget v14, p1, v6

    mul-float v13, v13, v14

    add-float/2addr v10, v13

    .line 440
    aget v13, p0, v4

    aget v14, p1, v2

    mul-float v13, v13, v14

    aget v14, p0, v8

    aget v15, p1, v8

    mul-float v14, v14, v15

    add-float/2addr v13, v14

    aget v14, p0, v11

    aget v15, p1, v9

    mul-float v14, v14, v15

    add-float/2addr v13, v14

    .line 441
    aget v14, p0, v4

    aget v15, p1, v3

    mul-float v14, v14, v15

    aget v15, p0, v8

    aget v16, p1, v11

    mul-float v15, v15, v16

    add-float/2addr v14, v15

    aget v15, p0, v11

    aget v16, p1, v12

    mul-float v15, v15, v16

    add-float/2addr v14, v15

    .line 443
    aget v15, p0, v6

    aget v16, p1, v0

    mul-float v15, v15, v16

    aget v16, p0, v9

    aget v17, p1, v4

    mul-float v16, v16, v17

    add-float v15, v15, v16

    aget v16, p0, v12

    aget v17, p1, v6

    mul-float v16, v16, v17

    add-float v15, v15, v16

    .line 444
    aget v16, p0, v6

    aget v17, p1, v2

    mul-float v16, v16, v17

    aget v17, p0, v9

    aget v18, p1, v8

    mul-float v17, v17, v18

    add-float v16, v16, v17

    aget v17, p0, v12

    aget v18, p1, v9

    mul-float v17, v17, v18

    add-float v16, v16, v17

    .line 445
    aget v17, p0, v6

    aget v18, p1, v3

    mul-float v17, v17, v18

    aget v18, p0, v9

    aget v19, p1, v11

    mul-float v18, v18, v19

    add-float v17, v17, v18

    aget v18, p0, v12

    aget v19, p1, v12

    mul-float v18, v18, v19

    add-float v17, v17, v18

    .line 447
    aput v1, p0, v0

    .line 448
    aput v10, p0, v4

    .line 449
    aput v15, p0, v6

    .line 450
    aput v5, p0, v2

    .line 451
    aput v13, p0, v8

    .line 452
    aput v16, p0, v9

    .line 453
    aput v7, p0, v3

    .line 454
    aput v14, p0, v11

    .line 455
    aput v17, p0, v12

    return-void
.end method


# virtual methods
.method public det()F
    .locals 13

    .line 184
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x4

    aget v4, v0, v3

    mul-float v2, v2, v4

    const/16 v4, 0x8

    aget v5, v0, v4

    mul-float v2, v2, v5

    const/4 v5, 0x3

    aget v6, v0, v5

    const/4 v7, 0x7

    aget v8, v0, v7

    mul-float v6, v6, v8

    const/4 v8, 0x2

    aget v9, v0, v8

    mul-float v6, v6, v9

    add-float/2addr v2, v6

    const/4 v6, 0x6

    aget v9, v0, v6

    const/4 v10, 0x1

    aget v11, v0, v10

    mul-float v9, v9, v11

    const/4 v11, 0x5

    aget v12, v0, v11

    mul-float v9, v9, v12

    add-float/2addr v2, v9

    aget v1, v0, v1

    aget v7, v0, v7

    mul-float v1, v1, v7

    aget v7, v0, v11

    mul-float v1, v1, v7

    sub-float/2addr v2, v1

    aget v1, v0, v5

    aget v5, v0, v10

    mul-float v1, v1, v5

    aget v4, v0, v4

    mul-float v1, v1, v4

    sub-float/2addr v2, v1

    aget v1, v0, v6

    aget v3, v0, v3

    mul-float v1, v1, v3

    aget v0, v0, v8

    mul-float v1, v1, v0

    sub-float/2addr v2, v1

    return v2
.end method

.method public getValues()[F
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    return-object v0
.end method

.method public idt()Lcom/badlogic/gdx/math/Matrix3;
    .locals 4

    .line 52
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 53
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 54
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 55
    aput v3, v0, v1

    const/4 v1, 0x4

    .line 56
    aput v2, v0, v1

    const/4 v1, 0x5

    .line 57
    aput v3, v0, v1

    const/4 v1, 0x6

    .line 58
    aput v3, v0, v1

    const/4 v1, 0x7

    .line 59
    aput v3, v0, v1

    const/16 v1, 0x8

    .line 60
    aput v2, v0, v1

    return-object p0
.end method

.method public inv()Lcom/badlogic/gdx/math/Matrix3;
    .locals 15

    .line 192
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix3;->det()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    .line 197
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v3, 0x4

    aget v4, v2, v3

    const/16 v5, 0x8

    aget v6, v2, v5

    mul-float v4, v4, v6

    const/4 v6, 0x5

    aget v7, v2, v6

    const/4 v8, 0x7

    aget v9, v2, v8

    mul-float v7, v7, v9

    sub-float/2addr v4, v7

    const/4 v7, 0x0

    aput v4, v0, v7

    const/4 v4, 0x2

    .line 198
    aget v9, v2, v4

    aget v10, v2, v8

    mul-float v9, v9, v10

    const/4 v10, 0x1

    aget v11, v2, v10

    aget v12, v2, v5

    mul-float v11, v11, v12

    sub-float/2addr v9, v11

    aput v9, v0, v10

    .line 199
    aget v9, v2, v10

    aget v11, v2, v6

    mul-float v9, v9, v11

    aget v11, v2, v4

    aget v12, v2, v3

    mul-float v11, v11, v12

    sub-float/2addr v9, v11

    aput v9, v0, v4

    .line 200
    aget v9, v2, v6

    const/4 v11, 0x6

    aget v12, v2, v11

    mul-float v9, v9, v12

    const/4 v12, 0x3

    aget v13, v2, v12

    aget v14, v2, v5

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v12

    .line 201
    aget v9, v2, v7

    aget v13, v2, v5

    mul-float v9, v9, v13

    aget v13, v2, v4

    aget v14, v2, v11

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v3

    .line 202
    aget v9, v2, v4

    aget v13, v2, v12

    mul-float v9, v9, v13

    aget v13, v2, v7

    aget v14, v2, v6

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v6

    .line 203
    aget v9, v2, v12

    aget v13, v2, v8

    mul-float v9, v9, v13

    aget v13, v2, v3

    aget v14, v2, v11

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v11

    .line 204
    aget v9, v2, v10

    aget v13, v2, v11

    mul-float v9, v9, v13

    aget v13, v2, v7

    aget v14, v2, v8

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v8

    .line 205
    aget v9, v2, v7

    aget v13, v2, v3

    mul-float v9, v9, v13

    aget v13, v2, v10

    aget v14, v2, v12

    mul-float v13, v13, v14

    sub-float/2addr v9, v13

    aput v9, v0, v5

    .line 207
    aget v9, v0, v7

    mul-float v9, v9, v1

    aput v9, v2, v7

    .line 208
    aget v7, v0, v10

    mul-float v7, v7, v1

    aput v7, v2, v10

    .line 209
    aget v7, v0, v4

    mul-float v7, v7, v1

    aput v7, v2, v4

    .line 210
    aget v4, v0, v12

    mul-float v4, v4, v1

    aput v4, v2, v12

    .line 211
    aget v4, v0, v3

    mul-float v4, v4, v1

    aput v4, v2, v3

    .line 212
    aget v3, v0, v6

    mul-float v3, v3, v1

    aput v3, v2, v6

    .line 213
    aget v3, v0, v11

    mul-float v3, v3, v1

    aput v3, v2, v11

    .line 214
    aget v3, v0, v8

    mul-float v3, v3, v1

    aput v3, v2, v8

    .line 215
    aget v0, v0, v5

    mul-float v1, v1, v0

    aput v1, v2, v5

    return-object p0

    .line 193
    :cond_0
    new-instance v0, Lcom/badlogic/gdx/utils/GdxRuntimeException;

    const-string v1, "Can\'t invert a singular matrix"

    invoke-direct {v0, v1}, Lcom/badlogic/gdx/utils/GdxRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public mul(Lcom/badlogic/gdx/math/Matrix3;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 23
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 72
    iget-object v1, v0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x0

    aget v3, v1, v2

    move-object/from16 v4, p1

    iget-object v4, v4, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v5, v4, v2

    mul-float v3, v3, v5

    const/4 v5, 0x3

    aget v6, v1, v5

    const/4 v7, 0x1

    aget v8, v4, v7

    mul-float v6, v6, v8

    add-float/2addr v3, v6

    const/4 v6, 0x6

    aget v8, v1, v6

    const/4 v9, 0x2

    aget v10, v4, v9

    mul-float v8, v8, v10

    add-float/2addr v3, v8

    .line 73
    aget v8, v1, v2

    aget v10, v4, v5

    mul-float v8, v8, v10

    aget v10, v1, v5

    const/4 v11, 0x4

    aget v12, v4, v11

    mul-float v10, v10, v12

    add-float/2addr v8, v10

    aget v10, v1, v6

    const/4 v12, 0x5

    aget v13, v4, v12

    mul-float v10, v10, v13

    add-float/2addr v8, v10

    .line 74
    aget v10, v1, v2

    aget v13, v4, v6

    mul-float v10, v10, v13

    aget v13, v1, v5

    const/4 v14, 0x7

    aget v15, v4, v14

    mul-float v13, v13, v15

    add-float/2addr v10, v13

    aget v13, v1, v6

    const/16 v15, 0x8

    aget v16, v4, v15

    mul-float v13, v13, v16

    add-float/2addr v10, v13

    .line 76
    aget v13, v1, v7

    aget v16, v4, v2

    mul-float v13, v13, v16

    aget v16, v1, v11

    aget v17, v4, v7

    mul-float v16, v16, v17

    add-float v13, v13, v16

    aget v16, v1, v14

    aget v17, v4, v9

    mul-float v16, v16, v17

    add-float v13, v13, v16

    .line 77
    aget v16, v1, v7

    aget v17, v4, v5

    mul-float v16, v16, v17

    aget v17, v1, v11

    aget v18, v4, v11

    mul-float v17, v17, v18

    add-float v16, v16, v17

    aget v17, v1, v14

    aget v18, v4, v12

    mul-float v17, v17, v18

    add-float v16, v16, v17

    .line 78
    aget v17, v1, v7

    aget v18, v4, v6

    mul-float v17, v17, v18

    aget v18, v1, v11

    aget v19, v4, v14

    mul-float v18, v18, v19

    add-float v17, v17, v18

    aget v18, v1, v14

    aget v19, v4, v15

    mul-float v18, v18, v19

    add-float v17, v17, v18

    .line 80
    aget v18, v1, v9

    aget v19, v4, v2

    mul-float v18, v18, v19

    aget v19, v1, v12

    aget v20, v4, v7

    mul-float v19, v19, v20

    add-float v18, v18, v19

    aget v19, v1, v15

    aget v20, v4, v9

    mul-float v19, v19, v20

    add-float v18, v18, v19

    .line 81
    aget v19, v1, v9

    aget v20, v4, v5

    mul-float v19, v19, v20

    aget v20, v1, v12

    aget v21, v4, v11

    mul-float v20, v20, v21

    add-float v19, v19, v20

    aget v20, v1, v15

    aget v21, v4, v12

    mul-float v20, v20, v21

    add-float v19, v19, v20

    .line 82
    aget v20, v1, v9

    aget v21, v4, v6

    mul-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v4, v14

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v15

    aget v4, v4, v15

    mul-float v21, v21, v4

    add-float v20, v20, v21

    .line 84
    aput v3, v1, v2

    .line 85
    aput v13, v1, v7

    .line 86
    aput v18, v1, v9

    .line 87
    aput v8, v1, v5

    .line 88
    aput v16, v1, v11

    .line 89
    aput v19, v1, v12

    .line 90
    aput v10, v1, v6

    .line 91
    aput v17, v1, v14

    .line 92
    aput v20, v1, v15

    return-object v0
.end method

.method public rotate(F)Lcom/badlogic/gdx/math/Matrix3;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "degrees"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    const v1, 0x3c8efa35

    mul-float p1, p1, v1

    float-to-double v1, p1

    .line 320
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float p1, v3

    .line 321
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 323
    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 v3, 0x1

    .line 324
    aput v1, v2, v3

    const/4 v3, 0x2

    .line 325
    aput v0, v2, v3

    const/4 v3, 0x3

    neg-float v1, v1

    .line 327
    aput v1, v2, v3

    const/4 v1, 0x4

    .line 328
    aput p1, v2, v1

    const/4 p1, 0x5

    .line 329
    aput v0, v2, p1

    const/4 p1, 0x6

    .line 331
    aput v0, v2, p1

    const/4 p1, 0x7

    .line 332
    aput v0, v2, p1

    const/16 p1, 0x8

    const/high16 v0, 0x3f800000    # 1.0f

    .line 333
    aput v0, v2, p1

    .line 334
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    invoke-static {p1, v2}, Lcom/badlogic/gdx/math/Matrix3;->mul([F[F)V

    return-object p0
.end method

.method public scale(FF)Lcom/badlogic/gdx/math/Matrix3;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "scaleX",
            "scaleY"
        }
    .end annotation

    .line 344
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    const/4 v1, 0x0

    .line 345
    aput v1, v0, p1

    const/4 p1, 0x2

    .line 346
    aput v1, v0, p1

    const/4 p1, 0x3

    .line 347
    aput v1, v0, p1

    const/4 p1, 0x4

    .line 348
    aput p2, v0, p1

    const/4 p1, 0x5

    .line 349
    aput v1, v0, p1

    const/4 p1, 0x6

    .line 350
    aput v1, v0, p1

    const/4 p1, 0x7

    .line 351
    aput v1, v0, p1

    const/16 p1, 0x8

    const/high16 p2, 0x3f800000    # 1.0f

    .line 352
    aput p2, v0, p1

    .line 353
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    invoke-static {p1, v0}, Lcom/badlogic/gdx/math/Matrix3;->mul([F[F)V

    return-object p0
.end method

.method public scale(Lcom/badlogic/gdx/math/Vector2;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 362
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 363
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v1, 0x2

    .line 364
    aput v2, v0, v1

    const/4 v1, 0x3

    .line 365
    aput v2, v0, v1

    .line 366
    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    const/4 v1, 0x4

    aput p1, v0, v1

    .line 367
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v0, 0x5

    aput v2, p1, v0

    const/4 v0, 0x6

    .line 368
    aput v2, p1, v0

    const/4 v0, 0x7

    .line 369
    aput v2, p1, v0

    const/16 v0, 0x8

    const/high16 v1, 0x3f800000    # 1.0f

    .line 370
    aput v1, p1, v0

    .line 371
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    invoke-static {v0, p1}, Lcom/badlogic/gdx/math/Matrix3;->mul([F[F)V

    return-object p0
.end method

.method public scl(F)Lcom/badlogic/gdx/math/Matrix3;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 385
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    const/4 v1, 0x4

    .line 386
    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public scl(Lcom/badlogic/gdx/math/Vector2;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    mul-float v2, v2, v3

    aput v2, v0, v1

    .line 395
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x4

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    mul-float v2, v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public scl(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 403
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    mul-float v2, v2, v3

    aput v2, v0, v1

    .line 404
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x4

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    mul-float v2, v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public set(Lcom/badlogic/gdx/math/Matrix3;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mat"
        }
    .end annotation

    .line 224
    iget-object p1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method

.method public set(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mat"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 233
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 234
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    aput v1, v0, v2

    .line 235
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x4

    aget v1, v1, v2

    const/4 v3, 0x3

    aput v1, v0, v3

    .line 236
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v3, 0x5

    aget v1, v1, v3

    aput v1, v0, v2

    .line 237
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x6

    aget v1, v1, v2

    aput v1, v0, v3

    .line 238
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v3, 0x8

    aget v1, v1, v3

    aput v1, v0, v2

    .line 239
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v2, 0x9

    aget v1, v1, v2

    const/4 v2, 0x7

    aput v1, v0, v2

    .line 240
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget-object p1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xa

    aget p1, p1, v1

    aput p1, v0, v3

    return-object p0
.end method

.method public setToRotation(F)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "degrees"
        }
    .end annotation

    const v0, 0x3c8efa35

    mul-float p1, p1, v0

    float-to-double v0, p1

    .line 102
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p1, v2

    .line 103
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 105
    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v2, 0x1

    .line 106
    aput v0, v1, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 107
    aput v3, v1, v2

    neg-float v0, v0

    const/4 v2, 0x3

    .line 109
    aput v0, v1, v2

    const/4 v0, 0x4

    .line 110
    aput p1, v1, v0

    const/4 p1, 0x5

    .line 111
    aput v3, v1, p1

    const/4 p1, 0x6

    .line 113
    aput v3, v1, p1

    const/4 p1, 0x7

    .line 114
    aput v3, v1, p1

    const/16 p1, 0x8

    const/high16 v0, 0x3f800000    # 1.0f

    .line 115
    aput v0, v1, p1

    return-object p0
.end method

.method public setToScaling(FF)Lcom/badlogic/gdx/math/Matrix3;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "scaleX",
            "scaleY"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    const/4 v1, 0x0

    .line 166
    aput v1, v0, p1

    const/4 p1, 0x2

    .line 167
    aput v1, v0, p1

    const/4 p1, 0x3

    .line 168
    aput v1, v0, p1

    const/4 p1, 0x4

    .line 169
    aput p2, v0, p1

    const/4 p1, 0x5

    .line 170
    aput v1, v0, p1

    const/4 p1, 0x6

    .line 171
    aput v1, v0, p1

    const/4 p1, 0x7

    .line 172
    aput v1, v0, p1

    const/16 p1, 0x8

    const/high16 p2, 0x3f800000    # 1.0f

    .line 173
    aput p2, v0, p1

    return-object p0
.end method

.method public setToTranslation(FF)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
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

    .line 125
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 126
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 127
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 129
    aput v3, v0, v1

    const/4 v1, 0x4

    .line 130
    aput v2, v0, v1

    const/4 v1, 0x5

    .line 131
    aput v3, v0, v1

    const/4 v1, 0x6

    .line 133
    aput p1, v0, v1

    const/4 p1, 0x7

    .line 134
    aput p2, v0, p1

    const/16 p1, 0x8

    .line 135
    aput v2, v0, p1

    return-object p0
.end method

.method public setToTranslation(Lcom/badlogic/gdx/math/Vector2;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "translation"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 145
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 146
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 148
    aput v3, v0, v1

    const/4 v1, 0x4

    .line 149
    aput v2, v0, v1

    const/4 v1, 0x5

    .line 150
    aput v3, v0, v1

    .line 152
    iget v1, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    const/4 v3, 0x6

    aput v1, v0, v3

    .line 153
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    const/4 v1, 0x7

    aput p1, v0, v1

    .line 154
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/16 v0, 0x8

    aput v2, p1, v0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v3, 0x6

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "]\n["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v4, 0x7

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/16 v2, 0x8

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public translate(FF)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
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

    .line 278
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 279
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 280
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 282
    aput v3, v0, v1

    const/4 v1, 0x4

    .line 283
    aput v2, v0, v1

    const/4 v1, 0x5

    .line 284
    aput v3, v0, v1

    const/4 v1, 0x6

    .line 286
    aput p1, v0, v1

    const/4 p1, 0x7

    .line 287
    aput p2, v0, p1

    const/16 p1, 0x8

    .line 288
    aput v2, v0, p1

    .line 289
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    invoke-static {p1, v0}, Lcom/badlogic/gdx/math/Matrix3;->mul([F[F)V

    return-object p0
.end method

.method public translate(Lcom/badlogic/gdx/math/Vector2;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "translation"
        }
    .end annotation

    .line 298
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 299
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 300
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 302
    aput v3, v0, v1

    const/4 v1, 0x4

    .line 303
    aput v2, v0, v1

    const/4 v1, 0x5

    .line 304
    aput v3, v0, v1

    .line 306
    iget v1, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    const/4 v3, 0x6

    aput v1, v0, v3

    .line 307
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    const/4 v1, 0x7

    aput p1, v0, v1

    .line 308
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix3;->tmp:[F

    const/16 v0, 0x8

    aput v2, p1, v0

    .line 309
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    invoke-static {v0, p1}, Lcom/badlogic/gdx/math/Matrix3;->mul([F[F)V

    return-object p0
.end method

.method public transpose()Lcom/badlogic/gdx/math/Matrix3;
    .locals 13

    .line 412
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x1

    aget v2, v0, v1

    const/4 v3, 0x2

    .line 413
    aget v4, v0, v3

    const/4 v5, 0x3

    .line 414
    aget v6, v0, v5

    const/4 v7, 0x5

    .line 415
    aget v8, v0, v7

    const/4 v9, 0x6

    .line 416
    aget v10, v0, v9

    const/4 v11, 0x7

    .line 417
    aget v12, v0, v11

    .line 418
    aput v2, v0, v5

    .line 419
    aput v4, v0, v9

    .line 420
    aput v6, v0, v1

    .line 421
    aput v8, v0, v11

    .line 422
    aput v10, v0, v3

    .line 423
    aput v12, v0, v7

    return-object p0
.end method

.method public trn(FF)Lcom/badlogic/gdx/math/Matrix3;
    .locals 3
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

    .line 258
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x6

    aget v2, v0, v1

    add-float/2addr v2, p1

    aput v2, v0, v1

    const/4 p1, 0x7

    .line 259
    aget v1, v0, p1

    add-float/2addr v1, p2

    aput v1, v0, p1

    return-object p0
.end method

.method public trn(Lcom/badlogic/gdx/math/Vector2;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 248
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x6

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector2;->x:F

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 249
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x7

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector2;->y:F

    add-float/2addr v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public trn(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x6

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 268
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v1, 0x7

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    add-float/2addr v2, p1

    aput v2, v0, v1

    return-object p0
.end method
