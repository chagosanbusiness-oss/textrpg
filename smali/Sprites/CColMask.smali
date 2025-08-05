.class public LSprites/CColMask;
.super Ljava/lang/Object;
.source "CColMask.java"


# static fields
.field public static final CM_OBSTACLE:I = 0x1

.field public static final CM_PLATFORM:I = 0x2

.field public static final CM_TEST_OBSTACLE:S = 0x0s

.field public static final CM_TEST_PLATFORM:S = 0x1s

.field public static final COLMASK_XMARGIN:I = 0x40

.field public static final COLMASK_YMARGIN:I = 0x10

.field public static HEIGHT_PLATFORM:I = 0x6


# instance fields
.field public ptr:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native allocNative(IIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "xx1",
            "yy1",
            "xx2",
            "yy2",
            "flags"
        }
    .end annotation
.end method

.method public static create(IIIII)LSprites/CColMask;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "xx1",
            "yy1",
            "xx2",
            "yy2",
            "flags"
        }
    .end annotation

    .line 39
    new-instance v6, LSprites/CColMask;

    invoke-direct {v6}, LSprites/CColMask;-><init>()V

    move-object v0, v6

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    .line 40
    invoke-direct/range {v0 .. v5}, LSprites/CColMask;->allocNative(IIIII)V

    return-object v6
.end method

.method private native freeNative()V
.end method


# virtual methods
.method public destroy()V
    .locals 5

    .line 46
    iget-wide v0, p0, LSprites/CColMask;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 48
    invoke-direct {p0}, LSprites/CColMask;->freeNative()V

    .line 49
    iput-wide v2, p0, LSprites/CColMask;->ptr:J

    :cond_0
    return-void
.end method

.method public native fill(S)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation
.end method

.method public native fillRectangle(IIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2",
            "val"
        }
    .end annotation
.end method

.method public native orMask(LSprites/CMask;IIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mask",
            "xx",
            "yy",
            "plans",
            "val"
        }
    .end annotation
.end method

.method public native orPlatformMask(LSprites/CMask;II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "sMask",
            "xx",
            "yy"
        }
    .end annotation
.end method

.method public native setOrigin(II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dx",
            "dy"
        }
    .end annotation
.end method

.method public native testMask(LSprites/CMask;IIII)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mask",
            "yBase",
            "xx",
            "yy",
            "plans"
        }
    .end annotation
.end method

.method public native testPoint(III)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "plans"
        }
    .end annotation
.end method

.method public native testRect(IIIII)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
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
            "plans"
        }
    .end annotation
.end method
