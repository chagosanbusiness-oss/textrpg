.class public LConditions/CND_COMPARE;
.super LConditions/CCnd;
.source "CND_COMPARE.java"


# instance fields
.field tempValue:LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

    .line 32
    new-instance v0, LExpressions/CValue;

    invoke-direct {v0}, LExpressions/CValue;-><init>()V

    iput-object v0, p0, LConditions/CND_COMPARE;->tempValue:LExpressions/CValue;

    return-void
.end method


# virtual methods
.method public eva1(LRunLoop/CRun;LObjects/CObject;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "hoPtr"
        }
    .end annotation

    .line 36
    invoke-virtual {p0, p1}, LConditions/CND_COMPARE;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 40
    iget-object v0, p0, LConditions/CND_COMPARE;->tempValue:LExpressions/CValue;

    iget-object v1, p0, LConditions/CND_COMPARE;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    .line 42
    iget-object v0, p0, LConditions/CND_COMPARE;->evtParams:[LParams/CParam;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    .line 43
    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 45
    iget-object v1, p0, LConditions/CND_COMPARE;->tempValue:LExpressions/CValue;

    iget-short v0, v0, LParams/CParamExpression;->comparaison:S

    invoke-static {v1, p1, v0}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result p1

    return p1
.end method
