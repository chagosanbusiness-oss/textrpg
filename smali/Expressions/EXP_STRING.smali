.class public LExpressions/EXP_STRING;
.super LExpressions/CExp;
.source "EXP_STRING.java"


# instance fields
.field public lowercase:Ljava/lang/String;

.field public string:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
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

    .line 35
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    iget-object v0, p0, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method

.method public evaluateAsLowercase(LRunLoop/CRun;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 40
    iget-object v0, p1, LRunLoop/CRun;->rh4Results:[LExpressions/CValue;

    iget p1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object p1, v0, p1

    invoke-virtual {p0}, LExpressions/EXP_STRING;->getLowercase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method

.method public getLowercase()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, LExpressions/EXP_STRING;->lowercase:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 46
    iget-object v0, p0, LExpressions/EXP_STRING;->string:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LExpressions/EXP_STRING;->lowercase:Ljava/lang/String;

    .line 48
    :cond_0
    iget-object v0, p0, LExpressions/EXP_STRING;->lowercase:Ljava/lang/String;

    return-object v0
.end method
