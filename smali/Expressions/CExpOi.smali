.class public abstract LExpressions/CExpOi;
.super LExpressions/CExp;
.source "CExpOi.java"


# instance fields
.field public oi:S

.field public oiList:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, LExpressions/CExp;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract evaluate(LRunLoop/CRun;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation
.end method
