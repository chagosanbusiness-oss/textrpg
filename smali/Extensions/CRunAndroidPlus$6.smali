.class LExtensions/CRunAndroidPlus$6;
.super LRuntime/PermissionsResultAction;
.source "CRunAndroidPlus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->actFlashLight(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;

.field final synthetic val$enable:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$enable"
        }
    .end annotation

    .line 1414
    iput-object p1, p0, LExtensions/CRunAndroidPlus$6;->this$0:LExtensions/CRunAndroidPlus;

    iput p2, p0, LExtensions/CRunAndroidPlus$6;->val$enable:I

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    const-string p1, "Camera permission on granted... "

    .line 1433
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public onGranted()V
    .locals 3

    .line 1418
    :try_start_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus$6;->this$0:LExtensions/CRunAndroidPlus;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LExtensions/CRunAndroidPlus;->access$302(LExtensions/CRunAndroidPlus;Z)Z

    .line 1419
    iget v0, p0, LExtensions/CRunAndroidPlus$6;->val$enable:I

    if-eqz v0, :cond_0

    .line 1420
    iget-object v0, p0, LExtensions/CRunAndroidPlus$6;->this$0:LExtensions/CRunAndroidPlus;

    invoke-virtual {v0}, LExtensions/CRunAndroidPlus;->LedON()V

    goto :goto_0

    .line 1422
    :cond_0
    iget-object v0, p0, LExtensions/CRunAndroidPlus$6;->this$0:LExtensions/CRunAndroidPlus;

    invoke-virtual {v0}, LExtensions/CRunAndroidPlus;->LedOFF()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1426
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
