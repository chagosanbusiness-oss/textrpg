.class public Lcom/badlogic/gdx/math/Matrix4;
.super Ljava/lang/Object;
.source "Matrix4.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final M00:I = 0x0

.field public static final M01:I = 0x4

.field public static final M02:I = 0x8

.field public static final M03:I = 0xc

.field public static final M10:I = 0x1

.field public static final M11:I = 0x5

.field public static final M12:I = 0x9

.field public static final M13:I = 0xd

.field public static final M20:I = 0x2

.field public static final M21:I = 0x6

.field public static final M22:I = 0xa

.field public static final M23:I = 0xe

.field public static final M30:I = 0x3

.field public static final M31:I = 0x7

.field public static final M32:I = 0xb

.field public static final M33:I = 0xf

.field static final l_vex:Lcom/badlogic/gdx/math/Vector3;

.field static final l_vey:Lcom/badlogic/gdx/math/Vector3;

.field static final l_vez:Lcom/badlogic/gdx/math/Vector3;

.field static quat:Lcom/badlogic/gdx/math/Quaternion; = null

.field static final right:Lcom/badlogic/gdx/math/Vector3;

.field private static final serialVersionUID:J = -0x25b70d0e1a139be1L

.field static final tmpForward:Lcom/badlogic/gdx/math/Vector3;

.field static final tmpMat:Lcom/badlogic/gdx/math/Matrix4;

.field static final tmpUp:Lcom/badlogic/gdx/math/Vector3;

.field static final tmpVec:Lcom/badlogic/gdx/math/Vector3;


