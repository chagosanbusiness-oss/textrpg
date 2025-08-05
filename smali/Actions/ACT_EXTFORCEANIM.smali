.class public LActions/ACT_EXTFORCEANIM;
.super LActions/CAct;
.source "ACT_EXTFORCEANIM.java"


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

    .line 34
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 39
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTFORCEANIM;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-short v1, v1, LParams/CParam;->code:S

    const/16 v3, 0xa

    if-ne v1, v3, :cond_1

    .line 40
    iget-object p1, p0, LActions/ACT_EXTFORCEANIM;->evtParams:[LParams/CParam;

    aget-object p1, p1, v2

    check-cast p1, LParams/PARAM_SHORT;

    iget-short p1, p1, LParams/PARAM_SHORT;->value:S

    goto :goto_0

    .line 42
    :cond_1
    iget-object v1, p0, LActions/ACT_EXTFORCEANIM;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    .line 44
    :goto_0
    iget-object v1, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    if-nez v1, :cond_2

    return-void

    :cond_2
    if-gez p1, :cond_3

    goto :goto_1

    :cond_3
    move v2, p1

    .line 49
    :goto_1
    iget-object p1, v0, LObjects/CObject;->roa:LAnimations/CRAni;

    invoke-virtual {p1, v2}, LAnimations/CRAni;->animation_Force(I)V

    .line 50
    iget-object p1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    return-void
.end method
