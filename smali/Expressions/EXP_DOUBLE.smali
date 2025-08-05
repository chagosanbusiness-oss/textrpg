.class public LExpressions/EXP_DOUBLE;
.super LExpressions/CExp;
.source "EXP_DOUBLE.java"


# instance fields
.field value:D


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

    .line 33
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    iget-wide v0, p0, LExpressions/EXP_DOUBLE;->value:D

    invoke-virtual {p1, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    return-void
.end method

.method public getDouble()D
    .locals 2

    .line 51
    iget-wide v0, p0, LExpressions/EXP_DOUBLE;->value:D

    return-wide v0
.end method

.method public getInt()I
    .locals 2

    .line 45
    iget-wide v0, p0, LExpressions/EXP_DOUBLE;->value:D

    double-to-int v0, v0

    return v0
.end method

.method public isNumericalConstant()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