# instance fields
.field public final tmp:[F

.field public final val:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 565
    new-instance v0, Lcom/badlogic/gdx/math/Quaternion;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Quaternion;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    .line 651
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->l_vez:Lcom/badlogic/gdx/math/Vector3;

    .line 652
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->l_vex:Lcom/badlogic/gdx/math/Vector3;

    .line 653
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->l_vey:Lcom/badlogic/gdx/math/Vector3;

    .line 680
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpVec:Lcom/badlogic/gdx/math/Vector3;

    .line 681
    new-instance v0, Lcom/badlogic/gdx/math/Matrix4;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Matrix4;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpMat:Lcom/badlogic/gdx/math/Matrix4;

    .line 697
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->right:Lcom/badlogic/gdx/math/Vector3;

    .line 698
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpForward:Lcom/badlogic/gdx/math/Vector3;

    .line 699
    new-instance v0, Lcom/badlogic/gdx/math/Vector3;

    invoke-direct {v0}, Lcom/badlogic/gdx/math/Vector3;-><init>()V

    sput-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpUp:Lcom/badlogic/gdx/math/Vector3;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 48
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    new-array v0, v0, [F

    .line 49
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x5

    aput v2, v0, v1

    const/16 v1, 0xa

    aput v2, v0, v1

    const/16 v1, 0xf

    aput v2, v0, v1

    return-void
.end method

.method public constructor <init>(Lcom/badlogic/gdx/math/Matrix4;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "matrix"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 48
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    new-array v0, v0, [F

    .line 49
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    .line 63
    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Matrix4;

    return-void
.end method

.method public constructor <init>(Lcom/badlogic/gdx/math/Quaternion;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "quaternion"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 48
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    new-array v0, v0, [F

    .line 49
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    .line 77
    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    return-void
.end method

.method public constructor <init>(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Quaternion;Lcom/badlogic/gdx/math/Vector3;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "rotation",
            "scale"
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 48
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    new-array v0, v0, [F

    .line 49
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    .line 85
    invoke-virtual {p0, p1, p2, p3}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Quaternion;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;

    return-void
.end method

.method public constructor <init>([F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "values"
        }
    .end annotation

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    .line 48
    iput-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    new-array v0, v0, [F

    .line 49
    iput-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    .line 71
    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set([F)Lcom/badlogic/gdx/math/Matrix4;

    return-void
.end method

.method public static native det([F)F
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "values"
        }
    .end annotation
.end method

.method public static native inv([F)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "values"
        }
    .end annotation
.end method

.method public static native mul([F[F)V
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
.end method

.method public static native mulVec([F[F)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mat",
            "vec"
        }
    .end annotation
.end method

.method public static native mulVec([F[FIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mat",
            "vecs",
            "offset",
            "numVecs",
            "stride"
        }
    .end annotation
.end method

.method public static native prj([F[F)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mat",
            "vec"
        }
    .end annotation
.end method

.method public static native prj([F[FIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mat",
            "vecs",
            "offset",
            "numVecs",
            "stride"
        }
    .end annotation
.end method

.method public static native rot([F[F)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mat",
            "vec"
        }
    .end annotation
.end method

.method public static native rot([F[FIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mat",
            "vecs",
            "offset",
            "numVecs",
            "stride"
        }
    .end annotation
.end method


# virtual methods
.method public cpy()Lcom/badlogic/gdx/math/Matrix4;
    .locals 1

    .line 215
    new-instance v0, Lcom/badlogic/gdx/math/Matrix4;

    invoke-direct {v0, p0}, Lcom/badlogic/gdx/math/Matrix4;-><init>(Lcom/badlogic/gdx/math/Matrix4;)V

    return-object v0
.end method

.method public det()F
    .locals 18

    move-object/from16 v0, p0

    .line 375
    iget-object v1, v0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x3

    aget v3, v1, v2

    const/4 v4, 0x6

    aget v5, v1, v4

    mul-float v3, v3, v5

    const/16 v5, 0x9

    aget v6, v1, v5

    mul-float v3, v3, v6

    const/16 v6, 0xc

    aget v7, v1, v6

    mul-float v3, v3, v7

    const/4 v7, 0x2

    aget v8, v1, v7

    const/4 v9, 0x7

    aget v10, v1, v9

    mul-float v8, v8, v10

    aget v10, v1, v5

    mul-float v8, v8, v10

    aget v10, v1, v6

    mul-float v8, v8, v10

    sub-float/2addr v3, v8

    aget v8, v1, v2

    const/4 v10, 0x5

    aget v11, v1, v10

    mul-float v8, v8, v11

    const/16 v11, 0xa

    aget v12, v1, v11

    mul-float v8, v8, v12

    aget v12, v1, v6

    mul-float v8, v8, v12

    sub-float/2addr v3, v8

    const/4 v8, 0x1

    aget v12, v1, v8

    aget v13, v1, v9

    mul-float v12, v12, v13

    aget v13, v1, v11

    mul-float v12, v12, v13

    aget v13, v1, v6

    mul-float v12, v12, v13

    add-float/2addr v3, v12

    aget v12, v1, v7

    aget v13, v1, v10

    mul-float v12, v12, v13

    const/16 v13, 0xb

    aget v14, v1, v13

    mul-float v12, v12, v14

    aget v14, v1, v6

    mul-float v12, v12, v14

    add-float/2addr v3, v12

    aget v12, v1, v8

    aget v14, v1, v4

    mul-float v12, v12, v14

    aget v14, v1, v13

    mul-float v12, v12, v14

    aget v6, v1, v6

    mul-float v12, v12, v6

    sub-float/2addr v3, v12

    aget v6, v1, v2

    aget v12, v1, v4

    mul-float v6, v6, v12

    const/16 v12, 0x8

    aget v14, v1, v12

    mul-float v6, v6, v14

    const/16 v14, 0xd

    aget v15, v1, v14

    mul-float v6, v6, v15

    sub-float/2addr v3, v6

    aget v6, v1, v7

    aget v15, v1, v9

    mul-float v6, v6, v15

    aget v15, v1, v12

    mul-float v6, v6, v15

    aget v15, v1, v14

    mul-float v6, v6, v15

    add-float/2addr v3, v6

    aget v6, v1, v2

    const/4 v15, 0x4

    aget v16, v1, v15

    mul-float v6, v6, v16

    aget v16, v1, v11

    mul-float v6, v6, v16

    aget v16, v1, v14

    mul-float v6, v6, v16

    add-float/2addr v3, v6

    const/4 v6, 0x0

    aget v16, v1, v6

    aget v17, v1, v9

    mul-float v16, v16, v17

    aget v17, v1, v11

    mul-float v16, v16, v17

    aget v17, v1, v14

    mul-float v16, v16, v17

    sub-float v3, v3, v16

    aget v16, v1, v7

    aget v17, v1, v15

    mul-float v16, v16, v17

    aget v17, v1, v13

    mul-float v16, v16, v17

    aget v17, v1, v14

    mul-float v16, v16, v17

    sub-float v3, v3, v16

    aget v16, v1, v6

    aget v17, v1, v4

    mul-float v16, v16, v17

    aget v17, v1, v13

    mul-float v16, v16, v17

    aget v14, v1, v14

    mul-float v16, v16, v14

    add-float v3, v3, v16

    aget v14, v1, v2

    aget v16, v1, v10

    mul-float v14, v14, v16

    aget v16, v1, v12

    mul-float v14, v14, v16

    const/16 v16, 0xe

    aget v17, v1, v16

    mul-float v14, v14, v17

    add-float/2addr v3, v14

    aget v14, v1, v8

    aget v17, v1, v9

    mul-float v14, v14, v17

    aget v17, v1, v12

    mul-float v14, v14, v17

    aget v17, v1, v16

    mul-float v14, v14, v17

    sub-float/2addr v3, v14

    aget v2, v1, v2

    aget v14, v1, v15

    mul-float v2, v2, v14

    aget v14, v1, v5

    mul-float v2, v2, v14

    aget v14, v1, v16

    mul-float v2, v2, v14

    sub-float/2addr v3, v2

    aget v2, v1, v6

    aget v9, v1, v9

    mul-float v2, v2, v9

    aget v9, v1, v5

    mul-float v2, v2, v9

    aget v9, v1, v16

    mul-float v2, v2, v9

    add-float/2addr v3, v2

    aget v2, v1, v8

    aget v9, v1, v15

    mul-float v2, v2, v9

    aget v9, v1, v13

    mul-float v2, v2, v9

    aget v9, v1, v16

    mul-float v2, v2, v9

    add-float/2addr v3, v2

    aget v2, v1, v6

    aget v9, v1, v10

    mul-float v2, v2, v9

    aget v9, v1, v13

    mul-float v2, v2, v9

    aget v9, v1, v16

    mul-float v2, v2, v9

    sub-float/2addr v3, v2

    aget v2, v1, v7

    aget v9, v1, v10

    mul-float v2, v2, v9

    aget v9, v1, v12

    mul-float v2, v2, v9

    const/16 v9, 0xf

    aget v13, v1, v9

    mul-float v2, v2, v13

    sub-float/2addr v3, v2

    aget v2, v1, v8

    aget v13, v1, v4

    mul-float v2, v2, v13

    aget v12, v1, v12

    mul-float v2, v2, v12

    aget v12, v1, v9

    mul-float v2, v2, v12

    add-float/2addr v3, v2

    aget v2, v1, v7

    aget v7, v1, v15

    mul-float v2, v2, v7

    aget v7, v1, v5

    mul-float v2, v2, v7

    aget v7, v1, v9

    mul-float v2, v2, v7

    add-float/2addr v3, v2

    aget v2, v1, v6

    aget v4, v1, v4

    mul-float v2, v2, v4

    aget v4, v1, v5

    mul-float v2, v2, v4

    aget v4, v1, v9

    mul-float v2, v2, v4

    sub-float/2addr v3, v2

    aget v2, v1, v8

    aget v4, v1, v15

    mul-float v2, v2, v4

    aget v4, v1, v11

    mul-float v2, v2, v4

    aget v4, v1, v9

    mul-float v2, v2, v4

    sub-float/2addr v3, v2

    aget v2, v1, v6

    aget v4, v1, v10

    mul-float v2, v2, v4

    aget v4, v1, v11

    mul-float v2, v2, v4

    aget v1, v1, v9

    mul-float v2, v2, v1

    add-float/2addr v3, v2

    return v3
.end method

.method public getRotation(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Quaternion;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rotation"
        }
    .end annotation

    .line 777
    invoke-virtual {p1, p0}, Lcom/badlogic/gdx/math/Quaternion;->setFromMatrix(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    return-object p1
.end method

.method public getScale(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 781
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    aget v1, v0, v1

    mul-float v2, v2, v1

    const/4 v1, 0x4

    aget v3, v0, v1

    aget v1, v0, v1

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    const/16 v1, 0x8

    aget v3, v0, v1

    aget v0, v0, v1

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    float-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    .line 782
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x1

    aget v2, v0, v1

    aget v1, v0, v1

    mul-float v2, v2, v1

    const/4 v1, 0x5

    aget v3, v0, v1

    aget v1, v0, v1

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    const/16 v1, 0x9

    aget v3, v0, v1

    aget v0, v0, v1

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    float-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    .line 783
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x2

    aget v2, v0, v1

    aget v1, v0, v1

    mul-float v2, v2, v1

    const/4 v1, 0x6

    aget v3, v0, v1

    aget v1, v0, v1

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    const/16 v1, 0xa

    aget v3, v0, v1

    aget v0, v0, v1

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    float-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    return-object p1
.end method

.method public getTranslation(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 770
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    aget v0, v0, v1

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    .line 771
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xd

    aget v0, v0, v1

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    .line 772
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xe

    aget v0, v0, v1

    iput v0, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    return-object p1
.end method

.method public getValues()[F
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    return-object v0
.end method

.method public idt()Lcom/badlogic/gdx/math/Matrix4;
    .locals 4

    .line 287
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x4

    const/4 v3, 0x0

    .line 288
    aput v3, v0, v1

    const/16 v1, 0x8

    .line 289
    aput v3, v0, v1

    const/16 v1, 0xc

    .line 290
    aput v3, v0, v1

    const/4 v1, 0x1

    .line 291
    aput v3, v0, v1

    const/4 v1, 0x5

    .line 292
    aput v2, v0, v1

    const/16 v1, 0x9

    .line 293
    aput v3, v0, v1

    const/16 v1, 0xd

    .line 294
    aput v3, v0, v1

    const/4 v1, 0x2

    .line 295
    aput v3, v0, v1

    const/4 v1, 0x6

    .line 296
    aput v3, v0, v1

    const/16 v1, 0xa

    .line 297
    aput v2, v0, v1

    const/16 v1, 0xe

    .line 298
    aput v3, v0, v1

    const/4 v1, 0x3

    .line 299
    aput v3, v0, v1

    const/4 v1, 0x7

    .line 300
    aput v3, v0, v1

    const/16 v1, 0xb

    .line 301
    aput v3, v0, v1

    const/16 v1, 0xf

    .line 302
    aput v2, v0, v1

    return-object p0
.end method

.method public inv()Lcom/badlogic/gdx/math/Matrix4;
    .locals 23

    move-object/from16 v0, p0

    .line 311
    iget-object v1, v0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x3

    aget v3, v1, v2

    const/4 v4, 0x6

    aget v5, v1, v4

    mul-float v3, v3, v5

    const/16 v5, 0x9

    aget v6, v1, v5

    mul-float v3, v3, v6

    const/16 v6, 0xc

    aget v7, v1, v6

    mul-float v3, v3, v7

    const/4 v7, 0x2

    aget v8, v1, v7

    const/4 v9, 0x7

    aget v10, v1, v9

    mul-float v8, v8, v10

    aget v10, v1, v5

    mul-float v8, v8, v10

    aget v10, v1, v6

    mul-float v8, v8, v10

    sub-float/2addr v3, v8

    aget v8, v1, v2

    const/4 v10, 0x5

    aget v11, v1, v10

    mul-float v8, v8, v11

    const/16 v11, 0xa

    aget v12, v1, v11

    mul-float v8, v8, v12

    aget v12, v1, v6

    mul-float v8, v8, v12

    sub-float/2addr v3, v8

    const/4 v8, 0x1

    aget v12, v1, v8

    aget v13, v1, v9

    mul-float v12, v12, v13

    aget v13, v1, v11

    mul-float v12, v12, v13

    aget v13, v1, v6

    mul-float v12, v12, v13

    add-float/2addr v3, v12

    aget v12, v1, v7

    aget v13, v1, v10

    mul-float v12, v12, v13

    const/16 v13, 0xb

    aget v14, v1, v13

    mul-float v12, v12, v14

    aget v14, v1, v6

    mul-float v12, v12, v14

    add-float/2addr v3, v12

    aget v12, v1, v8

    aget v14, v1, v4

    mul-float v12, v12, v14

    aget v14, v1, v13

    mul-float v12, v12, v14

    aget v14, v1, v6

    mul-float v12, v12, v14

    sub-float/2addr v3, v12

    aget v12, v1, v2

    aget v14, v1, v4

    mul-float v12, v12, v14

    const/16 v14, 0x8

    aget v15, v1, v14

    mul-float v12, v12, v15

    const/16 v15, 0xd

    aget v16, v1, v15

    mul-float v12, v12, v16

    sub-float/2addr v3, v12

    aget v12, v1, v7

    aget v16, v1, v9

    mul-float v12, v12, v16

    aget v16, v1, v14

    mul-float v12, v12, v16

    aget v16, v1, v15

    mul-float v12, v12, v16

    add-float/2addr v3, v12

    aget v12, v1, v2

    const/16 v16, 0x4

    aget v17, v1, v16

    mul-float v12, v12, v17

    aget v17, v1, v11

    mul-float v12, v12, v17

    aget v17, v1, v15

    mul-float v12, v12, v17

    add-float/2addr v3, v12

    const/4 v12, 0x0

    aget v17, v1, v12

    aget v18, v1, v9

    mul-float v17, v17, v18

    aget v18, v1, v11

    mul-float v17, v17, v18

    aget v18, v1, v15

    mul-float v17, v17, v18

    sub-float v3, v3, v17

    aget v17, v1, v7

    aget v18, v1, v16

    mul-float v17, v17, v18

    aget v18, v1, v13

    mul-float v17, v17, v18

    aget v18, v1, v15

    mul-float v17, v17, v18

    sub-float v3, v3, v17

    aget v17, v1, v12

    aget v18, v1, v4

    mul-float v17, v17, v18

    aget v18, v1, v13

    mul-float v17, v17, v18

    aget v18, v1, v15

    mul-float v17, v17, v18

    add-float v3, v3, v17

    aget v17, v1, v2

    aget v18, v1, v10

    mul-float v17, v17, v18

    aget v18, v1, v14

    mul-float v17, v17, v18

    const/16 v18, 0xe

    aget v19, v1, v18

    mul-float v17, v17, v19

    add-float v3, v3, v17

    aget v17, v1, v8

    aget v19, v1, v9

    mul-float v17, v17, v19

    aget v19, v1, v14

    mul-float v17, v17, v19

    aget v19, v1, v18

    mul-float v17, v17, v19

    sub-float v3, v3, v17

    aget v17, v1, v2

    aget v19, v1, v16

    mul-float v17, v17, v19

    aget v19, v1, v5

    mul-float v17, v17, v19

    aget v19, v1, v18

    mul-float v17, v17, v19

    sub-float v3, v3, v17

    aget v17, v1, v12

    aget v19, v1, v9

    mul-float v17, v17, v19

    aget v19, v1, v5

    mul-float v17, v17, v19

    aget v19, v1, v18

    mul-float v17, v17, v19

    add-float v3, v3, v17

    aget v17, v1, v8

    aget v19, v1, v16

    mul-float v17, v17, v19

    aget v19, v1, v13

    mul-float v17, v17, v19

    aget v19, v1, v18

    mul-float v17, v17, v19

    add-float v3, v3, v17

    aget v17, v1, v12

    aget v19, v1, v10

    mul-float v17, v17, v19

    aget v19, v1, v13

    mul-float v17, v17, v19

    aget v19, v1, v18

    mul-float v17, v17, v19

    sub-float v3, v3, v17

    aget v17, v1, v7

    aget v19, v1, v10

    mul-float v17, v17, v19

    aget v19, v1, v14

    mul-float v17, v17, v19

    const/16 v19, 0xf

    aget v20, v1, v19

    mul-float v17, v17, v20

    sub-float v3, v3, v17

    aget v17, v1, v8

    aget v20, v1, v4

    mul-float v17, v17, v20

    aget v20, v1, v14

    mul-float v17, v17, v20

    aget v20, v1, v19

    mul-float v17, v17, v20

    add-float v3, v3, v17

    aget v17, v1, v7

    aget v20, v1, v16

    mul-float v17, v17, v20

    aget v20, v1, v5

    mul-float v17, v17, v20

    aget v20, v1, v19

    mul-float v17, v17, v20

    add-float v3, v3, v17

    aget v17, v1, v12

    aget v20, v1, v4

    mul-float v17, v17, v20

    aget v20, v1, v5

    mul-float v17, v17, v20

    aget v20, v1, v19

    mul-float v17, v17, v20

    sub-float v3, v3, v17

    aget v17, v1, v8

    aget v20, v1, v16

    mul-float v17, v17, v20

    aget v20, v1, v11

    mul-float v17, v17, v20

    aget v20, v1, v19

    mul-float v17, v17, v20

    sub-float v3, v3, v17

    aget v17, v1, v12

    aget v20, v1, v10

    mul-float v17, v17, v20

    aget v20, v1, v11

    mul-float v17, v17, v20

    aget v20, v1, v19

    mul-float v17, v17, v20

    add-float v3, v3, v17

    const/16 v17, 0x0

    cmpl-float v17, v3, v17

    if-eqz v17, :cond_0

    const/high16 v17, 0x3f800000    # 1.0f

    div-float v17, v17, v3

    .line 322
    iget-object v3, v0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    aget v20, v1, v5

    aget v21, v1, v18

    mul-float v20, v20, v21

    aget v21, v1, v9

    mul-float v20, v20, v21

    aget v21, v1, v15

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v15

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v10

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v5

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v10

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v12

    .line 324
    aget v20, v1, v6

    aget v21, v1, v11

    mul-float v20, v20, v21

    aget v21, v1, v9

    mul-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v16

    .line 326
    aget v20, v1, v14

    aget v21, v1, v15

    mul-float v20, v20, v21

    aget v21, v1, v9

    mul-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v14

    .line 328
    aget v20, v1, v6

    aget v21, v1, v5

    mul-float v20, v20, v21

    aget v21, v1, v4

    mul-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v4

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v6

    .line 330
    aget v20, v1, v15

    aget v21, v1, v11

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v5

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v15

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v5

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v8

    .line 332
    aget v20, v1, v14

    aget v21, v1, v18

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v10

    .line 334
    aget v20, v1, v6

    aget v21, v1, v5

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v5

    .line 336
    aget v20, v1, v14

    aget v21, v1, v15

    mul-float v20, v20, v21

    aget v21, v1, v7

    mul-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v7

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v15

    .line 338
    aget v20, v1, v10

    aget v21, v1, v18

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v15

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v15

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v10

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v7

    .line 340
    aget v20, v1, v6

    aget v21, v1, v4

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v18

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v4

    .line 342
    aget v20, v1, v16

    aget v21, v1, v15

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v19

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v11

    .line 344
    aget v20, v1, v6

    aget v21, v1, v10

    mul-float v20, v20, v21

    aget v21, v1, v7

    mul-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v7

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v6

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v4

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v15

    mul-float v21, v21, v22

    aget v22, v1, v4

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v18

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v18

    .line 346
    aget v20, v1, v5

    aget v21, v1, v4

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v10

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v5

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v10

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v8

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v2

    .line 348
    aget v20, v1, v16

    aget v21, v1, v11

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v11

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v7

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v4

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v9

    .line 350
    aget v20, v1, v14

    aget v21, v1, v10

    mul-float v20, v20, v21

    aget v21, v1, v2

    mul-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v2

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v9

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v13

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aput v20, v3, v13

    .line 352
    aget v20, v1, v16

    aget v21, v1, v5

    mul-float v20, v20, v21

    aget v21, v1, v7

    mul-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v7

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v14

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v4

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v5

    mul-float v21, v21, v22

    aget v22, v1, v4

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v16

    aget v22, v1, v8

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    sub-float v20, v20, v21

    aget v21, v1, v12

    aget v22, v1, v10

    mul-float v21, v21, v22

    aget v22, v1, v11

    mul-float v21, v21, v22

    add-float v20, v20, v21

    aput v20, v3, v19

    .line 354
    aget v20, v3, v12

    mul-float v20, v20, v17

    aput v20, v1, v12

    .line 355
    aget v12, v3, v16

    mul-float v12, v12, v17

    aput v12, v1, v16

    .line 356
    aget v12, v3, v14

    mul-float v12, v12, v17

    aput v12, v1, v14

    .line 357
    aget v12, v3, v6

    mul-float v12, v12, v17

    aput v12, v1, v6

    .line 358
    aget v6, v3, v8

    mul-float v6, v6, v17

    aput v6, v1, v8

    .line 359
    aget v6, v3, v10

    mul-float v6, v6, v17

    aput v6, v1, v10

    .line 360
    aget v6, v3, v5

    mul-float v6, v6, v17

    aput v6, v1, v5

    .line 361
    aget v5, v3, v15

    mul-float v5, v5, v17

    aput v5, v1, v15

    .line 362
    aget v5, v3, v7

    mul-float v5, v5, v17

    aput v5, v1, v7

    .line 363
    aget v5, v3, v4

    mul-float v5, v5, v17

    aput v5, v1, v4

    .line 364
    aget v4, v3, v11

    mul-float v4, v4, v17

    aput v4, v1, v11

    .line 365
    aget v4, v3, v18

    mul-float v4, v4, v17

    aput v4, v1, v18

    .line 366
    aget v4, v3, v2

    mul-float v4, v4, v17

    aput v4, v1, v2

    .line 367
    aget v2, v3, v9

    mul-float v2, v2, v17

    aput v2, v1, v9

    .line 368
    aget v2, v3, v13

    mul-float v2, v2, v17

    aput v2, v1, v13

    .line 369
    aget v2, v3, v19

    mul-float v2, v2, v17

    aput v2, v1, v19

    return-object v0

    .line 320
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "non-invertible matrix"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public lerp(Lcom/badlogic/gdx/math/Matrix4;F)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "matrix",
            "alpha"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    .line 722
    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    aget v2, v1, v0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p2

    mul-float v2, v2, v3

    iget-object v3, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    aget v3, v3, v0

    mul-float v3, v3, p2

    add-float/2addr v2, v3

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public mul(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "matrix"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object p1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    invoke-static {v0, p1}, Lcom/badlogic/gdx/math/Matrix4;->mul([F[F)V

    return-object p0
.end method

.method public rotate(FFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "axisX",
            "axisY",
            "axisZ",
            "degrees"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-nez v0, :cond_0

    return-object p0

    .line 1107
    :cond_0
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/badlogic/gdx/math/Quaternion;->setFromAxis(FFFF)Lcom/badlogic/gdx/math/Quaternion;

    .line 1108
    sget-object p1, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->rotate(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public rotate(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rotation"
        }
    .end annotation

    .line 1117
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    invoke-virtual {p1, v0}, Lcom/badlogic/gdx/math/Quaternion;->toMatrix([F)V

    .line 1118
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    invoke-static {p1, v0}, Lcom/badlogic/gdx/math/Matrix4;->mul([F[F)V

    return-object p0
.end method

.method public rotate(Lcom/badlogic/gdx/math/Vector3;F)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "axis",
            "degrees"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    return-object p0

    .line 1094
    :cond_0
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2}, Lcom/badlogic/gdx/math/Quaternion;->set(Lcom/badlogic/gdx/math/Vector3;F)Lcom/badlogic/gdx/math/Quaternion;

    .line 1095
    sget-object p1, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->rotate(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public rotate(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "v1",
            "v2"
        }
    .end annotation

    .line 1127
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2}, Lcom/badlogic/gdx/math/Quaternion;->setFromCross(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->rotate(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public scale(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "scaleX",
            "scaleY",
            "scaleZ"
        }
    .end annotation

    .line 1137
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x4

    const/4 v1, 0x0

    .line 1138
    aput v1, v0, p1

    const/16 p1, 0x8

    .line 1139
    aput v1, v0, p1

    const/16 p1, 0xc

    .line 1140
    aput v1, v0, p1

    const/4 p1, 0x1

    .line 1141
    aput v1, v0, p1

    const/4 p1, 0x5

    .line 1142
    aput p2, v0, p1

    const/16 p1, 0x9

    .line 1143
    aput v1, v0, p1

    const/16 p1, 0xd

    .line 1144
    aput v1, v0, p1

    const/4 p1, 0x2

    .line 1145
    aput v1, v0, p1

    const/4 p1, 0x6

    .line 1146
    aput v1, v0, p1

    const/16 p1, 0xa

    .line 1147
    aput p3, v0, p1

    const/16 p1, 0xe

    .line 1148
    aput v1, v0, p1

    const/4 p1, 0x3

    .line 1149
    aput v1, v0, p1

    const/4 p1, 0x7

    .line 1150
    aput v1, v0, p1

    const/16 p1, 0xb

    .line 1151
    aput v1, v0, p1

    const/16 p1, 0xf

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1152
    aput p2, v0, p1

    .line 1154
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    invoke-static {p1, v0}, Lcom/badlogic/gdx/math/Matrix4;->mul([F[F)V

    return-object p0
.end method

.method public scl(F)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 763
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 764
    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    const/16 v1, 0xa

    .line 765
    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public scl(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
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

    .line 756
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    mul-float v2, v2, p1

    aput v2, v0, v1

    const/4 p1, 0x5

    .line 757
    aget v1, v0, p1

    mul-float v1, v1, p2

    aput v1, v0, p1

    const/16 p1, 0xa

    .line 758
    aget p2, v0, p1

    mul-float p2, p2, p3

    aput p2, v0, p1

    return-object p0
.end method

.method public scl(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scale"
        }
    .end annotation

    .line 749
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    mul-float v2, v2, v3

    aput v2, v0, v1

    .line 750
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x5

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    mul-float v2, v2, v3

    aput v2, v0, v1

    .line 751
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xa

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    mul-float v2, v2, p1

    aput v2, v0, v1

    return-object p0
.end method

.method public set(FFFF)Lcom/badlogic/gdx/math/Matrix4;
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
            "z",
            "w"
        }
    .end annotation

    mul-float v0, p1, p1

    mul-float v1, p1, p2

    mul-float v2, p1, p3

    mul-float p1, p1, p4

    mul-float v3, p2, p2

    mul-float v4, p2, p3

    mul-float p2, p2, p4

    mul-float v5, p3, p3

    mul-float p3, p3, p4

    .line 133
    iget-object p4, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    add-float v6, v3, v5

    const/high16 v7, 0x40000000    # 2.0f

    mul-float v6, v6, v7

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v6, v8, v6

    const/4 v9, 0x0

    aput v6, p4, v9

    sub-float v6, v1, p3

    mul-float v6, v6, v7

    const/4 v9, 0x4

    .line 134
    aput v6, p4, v9

    add-float v6, v2, p2

    mul-float v6, v6, v7

    const/16 v9, 0x8

    .line 135
    aput v6, p4, v9

    const/16 v6, 0xc

    const/4 v9, 0x0

    .line 136
    aput v9, p4, v6

    add-float/2addr v1, p3

    mul-float v1, v1, v7

    const/4 p3, 0x1

    .line 137
    aput v1, p4, p3

    add-float/2addr v5, v0

    mul-float v5, v5, v7

    sub-float p3, v8, v5

    const/4 v1, 0x5

    .line 138
    aput p3, p4, v1

    sub-float p3, v4, p1

    mul-float p3, p3, v7

    const/16 v1, 0x9

    .line 139
    aput p3, p4, v1

    const/16 p3, 0xd

    .line 140
    aput v9, p4, p3

    sub-float/2addr v2, p2

    mul-float v2, v2, v7

    const/4 p2, 0x2

    .line 141
    aput v2, p4, p2

    add-float/2addr v4, p1

    mul-float v4, v4, v7

    const/4 p1, 0x6

    .line 142
    aput v4, p4, p1

    add-float/2addr v0, v3

    mul-float v0, v0, v7

    sub-float p1, v8, v0

    const/16 p2, 0xa

    .line 143
    aput p1, p4, p2

    const/16 p1, 0xe

    .line 144
    aput v9, p4, p1

    const/4 p1, 0x3

    .line 145
    aput v9, p4, p1

    const/4 p1, 0x7

    .line 146
    aput v9, p4, p1

    const/16 p1, 0xb

    .line 147
    aput v9, p4, p1

    const/16 p1, 0xf

    .line 148
    aput v8, p4, p1

    return-object p0
.end method

.method public set(Lcom/badlogic/gdx/math/Matrix3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mat"
        }
    .end annotation

    .line 729
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    .line 730
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    aput v1, v0, v2

    .line 731
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    aput v1, v0, v2

    .line 732
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput v2, v0, v1

    .line 733
    iget-object v3, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v1, v3, v1

    const/4 v3, 0x4

    aput v1, v0, v3

    .line 734
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v1, v1, v3

    const/4 v3, 0x5

    aput v1, v0, v3

    .line 735
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v1, v1, v3

    const/4 v3, 0x6

    aput v1, v0, v3

    .line 736
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x7

    aput v2, v0, v1

    const/16 v4, 0x8

    .line 737
    aput v2, v0, v4

    const/16 v5, 0x9

    .line 738
    aput v2, v0, v5

    const/16 v5, 0xa

    const/high16 v6, 0x3f800000    # 1.0f

    .line 739
    aput v6, v0, v5

    const/16 v5, 0xb

    .line 740
    aput v2, v0, v5

    .line 741
    iget-object v5, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v3, v5, v3

    const/16 v5, 0xc

    aput v3, v0, v5

    .line 742
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget-object v3, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget v1, v3, v1

    const/16 v3, 0xd

    aput v1, v0, v3

    .line 743
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xe

    aput v2, v0, v1

    .line 744
    iget-object p1, p1, Lcom/badlogic/gdx/math/Matrix3;->val:[F

    aget p1, p1, v4

    const/16 v1, 0xf

    aput p1, v0, v1

    return-object p0
.end method

.method public set(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "matrix"
        }
    .end annotation

    .line 93
    iget-object p1, p1, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set([F)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "quaternion"
        }
    .end annotation

    .line 112
    iget v0, p1, Lcom/badlogic/gdx/math/Quaternion;->x:F

    iget v1, p1, Lcom/badlogic/gdx/math/Quaternion;->y:F

    iget v2, p1, Lcom/badlogic/gdx/math/Quaternion;->z:F

    iget p1, p1, Lcom/badlogic/gdx/math/Quaternion;->w:F

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(FFFF)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Quaternion;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "orientation",
            "scale"
        }
    .end annotation

    .line 158
    iget v0, p2, Lcom/badlogic/gdx/math/Quaternion;->x:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    iget v2, p2, Lcom/badlogic/gdx/math/Quaternion;->y:F

    mul-float v2, v2, v1

    iget v3, p2, Lcom/badlogic/gdx/math/Quaternion;->z:F

    mul-float v3, v3, v1

    .line 159
    iget v1, p2, Lcom/badlogic/gdx/math/Quaternion;->w:F

    mul-float v1, v1, v0

    iget v4, p2, Lcom/badlogic/gdx/math/Quaternion;->w:F

    mul-float v4, v4, v2

    iget v5, p2, Lcom/badlogic/gdx/math/Quaternion;->w:F

    mul-float v5, v5, v3

    .line 160
    iget v6, p2, Lcom/badlogic/gdx/math/Quaternion;->x:F

    mul-float v6, v6, v0

    iget v0, p2, Lcom/badlogic/gdx/math/Quaternion;->x:F

    mul-float v0, v0, v2

    iget v7, p2, Lcom/badlogic/gdx/math/Quaternion;->x:F

    mul-float v7, v7, v3

    .line 161
    iget v8, p2, Lcom/badlogic/gdx/math/Quaternion;->y:F

    mul-float v8, v8, v2

    iget v2, p2, Lcom/badlogic/gdx/math/Quaternion;->y:F

    mul-float v2, v2, v3

    iget p2, p2, Lcom/badlogic/gdx/math/Quaternion;->z:F

    mul-float p2, p2, v3

    .line 163
    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v9, p3, Lcom/badlogic/gdx/math/Vector3;->x:F

    add-float v10, v8, p2

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float v10, v11, v10

    mul-float v9, v9, v10

    const/4 v10, 0x0

    aput v9, v3, v10

    .line 164
    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v9, p3, Lcom/badlogic/gdx/math/Vector3;->x:F

    sub-float v10, v0, v5

    mul-float v9, v9, v10

    const/4 v10, 0x4

    aput v9, v3, v10

    .line 165
    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v9, p3, Lcom/badlogic/gdx/math/Vector3;->x:F

    add-float v10, v7, v4

    mul-float v9, v9, v10

    const/16 v10, 0x8

    aput v9, v3, v10

    .line 166
    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v9, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/16 v10, 0xc

    aput v9, v3, v10

    .line 168
    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v9, p3, Lcom/badlogic/gdx/math/Vector3;->y:F

    add-float/2addr v0, v5

    mul-float v9, v9, v0

    const/4 v0, 0x1

    aput v9, v3, v0

    .line 169
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v3, p3, Lcom/badlogic/gdx/math/Vector3;->y:F

    add-float/2addr p2, v6

    sub-float p2, v11, p2

    mul-float v3, v3, p2

    const/4 p2, 0x5

    aput v3, v0, p2

    .line 170
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p3, Lcom/badlogic/gdx/math/Vector3;->y:F

    sub-float v3, v2, v1

    mul-float v0, v0, v3

    const/16 v3, 0x9

    aput v0, p2, v3

    .line 171
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/16 v3, 0xd

    aput v0, p2, v3

    .line 173
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p3, Lcom/badlogic/gdx/math/Vector3;->z:F

    sub-float/2addr v7, v4

    mul-float v0, v0, v7

    const/4 v3, 0x2

    aput v0, p2, v3

    .line 174
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p3, Lcom/badlogic/gdx/math/Vector3;->z:F

    add-float/2addr v2, v1

    mul-float v0, v0, v2

    const/4 v1, 0x6

    aput v0, p2, v1

    .line 175
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p3, p3, Lcom/badlogic/gdx/math/Vector3;->z:F

    add-float/2addr v6, v8

    sub-float v0, v11, v6

    mul-float p3, p3, v0

    const/16 v0, 0xa

    aput p3, p2, v0

    .line 176
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 p3, 0xe

    aput p1, p2, p3

    .line 178
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 p2, 0x3

    const/4 p3, 0x0

    aput p3, p1, p2

    const/4 p2, 0x7

    .line 179
    aput p3, p1, p2

    const/16 p2, 0xb

    .line 180
    aput p3, p1, p2

    const/16 p2, 0xf

    .line 181
    aput v11, p1, p2

    return-object p0
.end method

.method public set(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "xAxis",
            "yAxis",
            "zAxis",
            "pos"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 195
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 196
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0x8

    aput p1, v0, v1

    .line 197
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p2, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 198
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p2, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 199
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p2, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v0, 0x9

    aput p2, p1, v0

    .line 200
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p3, Lcom/badlogic/gdx/math/Vector3;->x:F

    neg-float p2, p2

    const/4 v0, 0x2

    aput p2, p1, v0

    .line 201
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p3, Lcom/badlogic/gdx/math/Vector3;->y:F

    neg-float p2, p2

    const/4 v0, 0x6

    aput p2, p1, v0

    .line 202
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p3, Lcom/badlogic/gdx/math/Vector3;->z:F

    neg-float p2, p2

    const/16 p3, 0xa

    aput p2, p1, p3

    .line 203
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p4, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/16 p3, 0xc

    aput p2, p1, p3

    .line 204
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p4, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/16 p3, 0xd

    aput p2, p1, p3

    .line 205
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p4, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 p3, 0xe

    aput p2, p1, p3

    .line 206
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 p2, 0x3

    const/4 p3, 0x0

    aput p3, p1, p2

    const/4 p2, 0x7

    .line 207
    aput p3, p1, p2

    const/16 p2, 0xb

    .line 208
    aput p3, p1, p2

    const/16 p2, 0xf

    const/high16 p3, 0x3f800000    # 1.0f

    .line 209
    aput p3, p1, p2

    return-object p0
.end method

.method public set([F)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "values"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method

.method public setFromEulerAngles(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "yaw",
            "pitch",
            "roll"
        }
    .end annotation

    .line 621
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2, p3}, Lcom/badlogic/gdx/math/Quaternion;->setEulerAngles(FFF)Lcom/badlogic/gdx/math/Quaternion;

    .line 622
    sget-object p1, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public setToLookAt(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "direction",
            "up"
        }
    .end annotation

    .line 662
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->l_vez:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {v0, p1}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 663
    sget-object v1, Lcom/badlogic/gdx/math/Matrix4;->l_vex:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {v1, p1}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 664
    invoke-virtual {v1, p2}, Lcom/badlogic/gdx/math/Vector3;->crs(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 665
    sget-object p1, Lcom/badlogic/gdx/math/Matrix4;->l_vey:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {p1, v1}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/badlogic/gdx/math/Vector3;->crs(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p2

    invoke-virtual {p2}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 666
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 667
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v2, v1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v3, 0x0

    aput v2, p2, v3

    .line 668
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v2, v1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v3, 0x4

    aput v2, p2, v3

    .line 669
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, v1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v2, 0x8

    aput v1, p2, v2

    .line 670
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v2, 0x1

    aput v1, p2, v2

    .line 671
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v2, 0x5

    aput v1, p2, v2

    .line 672
    iget-object p2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0x9

    aput p1, p2, v1

    .line 673
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, v0, Lcom/badlogic/gdx/math/Vector3;->x:F

    neg-float p2, p2

    const/4 v1, 0x2

    aput p2, p1, v1

    .line 674
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, v0, Lcom/badlogic/gdx/math/Vector3;->y:F

    neg-float p2, p2

    const/4 v1, 0x6

    aput p2, p1, v1

    .line 675
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, v0, Lcom/badlogic/gdx/math/Vector3;->z:F

    neg-float p2, p2

    const/16 v0, 0xa

    aput p2, p1, v0

    return-object p0
.end method

.method public setToLookAt(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "target",
            "up"
        }
    .end annotation

    .line 690
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpVec:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {v0, p2}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/badlogic/gdx/math/Vector3;->sub(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    .line 691
    invoke-virtual {p0, v0, p3}, Lcom/badlogic/gdx/math/Matrix4;->setToLookAt(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;

    .line 692
    sget-object p2, Lcom/badlogic/gdx/math/Matrix4;->tmpMat:Lcom/badlogic/gdx/math/Matrix4;

    invoke-virtual {p1}, Lcom/badlogic/gdx/math/Vector3;->tmp()Lcom/badlogic/gdx/math/Vector3;

    move-result-object p1

    const/high16 p3, -0x40800000    # -1.0f

    invoke-virtual {p1, p3}, Lcom/badlogic/gdx/math/Vector3;->scl(F)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/badlogic/gdx/math/Matrix4;->setToTranslation(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->mul(Lcom/badlogic/gdx/math/Matrix4;)Lcom/badlogic/gdx/math/Matrix4;

    return-object p0
.end method

.method public setToOrtho(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 6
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
            "left",
            "right",
            "bottom",
            "top",
            "near",
            "far"
        }
    .end annotation

    .line 458
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    sub-float v0, p2, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v2, v1, v0

    sub-float v3, p4, p3

    div-float/2addr v1, v3

    sub-float v4, p6, p5

    const/high16 v5, -0x40000000    # -2.0f

    div-float/2addr v5, v4

    add-float/2addr p2, p1

    neg-float p1, p2

    div-float/2addr p1, v0

    add-float/2addr p4, p3

    neg-float p2, p4

    div-float/2addr p2, v3

    add-float/2addr p6, p5

    neg-float p3, p6

    div-float/2addr p3, v4

    .line 467
    iget-object p4, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 p5, 0x0

    aput v2, p4, p5

    const/4 p5, 0x1

    const/4 p6, 0x0

    .line 468
    aput p6, p4, p5

    const/4 p5, 0x2

    .line 469
    aput p6, p4, p5

    const/4 p5, 0x3

    .line 470
    aput p6, p4, p5

    const/4 p5, 0x4

    .line 471
    aput p6, p4, p5

    const/4 p5, 0x5

    .line 472
    aput v1, p4, p5

    const/4 p5, 0x6

    .line 473
    aput p6, p4, p5

    const/4 p5, 0x7

    .line 474
    aput p6, p4, p5

    const/16 p5, 0x8

    .line 475
    aput p6, p4, p5

    const/16 p5, 0x9

    .line 476
    aput p6, p4, p5

    const/16 p5, 0xa

    .line 477
    aput v5, p4, p5

    const/16 p5, 0xb

    .line 478
    aput p6, p4, p5

    const/16 p5, 0xc

    .line 479
    aput p1, p4, p5

    const/16 p1, 0xd

    .line 480
    aput p2, p4, p1

    const/16 p1, 0xe

    .line 481
    aput p3, p4, p1

    const/16 p1, 0xf

    const/high16 p2, 0x3f800000    # 1.0f

    .line 482
    aput p2, p4, p1

    return-object p0
.end method

.method public setToOrtho2D(FFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 7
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
            "width",
            "height"
        }
    .end annotation

    add-float v2, p1, p3

    add-float v4, p2, p4

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v3, p2

    .line 427
    invoke-virtual/range {v0 .. v6}, Lcom/badlogic/gdx/math/Matrix4;->setToOrtho(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;

    return-object p0
.end method

.method public setToOrtho2D(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 7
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
            "width",
            "height",
            "near",
            "far"
        }
    .end annotation

    add-float v2, p1, p3

    add-float v4, p2, p4

    move-object v0, p0

    move v1, p1

    move v3, p2

    move v5, p5

    move v6, p6

    .line 442
    invoke-virtual/range {v0 .. v6}, Lcom/badlogic/gdx/math/Matrix4;->setToOrtho(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;

    return-object p0
.end method

.method public setToProjection(FFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "near",
            "far",
            "fov",
            "aspectRatio"
        }
    .end annotation

    .line 394
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    float-to-double v0, p3

    const-wide v2, 0x3f91df46a2529d39L    # 0.017453292519943295

    .line 395
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->tan(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    double-to-float p3, v2

    add-float v0, p2, p1

    sub-float v1, p1, p2

    div-float/2addr v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float p2, p2, v2

    mul-float p2, p2, p1

    div-float/2addr p2, v1

    .line 398
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    div-float p4, p3, p4

    const/4 v1, 0x0

    aput p4, p1, v1

    const/4 p4, 0x1

    const/4 v1, 0x0

    .line 399
    aput v1, p1, p4

    const/4 p4, 0x2

    .line 400
    aput v1, p1, p4

    const/4 p4, 0x3

    .line 401
    aput v1, p1, p4

    const/4 p4, 0x4

    .line 402
    aput v1, p1, p4

    const/4 p4, 0x5

    .line 403
    aput p3, p1, p4

    const/4 p3, 0x6

    .line 404
    aput v1, p1, p3

    const/4 p3, 0x7

    .line 405
    aput v1, p1, p3

    const/16 p3, 0x8

    .line 406
    aput v1, p1, p3

    const/16 p3, 0x9

    .line 407
    aput v1, p1, p3

    const/16 p3, 0xa

    .line 408
    aput v0, p1, p3

    const/16 p3, 0xb

    const/high16 p4, -0x40800000    # -1.0f

    .line 409
    aput p4, p1, p3

    const/16 p3, 0xc

    .line 410
    aput v1, p1, p3

    const/16 p3, 0xd

    .line 411
    aput v1, p1, p3

    const/16 p3, 0xe

    .line 412
    aput p2, p1, p3

    const/16 p2, 0xf

    .line 413
    aput v1, p1, p2

    return-object p0
.end method

.method public setToRotation(FFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "axisX",
            "axisY",
            "axisZ",
            "degrees"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-nez v0, :cond_0

    .line 589
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    return-object p0

    .line 592
    :cond_0
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/badlogic/gdx/math/Quaternion;->setFromAxis(FFFF)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public setToRotation(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "x1",
            "y1",
            "z1",
            "x2",
            "y2",
            "z2"
        }
    .end annotation

    .line 612
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/badlogic/gdx/math/Quaternion;->setFromCross(FFFFFF)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public setToRotation(Lcom/badlogic/gdx/math/Vector3;F)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "axis",
            "degrees"
        }
    .end annotation

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    .line 574
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    return-object p0

    .line 577
    :cond_0
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2}, Lcom/badlogic/gdx/math/Quaternion;->set(Lcom/badlogic/gdx/math/Vector3;F)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public setToRotation(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "v1",
            "v2"
        }
    .end annotation

    .line 600
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->quat:Lcom/badlogic/gdx/math/Quaternion;

    invoke-virtual {v0, p1, p2}, Lcom/badlogic/gdx/math/Quaternion;->setFromCross(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Quaternion;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Quaternion;)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public setToScaling(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 2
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

    .line 644
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 645
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x5

    .line 646
    aput p2, v0, p1

    const/16 p1, 0xa

    .line 647
    aput p3, v0, p1

    return-object p0
.end method

.method public setToScaling(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 630
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 631
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 632
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 633
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0xa

    aput p1, v0, v1

    return-object p0
.end method

.method public setToTranslation(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 2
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

    .line 519
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 520
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    aput p1, v0, v1

    const/16 p1, 0xd

    .line 521
    aput p2, v0, p1

    const/16 p1, 0xe

    .line 522
    aput p3, v0, p1

    return-object p0
.end method

.method public setToTranslation(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 504
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 505
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/16 v2, 0xc

    aput v1, v0, v2

    .line 506
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/16 v2, 0xd

    aput v1, v0, v2

    .line 507
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0xe

    aput p1, v0, v1

    return-object p0
.end method

.method public setToTranslationAndScaling(FFFFFF)Lcom/badlogic/gdx/math/Matrix4;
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
            "translationX",
            "translationY",
            "translationZ",
            "scalingX",
            "scalingY",
            "scalingZ"
        }
    .end annotation

    .line 555
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 556
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    aput p1, v0, v1

    const/16 p1, 0xd

    .line 557
    aput p2, v0, p1

    const/16 p1, 0xe

    .line 558
    aput p3, v0, p1

    const/4 p1, 0x0

    .line 559
    aput p4, v0, p1

    const/4 p1, 0x5

    .line 560
    aput p5, v0, p1

    const/16 p1, 0xa

    .line 561
    aput p6, v0, p1

    return-object p0
.end method

.method public setToTranslationAndScaling(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "translation",
            "scaling"
        }
    .end annotation

    .line 533
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->idt()Lcom/badlogic/gdx/math/Matrix4;

    .line 534
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/16 v2, 0xc

    aput v1, v0, v2

    .line 535
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/16 v2, 0xd

    aput v1, v0, v2

    .line 536
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0xe

    aput p1, v0, v1

    .line 537
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p2, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 538
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v0, p2, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 539
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p2, p2, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v0, 0xa

    aput p2, p1, v0

    return-object p0
.end method

.method public setToWorld(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "forward",
            "up"
        }
    .end annotation

    .line 702
    sget-object v0, Lcom/badlogic/gdx/math/Matrix4;->tmpForward:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {v0, p2}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p2

    invoke-virtual {p2}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 703
    sget-object p2, Lcom/badlogic/gdx/math/Matrix4;->right:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {p2, v0}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/badlogic/gdx/math/Vector3;->crs(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object p3

    invoke-virtual {p3}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 704
    sget-object p3, Lcom/badlogic/gdx/math/Matrix4;->tmpUp:Lcom/badlogic/gdx/math/Vector3;

    invoke-virtual {p3, p2}, Lcom/badlogic/gdx/math/Vector3;->set(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/badlogic/gdx/math/Vector3;->crs(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Vector3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/badlogic/gdx/math/Vector3;->nor()Lcom/badlogic/gdx/math/Vector3;

    .line 706
    invoke-virtual {p0, p2, p3, v0, p1}, Lcom/badlogic/gdx/math/Matrix4;->set(Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;

    return-object p0
.end method

.method public setTranslation(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    const/16 v2, 0xc

    aput v1, v0, v2

    .line 493
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    const/16 v2, 0xd

    aput v1, v0, v2

    .line 494
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    const/16 v1, 0xe

    aput p1, v0, v1

    return-object p0
.end method

.method public toNormalMatrix()Lcom/badlogic/gdx/math/Matrix4;
    .locals 3

    .line 789
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    const/4 v2, 0x0

    aput v2, v0, v1

    const/16 v1, 0xd

    .line 790
    aput v2, v0, v1

    const/16 v1, 0xe

    .line 791
    aput v2, v0, v1

    .line 792
    invoke-virtual {p0}, Lcom/badlogic/gdx/math/Matrix4;->inv()Lcom/badlogic/gdx/math/Matrix4;

    move-result-object v0

    invoke-virtual {v0}, Lcom/badlogic/gdx/math/Matrix4;->tra()Lcom/badlogic/gdx/math/Matrix4;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v3, 0x4

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v3, 0x8

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v3, 0xc

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "]\n["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v4, 0x5

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v4, 0x9

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v4, 0xd

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v4, 0x6

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v4, 0xa

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v4, 0xe

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v3, 0x7

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v3, 0xb

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v2, 0xf

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public tra()Lcom/badlogic/gdx/math/Matrix4;
    .locals 11

    .line 264
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    iget-object v1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/4 v2, 0x0

    aget v3, v1, v2

    aput v3, v0, v2

    const/4 v2, 0x1

    .line 265
    aget v3, v1, v2

    const/4 v4, 0x4

    aput v3, v0, v4

    const/4 v3, 0x2

    .line 266
    aget v5, v1, v3

    const/16 v6, 0x8

    aput v5, v0, v6

    const/4 v5, 0x3

    .line 267
    aget v7, v1, v5

    const/16 v8, 0xc

    aput v7, v0, v8

    .line 268
    aget v4, v1, v4

    aput v4, v0, v2

    const/4 v2, 0x5

    .line 269
    aget v4, v1, v2

    aput v4, v0, v2

    const/4 v2, 0x6

    .line 270
    aget v4, v1, v2

    const/16 v7, 0x9

    aput v4, v0, v7

    const/4 v4, 0x7

    .line 271
    aget v9, v1, v4

    const/16 v10, 0xd

    aput v9, v0, v10

    .line 272
    aget v6, v1, v6

    aput v6, v0, v3

    .line 273
    aget v3, v1, v7

    aput v3, v0, v2

    const/16 v2, 0xa

    .line 274
    aget v3, v1, v2

    aput v3, v0, v2

    const/16 v2, 0xb

    .line 275
    aget v3, v1, v2

    const/16 v6, 0xe

    aput v3, v0, v6

    .line 276
    aget v3, v1, v8

    aput v3, v0, v5

    .line 277
    aget v3, v1, v10

    aput v3, v0, v4

    .line 278
    aget v3, v1, v6

    aput v3, v0, v2

    const/16 v2, 0xf

    .line 279
    aget v1, v1, v2

    aput v1, v0, v2

    .line 280
    invoke-virtual {p0, v0}, Lcom/badlogic/gdx/math/Matrix4;->set([F)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object v0

    return-object v0
.end method

.method public translate(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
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

    .line 1065
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->tmp:[F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x4

    const/4 v3, 0x0

    .line 1066
    aput v3, v0, v1

    const/16 v1, 0x8

    .line 1067
    aput v3, v0, v1

    const/16 v1, 0xc

    .line 1068
    aput p1, v0, v1

    const/4 p1, 0x1

    .line 1069
    aput v3, v0, p1

    const/4 p1, 0x5

    .line 1070
    aput v2, v0, p1

    const/16 p1, 0x9

    .line 1071
    aput v3, v0, p1

    const/16 p1, 0xd

    .line 1072
    aput p2, v0, p1

    const/4 p1, 0x2

    .line 1073
    aput v3, v0, p1

    const/4 p1, 0x6

    .line 1074
    aput v3, v0, p1

    const/16 p1, 0xa

    .line 1075
    aput v2, v0, p1

    const/16 p1, 0xe

    .line 1076
    aput p3, v0, p1

    const/4 p1, 0x3

    .line 1077
    aput v3, v0, p1

    const/4 p1, 0x7

    .line 1078
    aput v3, v0, p1

    const/16 p1, 0xb

    .line 1079
    aput v3, v0, p1

    const/16 p1, 0xf

    .line 1080
    aput v2, v0, p1

    .line 1082
    iget-object p1, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    invoke-static {p1, v0}, Lcom/badlogic/gdx/math/Matrix4;->mul([F[F)V

    return-object p0
.end method

.method public translate(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "translation"
        }
    .end annotation

    .line 1055
    iget v0, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    iget v1, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    invoke-virtual {p0, v0, v1, p1}, Lcom/badlogic/gdx/math/Matrix4;->translate(FFF)Lcom/badlogic/gdx/math/Matrix4;

    move-result-object p1

    return-object p1
.end method

.method public trn(FFF)Lcom/badlogic/gdx/math/Matrix4;
    .locals 3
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

    .line 236
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    aget v2, v0, v1

    add-float/2addr v2, p1

    aput v2, v0, v1

    const/16 p1, 0xd

    .line 237
    aget v1, v0, p1

    add-float/2addr v1, p2

    aput v1, v0, p1

    const/16 p1, 0xe

    .line 238
    aget p2, v0, p1

    add-float/2addr p2, p3

    aput p2, v0, p1

    return-object p0
.end method

.method public trn(Lcom/badlogic/gdx/math/Vector3;)Lcom/badlogic/gdx/math/Matrix4;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vector"
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xc

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->x:F

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 224
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xd

    aget v2, v0, v1

    iget v3, p1, Lcom/badlogic/gdx/math/Vector3;->y:F

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 225
    iget-object v0, p0, Lcom/badlogic/gdx/math/Matrix4;->val:[F

    const/16 v1, 0xe

    aget v2, v0, v1

    iget p1, p1, Lcom/badlogic/gdx/math/Vector3;->z:F

    add-float/2addr v2, p1

    aput v2, v0, v1

    return-object p0
.end method
