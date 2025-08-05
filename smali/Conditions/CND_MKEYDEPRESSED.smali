.class public LConditions/CND_MKEYDEPRESSED;
.super LConditions/CCnd;
.source "CND_MKEYDEPRESSED.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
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

    .line 34
    invoke-virtual {p0, p1}, LConditions/CND_MKEYDEPRESSED;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 38
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, p0, LConditions/CND_MKEYDEPRESSED;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_KEY;

    iget v0, v0, LParams/PARAM_KEY;->key:I

    invoke-virtual {p1, v0}, LApplication/CRunApp;->getKeyState(I)Z

    move-result p1

    if-nez p1, :cond_0

    .line 39
    invoke-virtual {p0}, LConditions/CND_MKEYDEPRESSED;->negaFALSE()Z

    move-result p1

    return p1

    .line 40
    :cond_0
    invoke-virtual {p0}, LConditions/CND_MKEYDEPRESSED;->negaTRUE()Z

    move-result p1

    return p1
.end method
