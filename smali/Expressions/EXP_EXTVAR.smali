.class public LExpressions/EXP_EXTVAR;
.super LExpressions/CExpOi;
.source "EXP_EXTVAR.java"


# instance fields
.field public number:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LExpressions/CExpOi;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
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
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LExpressions/EXP_EXTVAR;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 37
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    return-void

    .line 40
    :cond_0
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v2, :cond_1

    .line 42
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    iget-object v0, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget-short v1, p0, LExpressions/EXP_EXTVAR;->number:S

    invoke-virtual {v0, v1}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    goto :goto_0

    .line 46
    :cond_1
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    :goto_0
    return-void
.end method
