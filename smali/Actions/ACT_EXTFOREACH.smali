.class public LActions/ACT_EXTFOREACH;
.super LActions/CAct;
.source "ACT_EXTFOREACH.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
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

    .line 33
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 36
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTFOREACH;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v1

    .line 37
    iget-object v2, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v3, p0, LActions/ACT_EXTFOREACH;->evtOiList:S

    invoke-virtual {v2, v1, v0, v3}, LEvents/CEventProgram;->addForEach(Ljava/lang/String;LObjects/CObject;S)V

    .line 38
    iget-object p1, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    const/4 v0, 0x1

    iput-boolean v0, p1, LEvents/CEventProgram;->callEndForEach:Z

    return-void
.end method
