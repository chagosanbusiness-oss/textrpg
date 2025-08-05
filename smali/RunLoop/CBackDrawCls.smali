.class public LRunLoop/CBackDrawCls;
.super LRunLoop/CBackDraw;
.source "CBackDrawCls.java"


# instance fields
.field public color:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LRunLoop/CBackDraw;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 36
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v3, v1, LApplication/CRunApp;->gaCxWin:I

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v4, p1, LApplication/CRunApp;->gaCyWin:I

    iget v5, p0, LRunLoop/CBackDrawCls;->color:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v5}, LOpenGL/GLRenderer;->fillZone(IIIII)V

    return-void
.end method
