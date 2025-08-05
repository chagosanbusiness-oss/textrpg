.class public LConditions/CND_NOTALWAYS;
.super LConditions/CCnd;
.source "CND_NOTALWAYS.java"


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
    invoke-virtual {p0, p1}, LConditions/CND_NOTALWAYS;->eva2(LRunLoop/CRun;)Z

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

    .line 37
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object p1, p1, LEvents/CEventProgram;->rhEventGroup:LEvents/CEventGroup;

    .line 38
    iget-short v0, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 40
    :cond_0
    iget-short v0, p1, LEvents/CEventGroup;->evgFlags:S

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 v0, -0x2

    .line 42
    iput v0, p1, LEvents/CEventGroup;->evgInhibit:I

    .line 43
    iget-short v0, p1, LEvents/CEventGroup;->evgFlags:S

    or-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    iput-short v0, p1, LEvents/CEventGroup;->evgFlags:S

    return v1
.end method
