.class public LActions/ACT_EXTSETTEXTCOLOR;
.super LActions/CAct;
.source "ACT_EXTSETTEXTCOLOR.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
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
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 39
    :cond_0
    iget-object v1, p0, LActions/ACT_EXTSETTEXTCOLOR;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-short v1, v1, LParams/CParam;->code:S

    const/16 v3, 0x16

    if-ne v1, v3, :cond_1

    .line 41
    iget-object v1, p0, LActions/ACT_EXTSETTEXTCOLOR;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    .line 42
    invoke-static {p1}, LServices/CServices;->swapRGB(I)I

    move-result p1

    goto :goto_0

    .line 45
    :cond_1
    iget-object p1, p0, LActions/ACT_EXTSETTEXTCOLOR;->evtParams:[LParams/CParam;

    aget-object p1, p1, v2

    check-cast p1, LParams/PARAM_COLOUR;

    iget p1, p1, LParams/PARAM_COLOUR;->color:I

    .line 47
    :goto_0
    invoke-static {v0, p1}, LRunLoop/CRun;->setObjectTextColor(LObjects/CObject;I)V

    return-void
.end method
