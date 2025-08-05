.class public LServices/CoreMath$Vec2i;
.super Ljava/lang/Object;
.source "CoreMath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LServices/CoreMath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Vec2i"
.end annotation


# instance fields
.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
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

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    iput p1, p0, LServices/CoreMath$Vec2i;->x:I

    .line 128
    iput p2, p0, LServices/CoreMath$Vec2i;->y:I

    return-void
.end method

.method public constructor <init>(LServices/CoreMath$Vec2f;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fVec"
        }
    .end annotation

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->x:D

    double-to-int v0, v0

    iput v0, p0, LServices/CoreMath$Vec2i;->x:I

    .line 134
    iget-wide v0, p1, LServices/CoreMath$Vec2f;->y:D

    double-to-int p1, v0

    iput p1, p0, LServices/CoreMath$Vec2i;->y:I

    return-void
.end method
