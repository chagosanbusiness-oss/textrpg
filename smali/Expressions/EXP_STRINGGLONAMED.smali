.class public LExpressions/EXP_STRINGGLONAMED;
.super LExpressions/CExp;
.source "EXP_STRINGGLONAMED.java"


# instance fields
.field number:S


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

    iget v1, p1, LRunLoop/CRun;->rh4PosPile:I

    aget-object v0, v0, v1

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-short v1, p0, LExpressions/EXP_STRINGGLONAMED;->number:S

    invoke-virtual {p1, v1}, LApplication/CRunApp;->getGlobalStringAt(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method
