.class LExtensions/PointCloud;
.super Ljava/lang/Object;
.source "CRunMultipleTouch.java"


# instance fields
.field public Name:Ljava/lang/String;

.field public Points:[LExtensions/TPoint;


# direct methods
.method public constructor <init>(LExtensions/PDollarRecognizer;Ljava/lang/String;[LExtensions/TPoint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pRec",
            "name",
            "points"
        }
    .end annotation

    .line 1292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1293
    iput-object p2, p0, LExtensions/PointCloud;->Name:Ljava/lang/String;

    .line 1294
    iget p2, p1, LExtensions/PDollarRecognizer;->NumPoints:I

    invoke-virtual {p1, p3, p2}, LExtensions/PDollarRecognizer;->Resample([LExtensions/TPoint;I)[LExtensions/TPoint;

    move-result-object p2

    iput-object p2, p0, LExtensions/PointCloud;->Points:[LExtensions/TPoint;

    .line 1295
    invoke-virtual {p1, p2}, LExtensions/PDollarRecognizer;->Scale([LExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object p2

    iput-object p2, p0, LExtensions/PointCloud;->Points:[LExtensions/TPoint;

    .line 1296
    iget-object p3, p1, LExtensions/PDollarRecognizer;->Origin:LExtensions/TPoint;

    invoke-virtual {p1, p2, p3}, LExtensions/PDollarRecognizer;->TranslateTo([LExtensions/TPoint;LExtensions/TPoint;)[LExtensions/TPoint;

    move-result-object p1

    iput-object p1, p0, LExtensions/PointCloud;->Points:[LExtensions/TPoint;

    return-void
.end method
