.class public LActions/ACT_CDISPLAYY;
.super LActions/CAct;
.source "ACT_CDISPLAYY.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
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

    .line 32
    iget-object v0, p0, LActions/ACT_CDISPLAYY;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x2

    .line 33
    invoke-virtual {p1, v1, v0, v2, v3}, LRunLoop/CRun;->setDisplay(IIII)V

    return-void
.end method
