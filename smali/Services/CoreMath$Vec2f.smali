.class public LServices/CoreMath$Vec2f;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CoreMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Vec2f"
.end annotation


# instance fields
.field public x:D

.field public y:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0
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

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-wide p1, p0, LServices/CoreMath$Vec2f;->x:D

    .line 35
    iput-wide p3, p0, LServices/CoreMath$Vec2f;->y:D

    return-void
.end method

.method public constructor <init>(LServices/CoreMath$Vec2f;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhs"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    .line 41
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->y:D

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->y:D

    return-void
.end method

.method public static distanceBetweenPositions(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;)D
    .locals 4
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

    .line 46
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    iget-wide v2, p0, LServices/CoreMath$Vec2f;->x:D

    sub-double/2addr v0, v2

    .line 47
    iget-wide v2, p1, LServices/CoreMath$Vec2f;->y:D

    iget-wide p0, p0, LServices/CoreMath$Vec2f;->y:D

    sub-double/2addr v2, p0

    mul-double v0, v0, v0

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    .line 48
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    return-wide p0
.end method

.method static interpolate(LServices/CoreMath$Vec2f;LServices/CoreMath$Vec2f;D)LServices/CoreMath$Vec2f;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "step"
        }
    .end annotation

    .line 53
    new-instance v0, LServices/CoreMath$Vec2f;

    iget-wide v1, p0, LServices/CoreMath$Vec2f;->x:D

    iget-wide v3, p1, LServices/CoreMath$Vec2f;->x:D

    sub-double/2addr v3, v1

    mul-double v3, v3, p2

    add-double/2addr v1, v3

    iget-wide v3, p0, LServices/CoreMath$Vec2f;->y:D

    iget-wide p0, p1, LServices/CoreMath$Vec2f;->y:D

    sub-double/2addr p0, v3

    mul-double p0, p0, p2

    add-double/2addr v3, p0

    invoke-direct {v0, v1, v2, v3, v4}, LServices/CoreMath$Vec2f;-><init>(DD)V

    return-object v0
.end method


# virtual methods
.method public distanceToPosition(LServices/CoreMath$Vec2f;)D
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "point"
        }
    .end annotation

    .line 59
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    iget-wide v2, p0, LServices/CoreMath$Vec2f;->x:D

    sub-double/2addr v0, v2

    .line 60
    iget-wide v2, p1, LServices/CoreMath$Vec2f;->y:D

    iget-wide v4, p0, LServices/CoreMath$Vec2f;->y:D

    sub-double/2addr v2, v4

    mul-double v0, v0, v0

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    .line 61
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public normaliseFast()V
    .locals 5

    .line 95
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v0

    iget-wide v2, p0, LServices/CoreMath$Vec2f;->y:D

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    double-to-float v0, v0

    invoke-static {v0}, LServices/CoreMath;->Q_rsqrt(F)F

    move-result v0

    float-to-double v0, v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 98
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    .line 99
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v2

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    .line 100
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->y:D

    mul-double v0, v0, v2

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->y:D

    goto :goto_0

    .line 104
    :cond_0
    iput-wide v2, p0, LServices/CoreMath$Vec2f;->x:D

    .line 105
    iput-wide v2, p0, LServices/CoreMath$Vec2f;->y:D

    :goto_0
    return-void
.end method

.method public normalize()V
    .locals 5

    .line 66
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v0

    iget-wide v2, p0, LServices/CoreMath$Vec2f;->y:D

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    .line 70
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v2

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    .line 71
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->y:D

    mul-double v0, v0, v2

    iput-wide v0, p0, LServices/CoreMath$Vec2f;->y:D

    goto :goto_0

    .line 75
    :cond_0
    iput-wide v2, p0, LServices/CoreMath$Vec2f;->x:D

    .line 76
    iput-wide v2, p0, LServices/CoreMath$Vec2f;->y:D

    :goto_0
    return-void
.end method

.method public normalized()LServices/CoreMath$Vec2f;
    .locals 7

    .line 82
    iget-wide v0, p0, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v0

    iget-wide v2, p0, LServices/CoreMath$Vec2f;->y:D

    mul-double v2, v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    .line 85
    new-instance v2, LServices/CoreMath$Vec2f;

    iget-wide v3, p0, LServices/CoreMath$Vec2f;->x:D

    iget-wide v5, p0, LServices/CoreMath$Vec2f;->y:D

    invoke-direct {v2, v3, v4, v5, v6}, LServices/CoreMath$Vec2f;-><init>(DD)V

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    div-double/2addr v3, v0

    .line 87
    iget-wide v0, v2, LServices/CoreMath$Vec2f;->x:D

    mul-double v0, v0, v3

    iput-wide v0, v2, LServices/CoreMath$Vec2f;->x:D

    .line 88
    iget-wide v0, v2, LServices/CoreMath$Vec2f;->y:D

    mul-double v0, v0, v3

    iput-wide v0, v2, LServices/CoreMath$Vec2f;->y:D

    .line 90
    :cond_0
    new-instance v0, LServices/CoreMath$Vec2f;

    sget-object v1, LServices/CoreMath;->Vec2fZero:LServices/CoreMath$Vec2f;

    invoke-direct {v0, v1}, LServices/CoreMath$Vec2f;-><init>(LServices/CoreMath$Vec2f;)V

    return-object v0
.end method

.method public normalizedFast()LServices/CoreMath$Vec2f;
    .locals 1

    .line 111
    new-instance v0, LServices/CoreMath$Vec2f;

    invoke-direct {v0, p0}, LServices/CoreMath$Vec2f;-><init>(LServices/CoreMath$Vec2f;)V

    .line 112
    invoke-virtual {v0}, LServices/CoreMath$Vec2f;->normaliseFast()V

    return-object v0
.end method
