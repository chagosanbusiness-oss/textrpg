.class public LActions/ACT_ENDGAME;
.super LActions/CAct;
.source "ACT_ENDGAME.java"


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
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    or-int/lit16 v1, v1, 0x400

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    const/4 v0, -0x2

    .line 34
    iput-short v0, p1, LRunLoop/CRun;->rhQuit:S

    return-void
.end method
