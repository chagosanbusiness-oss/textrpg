.class public LExpressions/EXP_MINUS;
.super LExpressions/CExp;
.source "EXP_MINUS.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LExpressions/CExp;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 31
    iget-boolean v0, p1, LRunLoop/CRun;->bOperande:Z

    if-eqz v0, :cond_0

    .line 33
    iget v0, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 34
    iget-object v0, p1, LRunLoop/CRun;->rh4Tokens:[LExpressions/CExp;

    iget v1, p1, LRunLoop/CRun;->rh4CurToken:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, LExpressions/CExp;->evaluate(LRunLoop/CRun;)V

    .line 35
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1}, LExpressions/CValue;->negate()V

    goto :goto_0

    .line 39
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget v1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object v0, v0, v1

    invoke-virtual {p1}, LRunLoop/CRun;->getNextResult()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->sub(LExpressions/CValue;)V

    :goto_0
    return-void
.end method
