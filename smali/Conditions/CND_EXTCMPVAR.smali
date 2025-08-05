.class public LConditions/CND_EXTCMPVAR;
.super LConditions/CCnd;
.source "CND_EXTCMPVAR.java"


# instance fields
.field valueZero:LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    .line 34
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LConditions/CND_EXTCMPVAR;->valueZero:LExpressions/CValue;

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

    .line 39
    invoke-virtual {p0, p1}, LConditions/CND_EXTCMPVAR;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 45
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LConditions/CND_EXTCMPVAR;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 48
    :cond_0
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v2, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 51
    iget-object v3, p0, LConditions/CND_EXTCMPVAR;->evtParams:[LParams/CParam;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    check-cast v3, LParams/CParamExpression;

    .line 55
    :cond_1
    iget-object v5, p0, LConditions/CND_EXTCMPVAR;->evtParams:[LParams/CParam;

    aget-object v5, v5, v1

    iget-short v5, v5, LParams/CParam;->code:S

    const/16 v6, 0x35

    if-ne v5, v6, :cond_2

    .line 56
    iget-object v5, p0, LConditions/CND_EXTCMPVAR;->evtParams:[LParams/CParam;

    aget-object v5, v5, v1

    check-cast v5, LParams/CParamExpression;

    invoke-virtual {p1, v5}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v5

    goto :goto_0

    .line 58
    :cond_2
    iget-object v5, p0, LConditions/CND_EXTCMPVAR;->evtParams:[LParams/CParam;

    aget-object v5, v5, v1

    check-cast v5, LParams/PARAM_SHORT;

    iget-short v5, v5, LParams/PARAM_SHORT;->value:S

    :goto_0
    if-ltz v5, :cond_4

    .line 60
    iget-object v6, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v6, :cond_4

    .line 62
    iget-object v6, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v6, v6, LValues/CRVal;->rvNumberOfValues:I

    if-ge v5, v6, :cond_3

    .line 63
    iget-object v0, v0, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v0, v5}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v0

    goto :goto_1

    .line 65
    :cond_3
    iget-object v0, p0, LConditions/CND_EXTCMPVAR;->valueZero:LExpressions/CValue;

    .line 67
    :goto_1
    invoke-virtual {p1, v3}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object v5

    .line 69
    iget-short v6, v3, LParams/CParamExpression;->comparaison:S

    invoke-static {v0, v5, v6}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result v0

    if-nez v0, :cond_5

    add-int/lit8 v2, v2, -0x1

    .line 72
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, -0x1

    .line 78
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 80
    :cond_5
    :goto_2
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_1

    if-eqz v2, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method
