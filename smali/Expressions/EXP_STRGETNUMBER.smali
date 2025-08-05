.class public LExpressions/EXP_STRGETNUMBER;
.super LExpressions/CExpOi;
.source "EXP_STRGETNUMBER.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, LExpressions/CExpOi;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
    .locals 4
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

    iget-short v1, p0, LExpressions/EXP_STRGETNUMBER;->oiList:S

    invoke-virtual {v0, v1}, LEvents/CEventProgram;->get_ExpressionObjects(S)LObjects/CObject;

    move-result-object v0

    .line 34
    iget v1, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, LRunLoop/CRun;->rh4CurToken:I

    const-string v1, ""

    if-nez v0, :cond_0

    .line 37
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void

    .line 40
    :cond_0
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionInt()I

    move-result v2

    .line 42
    move-object v3, v0

    check-cast v3, LObjects/CText;

    if-gez v2, :cond_2

    .line 47
    iget-object v0, v3, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 48
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    iget-object v0, v3, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    goto :goto_0

    .line 50
    :cond_1
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 55
    :cond_2
    iget v1, v3, LObjects/CText;->rsMaxi:I

    if-lt v2, v1, :cond_3

    .line 56
    iget v1, v3, LObjects/CText;->rsMaxi:I

    add-int/lit8 v2, v1, -0x1

    .line 57
    :cond_3
    iget-object v0, v0, LObjects/CObject;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v0, LOI/CDefTexts;

    .line 58
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    iget-object v0, v0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v0, v0, v2

    iget-object v0, v0, LOI/CDefText;->tsText:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method
