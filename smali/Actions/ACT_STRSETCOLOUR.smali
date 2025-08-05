.class public LActions/ACT_STRSETCOLOUR;
.super LActions/CAct;
.source "ACT_STRSETCOLOUR.java"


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

    .line 36
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    invoke-virtual {v0, p0}, LEvents/CEventProgram;->get_ActionObjects(LActions/CAct;)LObjects/CObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 40
    iget-object v1, p0, LActions/ACT_STRSETCOLOUR;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-short v1, v1, LParams/CParam;->code:S

    const/16 v3, 0x18

    if-ne v1, v3, :cond_0

    .line 41
    iget-object p1, p0, LActions/ACT_STRSETCOLOUR;->evtParams:[LParams/CParam;

    aget-object p1, p1, v2

    check-cast p1, LParams/PARAM_COLOUR;

    iget p1, p1, LParams/PARAM_COLOUR;->color:I

    goto :goto_0

    .line 44
    :cond_0
    iget-object v1, p0, LActions/ACT_STRSETCOLOUR;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    .line 45
    invoke-static {p1}, LServices/CServices;->swapRGB(I)I

    move-result p1

    .line 47
    :goto_0
    move-object v1, v0

    check-cast v1, LObjects/CText;

    .line 48
    iput p1, v1, LObjects/CText;->rsTextColor:I

    .line 49
    iget-object p1, v0, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 v1, 0x1

    iput-boolean v1, p1, LObjects/CRCom;->rcChanged:Z

    .line 50
    invoke-virtual {v0}, LObjects/CObject;->display()V

    :cond_1
    return-void
.end method
