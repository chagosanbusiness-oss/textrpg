.class public LServices/CoreMath$ColorRGBA;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CoreMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorRGBA"
.end annotation


# instance fields
.field a:D

.field b:D

.field g:D

.field r:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 529
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(DDDD)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "red",
            "green",
            "blue",
            "alpha"
        }
    .end annotation

    .line 549
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 550
    iput-wide p1, p0, LServices/CoreMath$ColorRGBA;->r:D

    .line 551
    iput-wide p3, p0, LServices/CoreMath$ColorRGBA;->g:D

    .line 552
    iput-wide p5, p0, LServices/CoreMath$ColorRGBA;->b:D

    .line 553
    iput-wide p7, p0, LServices/CoreMath$ColorRGBA;->a:D

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 541
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    and-int/lit16 v0, p1, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    float-to-double v2, v0

    .line 542
    iput-wide v2, p0, LServices/CoreMath$ColorRGBA;->r:D

    const v0, 0xff00

    and-int/2addr v0, p1

    shr-int/lit8 v0, v0, 0x8

    int-to-float v0, v0

    div-float/2addr v0, v1

    float-to-double v2, v0

    .line 543
    iput-wide v2, p0, LServices/CoreMath$ColorRGBA;->g:D

    const/high16 v0, 0xff0000

    and-int/2addr p1, v0

    shr-int/lit8 p1, p1, 0x10

    int-to-float p1, p1

    div-float/2addr p1, v1

    float-to-double v0, p1

    .line 544
    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->b:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 545
    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->a:D

    return-void
.end method

.method public constructor <init>(LServices/CoreMath$ColorRGBA;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ret"
        }
    .end annotation

    .line 533
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 534
    iget-wide v0, p1, LServices/CoreMath$ColorRGBA;->r:D

    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->r:D

    .line 535
    iget-wide v0, p1, LServices/CoreMath$ColorRGBA;->g:D

    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->g:D

    .line 536
    iget-wide v0, p1, LServices/CoreMath$ColorRGBA;->b:D

    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->b:D

    .line 537
    iget-wide v0, p1, LServices/CoreMath$ColorRGBA;->a:D

    iput-wide v0, p0, LServices/CoreMath$ColorRGBA;->a:D

    return-void
.end method
