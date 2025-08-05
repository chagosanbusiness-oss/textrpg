.class public LActions/ACT_MENUDEACTIVATE;
.super LActions/CAct;
.source "ACT_MENUDEACTIVATE.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LActions/CAct;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 32
    iget-object p1, p0, LActions/ACT_MENUDEACTIVATE;->evtParams:[LParams/CParam;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    check-cast p1, LParams/PARAM_INT;

    return-void
.end method
