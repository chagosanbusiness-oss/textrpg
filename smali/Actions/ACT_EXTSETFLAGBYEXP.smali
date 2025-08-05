.class public LActions/ACT_EXTSETFLAGBYEXP;
.super LActions/CAct;
.source "ACT_EXTSETFLAGBYEXP.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 33
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 36
    :cond_0
    iget-object v1, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v1, :cond_1

    .line 38
    iget-object v1, p0, LActions/ACT_EXTSETFLAGBYEXP;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v1

    .line 39
    iget-object v2, p0, LActions/ACT_EXTSETFLAGBYEXP;->evtParams:[LParams/CParam;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    check-cast v2, LParams/CParamExpression;

    invoke-virtual {p1, v2}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    .line 40
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v2, LValues/CRVal;->rvValueFlags:I

    shl-int v1, v3, v1

    xor-int/lit8 v3, v1, -0x1

    and-int/2addr v3, v4

    iput v3, v2, LValues/CRVal;->rvValueFlags:I

    if-eqz p1, :cond_1

    .line 42
    iget-object p1, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v0, p1, LValues/CRVal;->rvValueFlags:I

    or-int/2addr v0, v1

    iput v0, p1, LValues/CRVal;->rvValueFlags:I

    :cond_1
    return-void
.end method
