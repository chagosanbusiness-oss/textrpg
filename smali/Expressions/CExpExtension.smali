.class public LExpressions/CExpExtension;
.super LExpressions/CExpOi;
.source "CExpExtension.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, LExpressions/CExpOi;-><init>()V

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

    .line 38
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LExpressions/CExpExtension;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    if-nez v0, :cond_0

    .line 41
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void

    .line 44
    :cond_0
    check-cast v0, LObjects/CExtension;

    .line 45
    iget v1, p0, LExpressions/CExpExtension;->code:I

    ushr-int/lit8 v1, v1, 0x10

    int-to-short v1, v1

    add-int/lit8 v1, v1, -0x50

    .line 46
    invoke-virtual {v0, v1}, LObjects/CExtension;->expression(I)LExpressions/CValue;

    move-result-object v0

    .line 47
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceValue(LExpressions/CValue;)V

    return-void
.end method
