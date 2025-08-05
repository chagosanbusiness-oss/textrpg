.class public LConditions/CND_MONOBJECT;
.super LConditions/CCnd;
.source "CND_MONOBJECT.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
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

    .line 35
    invoke-virtual {p0, p1}, LConditions/CND_MONOBJECT;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 39
    iget-byte v0, p0, LConditions/CND_MONOBJECT;->evtFlags2:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 40
    :goto_0
    iget-object v0, p0, LConditions/CND_MONOBJECT;->evtParams:[LParams/CParam;

    aget-object v0, v0, v2

    check-cast v0, LParams/PARAM_OBJECT;

    .line 41
    iget-short v0, v0, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {p1, v0, v1}, LRunLoop/CRun;->getMouseOnObjectsEDX(SZ)Z

    move-result p1

    return p1
.end method
