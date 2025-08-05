.class public LExpressions/EXP_LOOPINDEX;
.super LExpressions/CExp;
.source "EXP_LOOPINDEX.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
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

    .line 32
    iget v0, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 33
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionStringLowercase()Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-virtual {p1, v0}, LRunLoop/CRun;->findFastLoop(Ljava/lang/String;)LActions/CLoop;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    iget v0, v0, LActions/CLoop;->index:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    :goto_0
    return-void
.end method
