.class public LExpressions/EXP_EXTVARSTRINGBYINDEX;
.super LExpressions/CExpOi;
.source "EXP_EXTVARSTRINGBYINDEX.java"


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

    iget-short v1, p0, LExpressions/EXP_EXTVARSTRINGBYINDEX;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    .line 34
    iget v1, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 35
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionInt()I

    move-result v1

    if-eqz v0, :cond_0

    .line 36
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    if-eqz v2, :cond_0

    if-ltz v1, :cond_0

    .line 38
    iget-object v2, v0, LObjects/CObject;->rov:LValues/CRVal;

    iget v2, v2, LValues/CRVal;->rvNumberOfStrings:I

    if-ge v1, v2, :cond_0

    .line 40
    iget-object v2, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v2, p1

    iget-object v0, v0, LObjects/CObject;->rov:LValues/CRVal;

    invoke-virtual {v0, v1}, LValues/CRVal;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void

    .line 44
    :cond_0
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    const-string v0, ""

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method
