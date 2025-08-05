.class public LActions/ACT_STRSETSTRING;
.super LActions/CAct;
.source "ACT_STRSETSTRING.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 35
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 38
    iget-object v1, p0, LActions/ACT_STRSETSTRING;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object p1

    .line 39
    move-object v1, v0

    check-cast v1, LObjects/CText;

    .line 40
    iget-object v2, v1, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v1, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v1, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 42
    :cond_0
    invoke-virtual {v1, p1}, LObjects/CText;->txtSetString(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 43
    invoke-virtual {v1, p1}, LObjects/CText;->txtChange(I)Z

    .line 44
    iget-object p1, v0, LObjects/CObject;->ros:LSprites/CRSpr;

    iget-short p1, p1, LSprites/CRSpr;->rsFlags:S

    const/4 v1, 0x1

    and-int/2addr p1, v1

    if-nez p1, :cond_1

    .line 46
    iget-object p1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    .line 47
    invoke-virtual {v0}, LObjects/CObject;->display()V

    :cond_1
    return-void
.end method
