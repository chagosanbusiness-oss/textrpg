.class public LConditions/CND_START;
.super LConditions/CCnd;
.source "CND_START.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "hoPtr"
        }
    .end annotation

    .line 32
    iget p1, p1, LRunLoop/CRun;->rhLoopCount:I

    const/4 p2, 0x2

    if-le p1, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 38
    iget p1, p1, LRunLoop/CRun;->rhLoopCount:I

    const/4 v0, 0x2

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
