.class public LConditions/CND_EXTISCOLLIDING;
.super LConditions/CCnd;
.source "CND_EXTISCOLLIDING.java"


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
    invoke-virtual {p0, p1}, LConditions/CND_EXTISCOLLIDING;->isColliding(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 36
    invoke-virtual {p0, p1}, LConditions/CND_EXTISCOLLIDING;->isColliding(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method
