.class public LConditions/CND_COMPAREGSTRING;
.super LConditions/CCnd;
.source "CND_COMPAREGSTRING.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LConditions/CCnd;-><init>()V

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

    .line 35
    invoke-virtual {p0, p1}, LConditions/CND_COMPAREGSTRING;->eva2(LRunLoop/CRun;)Z

    move-result p1

    return p1
.end method

.method public eva2(LRunLoop/CRun;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 40
    iget-object v0, p0, LConditions/CND_COMPAREGSTRING;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-short v0, v0, LParams/CParam;->code:S

    const/4 v2, 0x1

    const/16 v3, 0x3b

    if-ne v0, v3, :cond_0

    .line 41
    iget-object v0, p0, LConditions/CND_COMPAREGSTRING;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result v0

    sub-int/2addr v0, v2

    goto :goto_0

    .line 43
    :cond_0
    iget-object v0, p0, LConditions/CND_COMPAREGSTRING;->evtParams:[LParams/CParam;

    aget-object v0, v0, v1

    check-cast v0, LParams/PARAM_SHORT;

    iget-short v0, v0, LParams/PARAM_SHORT;->value:S

    .line 45
    :goto_0
    iget-object v1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {v1, v0}, LApplication/CRunApp;->getGlobalStringAt(I)Ljava/lang/String;

    move-result-object v0

    .line 46
    iget-object v1, p0, LConditions/CND_COMPAREGSTRING;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionAny_WithoutNewValue(LParams/CParamExpression;)LExpressions/CValue;

    move-result-object p1

    .line 47
    iget-object v1, p0, LConditions/CND_COMPAREGSTRING;->evtParams:[LParams/CParam;

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    iget-short v1, v1, LParams/CParamExpression;->comparaison:S

    .line 48
    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, LRunLoop/CRun;->compareStringToString(Ljava/lang/String;Ljava/lang/String;S)Z

    move-result p1

    return p1
.end method
