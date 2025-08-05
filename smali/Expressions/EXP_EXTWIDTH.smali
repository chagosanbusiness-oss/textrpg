.class public LExpressions/EXP_EXTWIDTH;
.super LExpressions/CExpOi;
.source "EXP_EXTWIDTH.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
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

    .line 32
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LExpressions/EXP_EXTWIDTH;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 35
    iget v0, v0, LObjects/CObject;->hoImgWidth:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 37
    :goto_0
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method
