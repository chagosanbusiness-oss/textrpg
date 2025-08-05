.class public LExpressions/EXP_MID;
.super LExpressions/CExp;
.source "EXP_MID.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LExpressions/CExp;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LRunLoop/CRun;)V
    .locals 5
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
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionString()Ljava/lang/String;

    move-result-object v0

    .line 34
    iget v1, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 35
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionInt()I

    move-result v1

    .line 36
    iget v2, p1, LRunLoop/CRun;->rh4CurToken:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, LRunLoop/CRun;->rh4CurToken:I

    .line 37
    invoke-virtual {p1}, LRunLoop/CRun;->get_ExpressionInt()I

    move-result v2

    const/4 v3, 0x0

    if-gez v1, :cond_0

    const/4 v1, 0x0

    .line 41
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-le v1, v4, :cond_1

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    :cond_1
    if-gez v2, :cond_2

    const/4 v2, 0x0

    :cond_2
    add-int v3, v1, v2

    .line 45
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-le v3, v4, :cond_3

    .line 46
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    .line 47
    :cond_3
    iget-object v3, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v3, p1

    add-int/2addr v2, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method
