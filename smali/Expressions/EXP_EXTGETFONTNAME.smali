.class public LExpressions/EXP_EXTGETFONTNAME;
.super LExpressions/CExpOi;
.source "EXP_EXTGETFONTNAME.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, LExpressions/CExpOi;-><init>()V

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
    iget-object v0, p1, LRunLoop/CRun;->rhEvtProg:LEvents/CEventProgram;

    iget-short v1, p0, LExpressions/EXP_EXTGETFONTNAME;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    .line 36
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void

    .line 39
    :cond_0
    invoke-static {v0}, LRunLoop/CRun;->getObjectFont(LObjects/CObject;)LServices/CFontInfo;

    move-result-object v0

    .line 40
    iget-object v2, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 41
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    iget-object v0, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    goto :goto_0

    .line 43
    :cond_1
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
