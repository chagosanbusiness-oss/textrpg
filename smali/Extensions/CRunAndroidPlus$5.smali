.class LExtensions/CRunAndroidPlus$5;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->LedOFF()V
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

    .line 1388
    iput-object p1, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1393
    :try_start_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    const-string v1, "off"

    .line 1394
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    .line 1395
    iget-object v1, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v1}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 1396
    iget-object v0, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V

    .line 1397
    iget-object v0, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$200(LExtensions/CRunAndroidPlus;)Landroid/hardware/Camera;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V

    .line 1398
    iget-object v0, p0, LExtensions/CRunAndroidPlus$5;->this$0:LExtensions/CRunAndroidPlus;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/CRunAndroidPlus;->access$202(LExtensions/CRunAndroidPlus;Landroid/hardware/Camera;)Landroid/hardware/Camera;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "flash OFF method error in device ..."

    .line 1401
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
