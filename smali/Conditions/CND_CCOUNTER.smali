.class public LConditions/CND_CCOUNTER;
.super LConditions/CCnd;
.source "CND_CCOUNTER.java"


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
    invoke-virtual {p0, p1}, LConditions/CND_CCOUNTER;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 39
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CND_CCOUNTER;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    .line 40
    iget-object v1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v1, v1, LEvents/CEventProgram;->evtNSelectedObjects:I

    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 43
    check-cast v0, LObjects/CCounter;

    invoke-virtual {v0}, LObjects/CCounter;->cpt_GetValue()LExpressions/CValue;

    move-result-object v0

    .line 44
    iget-object v3, p0, LConditions/CND_CCOUNTER;->evtParams:[LParams/CParam;

    aget-object v3, v3, v2

    check-cast v3, LParams/CParamExpression;

    invoke-virtual {p1, v3}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object v3

    .line 45
    iget-object v4, p0, LConditions/CND_CCOUNTER;->evtParams:[LParams/CParam;

    aget-object v2, v4, v2

    check-cast v2, LParams/CParamExpression;

    iget-short v2, v2, LParams/CParamExpression;->comparaison:S

    invoke-static {v0, v3, v2}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 48
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 50
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    const/4 v2, 0x1

    :cond_2
    return v2
.end method
