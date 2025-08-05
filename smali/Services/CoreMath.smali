.class public LServices/CoreMath;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LServices/CoreMath$GradientColor;,
        LServices/CoreMath$ColorRGBA;,
        LServices/CoreMath$Mat3f;,
        LServices/CoreMath$Vec2i;,
        LServices/CoreMath$Vec2f;
    }
.end annotation


# static fields
.field public static final M_PI:D = 3.141592653589793

.field public static final Vec2fOne:LServices/CoreMath$Vec2f;

.field public static final Vec2fZero:LServices/CoreMath$Vec2f;

.field public static final Vec2iOne:LServices/CoreMath$Vec2i;

.field public static final Vec2iZero:LServices/CoreMath$Vec2i;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 139
    new-instance v0, LServices/CoreMath$Vec2f;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, LServices/CoreMath$Vec2f;-><init>(DD)V

    sput-object v0, LServices/CoreMath;->Vec2fZero:LServices/CoreMath$Vec2f;

    .line 140
    new-instance v0, LServices/CoreMath$Vec2f;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct {v0, v1, v2, v1, v2}, LServices/CoreMath$Vec2f;-><init>(DD)V

    sput-object v0, LServices/CoreMath;->Vec2fOne:LServices/CoreMath$Vec2f;

    .line 141
    new-instance v0, LServices/CoreMath$Vec2i;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, LServices/CoreMath$Vec2i;-><init>(II)V

    sput-object v0, LServices/CoreMath;->Vec2iZero:LServices/CoreMath$Vec2i;

    .line 142
    new-instance v0, LServices/CoreMath$Vec2i;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, LServices/CoreMath$Vec2i;-><init>(II)V

    sput-object v0, LServices/CoreMath;->Vec2iOne:LServices/CoreMath$Vec2i;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native Q_rsqrt(F)F
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation
.end method


# virtual methods
.method public degreesToRadians(D)D
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "degrees"
        }
    .end annotation

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    mul-double p1, p1, v0

    const-wide v0, 0x4066800000000000L    # 180.0

    div-double/2addr p1, v0

    return-wide p1
.end method

.method public radiansToDegrees(D)D
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "radians"
        }
    .end annotation

    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double p1, p1, v0

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p1, v0

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    const-wide v0, 0x4076800000000000L    # 360.0

    add-double/2addr p1, v0

    :cond_0
    return-wide p1
.end method
