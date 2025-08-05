.class public LActions/ACT_SUBVARG;
.super LActions/CAct;
.source "ACT_SUBVARG.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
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

    .line 35
    iget-object v0, p0, LActions/ACT_SUBVARG;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-short v0, v0, LParams/CParam;->code:S

    const/4 v2, 0x1

    const/16 v3, 0x34

    if-ne v0, v3, :cond_0

    .line 36
    iget-object v0, p0, LActions/ACT_SUBVARG;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    sub-int/2addr v0, v2

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, LActions/ACT_SUBVARG;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_SHORT;

    iget-short v0, v0, LParams/PARAM_SHORT;->value:S

    .line 40
    :goto_0
    iget-object v1, p0, LActions/ACT_SUBVARG;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object v1

    .line 41
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {p1, v0}, LApplication/CRunApp;->getGlobalValueAt(I)LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->sub(LExpressions/CValue;)V

    return-void
.end method
