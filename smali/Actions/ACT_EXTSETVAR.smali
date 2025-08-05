.class public LActions/ACT_EXTSETVAR;
.super LActions/CAct;
.source "ACT_EXTSETVAR.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 37
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTSETVAR;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-short v1, v1, LParams/CParam;->code:S

    const/16 v3, 0x35

    if-ne v1, v3, :cond_1

    .line 42
    iget-object v1, p0, LActions/ACT_EXTSETVAR;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v1

    goto :goto_0

    .line 44
    :cond_1
    iget-object v1, p0, LActions/ACT_EXTSETVAR;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/PARAM_SHORT;

    iget-short v1, v1, LParams/PARAM_SHORT;->value:S

    :goto_0
    if-ltz v1, :cond_3

    .line 46
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v2, :cond_3

    .line 48
    iget-object v2, p0, LActions/ACT_EXTSETVAR;->evtParams:[LParams/CParam;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    check-cast v2, LParams/CParamExpression;

    invoke-virtual {p1, v2}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 49
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v2, v2, LValues/CRVal;->rvNumberOfValues:I

    if-lt v1, v2, :cond_2

    .line 51
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    add-int/lit8 v3, v1, 0xa

    invoke-virtual {v2, v3}, LValues/CRVal;->extendValues(I)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 54
    :cond_2
    iget-object v0, v0, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v0, v1}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    :cond_3
    return-void
.end method
