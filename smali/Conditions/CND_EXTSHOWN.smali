.class public LConditions/CND_EXTSHOWN;
.super LConditions/CCnd;
.source "CND_EXTSHOWN.java"

# interfaces
.implements LConditions/IEvaObject;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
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

    .line 33
    invoke-virtual {p0, p1, p0}, LConditions/CND_EXTSHOWN;->evaObject(LRunLoop/CRun;LConditions/IEvaObject;)Z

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

    .line 37
    invoke-virtual {p0, p1, p0}, LConditions/CND_EXTSHOWN;->evaObject(LRunLoop/CRun;LConditions/IEvaObject;)Z

    move-result p1

    return p1
.end method

.method public evaObjectRoutine(LObjects/CObject;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hoPtr"
        }
    .end annotation

    .line 41
    iget-object p1, p1, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short p1, p1, LSprites/CRSpr;->rsFlags:S

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
