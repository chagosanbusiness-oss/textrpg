.class public LConditions/CND_EXTCMPVARDBL;
.super LConditions/CCnd;
.source "CND_EXTCMPVARDBL.java"


# instance fields
.field valueZero:LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    .line 34
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LConditions/CND_EXTCMPVARDBL;->valueZero:LExpressions/CValue;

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
    invoke-virtual {p0, p1}, LConditions/CND_EXTCMPVARDBL;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 9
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

    iget-short v1, p0, LConditions/CND_EXTCMPVARDBL;->evtOiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->evt_FirstObject(S)LObjects/CObject;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 48
    :cond_0
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget v2, v2, LEvents/CEventProgram;->evtNSelectedObjects:I

    .line 50
    iget-object v3, p0, LConditions/CND_EXTCMPVARDBL;->evtParams:[LParams/CParam;

    aget-object v3, v3, v1

    check-cast v3, LParams/PARAM_SHORT;

    iget-short v3, v3, LParams/PARAM_SHORT;->value:S

    .line 51
    iget-object v4, p0, LConditions/CND_EXTCMPVARDBL;->evtParams:[LParams/CParam;

    const/4 v5, 0x1

    aget-object v4, v4, v5

    check-cast v4, LParams/CParamExpression;

    .line 52
    iget-object v6, v4, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    aget-object v6, v6, v1

    invoke-virtual {v6}, LExpressions/CExp;->getDouble()D

    move-result-wide v6

    if-ltz v3, :cond_5

    .line 56
    :cond_1
    iget-object v8, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v8, :cond_3

    .line 58
    iget-object v8, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v8, v8, LValues/CRVal;->rvNumberOfValues:I

    if-ge v3, v8, :cond_2

    .line 59
    iget-object v0, v0, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v0, v3}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v0

    goto :goto_0

    .line 61
    :cond_2
    iget-object v0, p0, LConditions/CND_EXTCMPVARDBL;->valueZero:LExpressions/CValue;

    .line 63
    :goto_0
    iget-short v8, v4, LParams/CParamExpression;->comparaison:S

    invoke-static {v0, v6, v7, v8}, LRunLoop/CRun;->compareToDouble(LExpressions/CValue;DS)Z

    move-result v0

    if-nez v0, :cond_4

    add-int/lit8 v2, v2, -0x1

    .line 66
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, -0x1

    .line 72
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 74
    :cond_4
    :goto_1
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, -0x1

    .line 81
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_DeleteCurrentObject()V

    .line 82
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0}, LEvents/CEventProgram;->evt_NextObject()LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_5

    :goto_2
    if-eqz v2, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method
