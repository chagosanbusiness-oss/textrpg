.class public LActions/ACT_SETFRAMEBDKCOLOR;
.super LActions/CAct;
.source "ACT_SETFRAMEBDKCOLOR.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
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
    iget-object v0, p0, LActions/ACT_SETFRAMEBDKCOLOR;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-short v0, v0, LParams/CParam;->code:S

    const/16 v2, 0x18

    if-ne v0, v2, :cond_0

    .line 36
    iget-object v0, p0, LActions/ACT_SETFRAMEBDKCOLOR;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_COLOUR;

    iget v0, v0, LParams/PARAM_COLOUR;->color:I

    goto :goto_0

    .line 39
    :cond_0
    iget-object v0, p0, LActions/ACT_SETFRAMEBDKCOLOR;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    .line 40
    invoke-static {v0}, LServices/CServices;->swapRGB(I)I

    move-result v0

    .line 42
    :goto_0
    iget-object v2, p1, LRunLoop/CRun;->rhFrame:LApplication/CRunFrame;

    iput v0, v2, LApplication/CRunFrame;->leBackground:I

    .line 45
    invoke-virtual {p1, v1}, LRunLoop/CRun;->ohRedrawLevel(Z)V

    return-void
.end method
