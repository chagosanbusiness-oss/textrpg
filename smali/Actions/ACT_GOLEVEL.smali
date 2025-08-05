.class public LActions/ACT_GOLEVEL;
.super LActions/CAct;
.source "ACT_GOLEVEL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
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

    .line 34
    iget-object v0, p0, LActions/ACT_GOLEVEL;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v2, 0x1a

    if-ne v0, v2, :cond_0

    .line 36
    iget-object v0, p0, LActions/ACT_GOLEVEL;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_SHORT;

    iget-short v0, v0, LParams/PARAM_SHORT;->value:S

    .line 38
    iget-object v1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v1, v0}, LApplication/CRunApp;->HCellToNCell(S)S

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_2

    return-void

    .line 46
    :cond_0
    iget-object v0, p0, LActions/ACT_GOLEVEL;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    int-to-short v0, v0

    if-ltz v0, :cond_3

    const/16 v1, 0x1000

    if-lt v0, v1, :cond_1

    goto :goto_0

    .line 51
    :cond_1
    iget-object v1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->frameOffset:I

    add-int/2addr v0, v1

    int-to-short v0, v0

    const v1, 0x8000

    or-int/2addr v0, v1

    int-to-short v0, v0

    :cond_2
    const/4 v1, 0x3

    .line 54
    iput-short v1, p1, LRunLoop/CRun;->rhQuit:S

    .line 55
    iput v0, p1, LRunLoop/CRun;->rhQuitParam:I

    :cond_3
    :goto_0
    return-void
.end method
