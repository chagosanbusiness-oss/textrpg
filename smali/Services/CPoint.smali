.class public LServices/CPoint;
.super Ljava/lang/Object;
.source "CPoint.java"


# instance fields
.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, LServices/CPoint;->x:I

    .line 28
    iput v0, p0, LServices/CPoint;->y:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "xx",
            "yy"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, LServices/CPoint;->x:I

    .line 28
    iput v0, p0, LServices/CPoint;->y:I

    .line 35
    iput p1, p0, LServices/CPoint;->x:I

    .line 36
    iput p2, p0, LServices/CPoint;->y:I

    return-void
.end method
