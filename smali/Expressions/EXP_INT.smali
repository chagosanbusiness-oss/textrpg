.class public LExpressions/EXP_INT;
.super LExpressions/CExp;
.source "EXP_INT.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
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

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 33
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionDouble()D

    move-result-wide v0

    .line 34
    iget-object v2, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v2, p1

    double-to-int v0, v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method
