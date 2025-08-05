.class public LExpressions/EXP_STR;
.super LExpressions/CExp;
.source "EXP_STR.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LExpressions/CExp;-><init>()V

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

    .line 32
    iget v0, p1, LRunLoop/CRun;->rh4CurToken:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 33
    invoke-virtual {p1}, LRunLoop/CRun;->getExpression()LExpressions/CValue;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, LExpressions/CValue;->getType()B

    move-result v2

    if-eqz v2, :cond_1

    if-eq v2, v1, :cond_0

    .line 43
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    const-string v0, ""

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    goto :goto_0

    .line 40
    :cond_0
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {v0}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceStringFromDouble(D)V

    goto :goto_0

    .line 37
    :cond_1
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceStringFromInt(I)V

    :goto_0
    return-void
.end method
