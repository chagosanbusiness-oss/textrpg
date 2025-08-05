.class public LConditions/CND_MCLICKONOBJECT;
.super LConditions/CCnd;
.source "CND_MCLICKONOBJECT.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 6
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

    .line 36
    iget-object p2, p0, LConditions/CND_MCLICKONOBJECT;->evtParams:[LParams/CParam;

    const/4 v0, 0x0

    aget-object p2, p2, v0

    check-cast p2, LParams/PARAM_SHORT;

    .line 37
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->rhCurParam0:I

    iget-short p2, p2, LParams/PARAM_SHORT;->value:S

    if-eq v1, p2, :cond_0

    return v0

    .line 40
    :cond_0
    iget-object p2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget p2, p2, LEvents/CEventProgram;->rhCurParam1:I

    int-to-short p2, p2

    .line 41
    iget-object v1, p0, LConditions/CND_MCLICKONOBJECT;->evtParams:[LParams/CParam;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    check-cast v1, LParams/PARAM_OBJECT;

    .line 42
    iget-short v3, v1, LParams/PARAM_OBJECT;->oi:S

    if-ne p2, v3, :cond_1

    .line 44
    iget-object p2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object p1, p1, LEvents/CEventProgram;->rh4_2ndObject:LObjects/CObject;

    invoke-virtual {p2, p1}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    return v2

    .line 48
    :cond_1
    iget-short v1, v1, LParams/PARAM_OBJECT;->oiList:S

    if-ltz v1, :cond_2

    return v0

    .line 51
    :cond_2
    iget-object v3, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object v3, v3, LEvents/CEventProgram;->qualToOiList:[LEvents/CQualToOiList;

    and-int/lit16 v4, v1, 0x7fff

    aget-object v3, v3, v4

    const/4 v4, 0x0

    .line 53
    :goto_0
    iget-object v5, v3, LEvents/CQualToOiList;->qoiList:[S

    array-length v5, v5

    if-ge v4, v5, :cond_4

    .line 55
    iget-object v5, v3, LEvents/CQualToOiList;->qoiList:[S

    aget-short v5, v5, v4

    if-ne v5, p2, :cond_3

    .line 57
    iget-object p2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {p2, v1}, LEvents/CEventProgram;->evt_AddCurrentQualifier(S)V

    .line 58
    iget-object p2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-object p1, p1, LEvents/CEventProgram;->rh4_2ndObject:LObjects/CObject;

    invoke-virtual {p2, p1}, LEvents/CEventProgram;->evt_AddCurrentObject(LObjects/CObject;)V

    return v2

    :cond_3
    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    :cond_4
    return v0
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

    .line 66
    iget-object v0, p0, LConditions/CND_MCLICKONOBJECT;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_SHORT;

    .line 67
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v2, v2, LEvents/CEventProgram;->rh2CurrentClick:S

    iget-short v0, v0, LParams/PARAM_SHORT;->value:S

    if-eq v2, v0, :cond_0

    return v1

    .line 70
    :cond_0
    iget-object v0, p0, LConditions/CND_MCLICKONOBJECT;->evtParams:[LParams/CParam;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    check-cast v0, LParams/PARAM_OBJECT;

    .line 71
    iget-short v0, v0, LParams/PARAM_OBJECT;->oiList:S

    invoke-virtual {p1, v0, v1}, LRunLoop/CRun;->getMouseOnObjectsEDX(SZ)Z

    move-result p1

    return p1
.end method
