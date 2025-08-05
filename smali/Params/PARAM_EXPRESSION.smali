.class public LParams/PARAM_EXPRESSION;
.super LParams/CParamExpression;
.source "PARAM_EXPRESSION.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParamExpression;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 32
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_EXPRESSION;->comparaison:S

    .line 33
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p0, p1, v0}, LParams/PARAM_EXPRESSION;->load(LApplication/CRunApp;LServices/CFile;)V

    return-void
.end method
