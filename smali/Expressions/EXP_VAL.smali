.class public LExpressions/EXP_VAL;
.super LExpressions/CExp;
.source "EXP_VAL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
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

    .line 33
    iget v0, p1, LRunLoop/CRun;->rh4CurToken:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 35
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionString()Ljava/lang/String;

    move-result-object v0

    .line 36
    new-instance v2, LServices/CFuncVal;

    invoke-direct {v2}, LServices/CFuncVal;-><init>()V

    .line 37
    invoke-virtual {v2, v0}, LServices/CFuncVal;->parse(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    iget-wide v0, v2, LServices/CFuncVal;->doubleValue:D

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    return-void

    .line 40
    :cond_1
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    iget v0, v2, LServices/CFuncVal;->intValue:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method
