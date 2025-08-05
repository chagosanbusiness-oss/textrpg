.class public LExpressions/EXP_PARENTH1;
.super LExpressions/CExp;
.source "EXP_PARENTH1.java"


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
    iget v0, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 32
    invoke-virtual {p1}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    .line 33
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    return-void
.end method
