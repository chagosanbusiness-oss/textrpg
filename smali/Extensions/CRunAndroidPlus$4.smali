.class LExtensions/CRunAndroidPlus$4;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->LedON()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1351
    iput-object p1, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    .line 1356
    :try_start_0
    invoke-static {v0}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v0

    .line 1357
    iget-object v1, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v1, v0}, LExtensions/CRunAndroidPlus;->access$202(LExtensions/CRunAndroidPlus;Landroid/hardware/Camera;)Landroid/hardware/Camera;

    .line 1358
    iget-object v0, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V

    .line 1359
    iget-object v0, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 1360
    iget-object v0, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    const-string v1, "torch"

    .line 1361
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    .line 1362
    iget-object v1, p0, LExtensions/CRunAndroidPlus$4;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v1}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "flash ON method error in device ..."

    .line 1365
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
