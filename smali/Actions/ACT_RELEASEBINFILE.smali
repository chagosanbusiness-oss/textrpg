.class public LActions/ACT_RELEASEBINFILE;
.super LActions/CAct;
.source "ACT_RELEASEBINFILE.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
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
    iget-object v0, p0, LActions/ACT_RELEASEBINFILE;->evtParams:[LParams/CParam;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, LParams/CParamExpression;

    invoke-virtual {p1, v0}, LRunLoop/CRun;->get_EventExpressionString(LParams/CParamExpression;)Ljava/lang/String;

    move-result-object v0

    .line 34
    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {p1, v0}, LApplication/CRunApp;->getEmbeddedFile(Ljava/lang/String;)LApplication/CEmbeddedFile;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-virtual {p1}, LApplication/CEmbeddedFile;->deleteExtracted()V

    return-void
.end method
