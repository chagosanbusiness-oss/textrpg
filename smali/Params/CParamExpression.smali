.class public abstract LParams/CParamExpression;
.super LParams/CParam;
.source "CParamExpression.java"


# instance fields
.field public comparaison:S

.field public tokens:[LExpressions/CExp;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, LParams/CParam;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    return-void
.end method


# virtual methods
.method public abstract load(LApplication/CRunApp;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation
.end method

.method public load(LApplication/CRunApp;LServices/CFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "app",
            "file"
        }
    .end annotation

    .line 36
    invoke-virtual {p2}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    add-int/lit8 v3, v3, 0x1

    .line 45
    invoke-virtual {p2}, LServices/CFile;->readAInt()I

    move-result v4

    if-nez v4, :cond_2

    .line 59
    invoke-virtual {p2, v0, v1}, LServices/CFile;->seek(J)V

    .line 60
    new-array v0, v3, [LExpressions/CExp;

    iput-object v0, p0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    :goto_1
    if-ge v2, v3, :cond_1

    .line 64
    iget-object v0, p0, LParams/CParamExpression;->tokens:[LExpressions/CExp;

    invoke-static {p1, p2}, LExpressions/CExp;->create(LApplication/CRunApp;LServices/CFile;)LExpressions/CExp;

    move-result-object v1

    aput-object v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void

    .line 50
    :cond_2
    invoke-virtual {p2}, LServices/CFile;->readAShort()S

    move-result v4

    const/4 v5, 0x6

    if-le v4, v5, :cond_0

    add-int/lit8 v4, v4, -0x6

    .line 53
    invoke-virtual {p2, v4}, LServices/CFile;->skipBytes(I)I

    goto :goto_0
.end method
