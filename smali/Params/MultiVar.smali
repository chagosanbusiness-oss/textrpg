.class public LParams/MultiVar;
.super Ljava/lang/Object;
.source "MultiVar.java"


# instance fields
.field public global:Z

.field public index:I

.field public op:I

.field public val:LExpressions/CValue;


# direct methods
.method public constructor <init>(LApplication/CRunApp;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "app",
            "_global",
            "_double"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/MultiVar;->index:I

    .line 38
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/MultiVar;->op:I

    .line 39
    iput-boolean p2, p0, LParams/MultiVar;->global:Z

    if-eqz p3, :cond_0

    .line 41
    new-instance p2, LExpressions/CValue;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, LExpressions/CValue;-><init>(I)V

    iput-object p2, p0, LParams/MultiVar;->val:LExpressions/CValue;

    .line 42
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readADouble()D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, LExpressions/CValue;->forceDouble(D)V

    goto :goto_0

    .line 44
    :cond_0
    new-instance p2, LExpressions/CValue;

    iget-object p3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p3}, LServices/CFile;->readAInt()I

    move-result p3

    invoke-direct {p2, p3}, LExpressions/CValue;-><init>(I)V

    iput-object p2, p0, LParams/MultiVar;->val:LExpressions/CValue;

    .line 45
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, LServices/CFile;->skipBytes(I)I

    :goto_0
    return-void
.end method
