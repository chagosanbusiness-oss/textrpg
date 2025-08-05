.class LExtensions/CRunAndroid$2;
.super LRuntime/PermissionsResultAction;
.source "CRunAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid;->handleRunObject()I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroid;


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 228
    iput-object p1, p0, LExtensions/CRunAndroid$2;->this$0:LExtensions/CRunAndroid;

    invoke-direct {p0}, LRuntime/PermissionsResultAction;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "permission"
        }
    .end annotation

    .line 240
    iget-object p1, p0, LExtensions/CRunAndroid$2;->this$0:LExtensions/CRunAndroid;

    iget-object p1, p1, LExtensions/CRunAndroid;->logTag:Ljava/lang/String;

    const-string v0, "Phone Status permission non granted..."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 232
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, LExtensions/CRunAndroid$2;->this$0:LExtensions/CRunAndroid;

    invoke-static {v0}, LExtensions/CRunAndroid;->access$100(LExtensions/CRunAndroid;)V

    .line 234
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "android.permission.GET_ACCOUNTS"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->hasManifestPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 235
    iget-object v0, p0, LExtensions/CRunAndroid$2;->this$0:LExtensions/CRunAndroid;

    invoke-static {v0}, LExtensions/CRunAndroid;->access$200(LExtensions/CRunAndroid;)V

    :cond_1
    return-void
.end method
