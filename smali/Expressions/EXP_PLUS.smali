.class public LExpressions/EXP_PLUS;
.super LExpressions/CExp;
.source "EXP_PLUS.java"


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
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget v1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object v0, v0, v1

    invoke-virtual {p1}, LRunLoop/CRun;->getNextResult()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->add(LExpressions/CValue;)V

    return-void
.end method
