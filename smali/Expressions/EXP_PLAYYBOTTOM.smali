.class public LExpressions/EXP_PLAYYBOTTOM;
.super LExpressions/CExp;
.source "EXP_PLAYYBOTTOM.java"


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
    iget v0, p1, LRunLoop/CRun;->rhWindowY:I

    .line 32
    iget-char v1, p1, LRunLoop/CRun;->rh3Scrolling:C

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    .line 33
    iget v0, p1, LRunLoop/CRun;->rh3DisplayY:I

    .line 34
    :cond_0
    iget v1, p1, LRunLoop/CRun;->rh3WindowSy:I

    add-int/2addr v0, v1

    .line 35
    iget v1, p1, LRunLoop/CRun;->rhLevelSy:I

    if-le v0, v1, :cond_1

    .line 36
    iget v0, p1, LRunLoop/CRun;->rhLevelSy:I

    .line 38
    :cond_1
    iget-object v1, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v1, p1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method
