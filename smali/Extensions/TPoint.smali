.class LExtensions/TPoint;
.super Ljava/lang/Object;
.source "CRunMultipleTouch.java"


# instance fields
.field public ID:I

.field public X:D

.field public Y:D


# direct methods
.method public constructor <init>(DDI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "id"
        }
    .end annotation

    .line 1280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1281
    iput-wide p1, p0, LExtensions/TPoint;->X:D

    .line 1282
    iput-wide p3, p0, LExtensions/TPoint;->Y:D

    .line 1283
    iput p5, p0, LExtensions/TPoint;->ID:I

    return-void
.end method
