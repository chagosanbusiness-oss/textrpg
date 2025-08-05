.class public LActions/ACT_SETSAMPLEMAINPAN;
.super LActions/CAct;
.source "ACT_SETSAMPLEMAINPAN.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 32
    iget-object v0, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->soundPlayer:LApplication/CSoundPlayer;

    iget-object v1, p0, LActions/ACT_SETSAMPLEMAINPAN;->evtParams:[LParams/CParam;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, LParams/CParamExpression;

    .line 34
    invoke-virtual {p1, v1}, LRunLoop/CRun;->get_EventExpressionInt(LParams/CParamExpression;)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    .line 33
    invoke-virtual {v0, p1}, LApplication/CSoundPlayer;->setPan(F)V

    return-void
.end method
