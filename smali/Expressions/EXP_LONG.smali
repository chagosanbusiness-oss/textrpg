.class public LExpressions/EXP_LONG;
.super LExpressions/CExp;
.source "EXP_LONG.java"


# instance fields
.field value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LExpressions/CExp;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
    .locals 1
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

    iget v0, p0, LExpressions/EXP_LONG;->value:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method

.method public getDouble()D
    .locals 2

    .line 51
    iget v0, p0, LExpressions/EXP_LONG;->value:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public getInt()I
    .locals 1

    .line 45
    iget v0, p0, LExpressions/EXP_LONG;->value:I

    return v0
.end method

.method public isNumericalConstant()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
