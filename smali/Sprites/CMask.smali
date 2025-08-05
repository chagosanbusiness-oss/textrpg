.class public LSprites/CMask;
.super Ljava/lang/Object;
.source "CMask.java"


# static fields
.field public static final GCMF_FORCEMASK:I = 0x1000

.field public static final GCMF_OBSTACLE:I = 0x0

.field public static final GCMF_PLATFORM:I = 0x1

.field public static final SCMF_FULL:I = 0x0

.field public static final SCMF_PLATFORM:I = 0x1


# instance fields
.field public ptr:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, LSprites/CMask;->allocNative()V

    return-void
.end method

.method private native allocNative()V
.end method

.method private native freeNative()V
.end method


# virtual methods
.method public native createRotatedMask(LSprites/CMask;DDD)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pMask",
            "fAngle",
            "fScaleX",
            "fScaleY"
        }
    .end annotation
.end method

.method public finalize()V
    .locals 0

    .line 40
    invoke-direct {p0}, LSprites/CMask;->freeNative()V

    return-void
.end method

.method public native getHeight()I
.end method

.method public native getLineWidth()I
.end method

.method public native getRawValue(I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation
.end method

.method public native getSpotX()I
.end method

.method public native getSpotY()I
.end method

.method public native getWidth()I
.end method

.method public native setSpot(II)V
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
.end method

.method public native testMask(IIILSprites/CMask;III)Z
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
            "yBase1",
            "x1",
            "y1",
            "pMask2",
            "yBase2",
            "x2",
            "y2"
        }
    .end annotation
.end method

.method public native testPoint(II)Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1"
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
            "yBase1",
            "xx",
            "yy",
            "w",
            "h"
        }
    .end annotation
.end method
