.class LExtensions/CRunAndroid$15;
.super LRuntime/PermissionsResultAction;
.source "CRunAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroid;

.field final synthetic val$askedId:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$askedId"
        }
    .end annotation

    .line 1078
    iput-object p1, p0, LExtensions/CRunAndroid$15;->this$0:LExtensions/CRunAndroid;

    iput p2, p0, LExtensions/CRunAndroid$15;->val$askedId:I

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

    .line 1092
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LExtensions/CRunAndroid$15$2;

    invoke-direct {v0, p0}, LExtensions/CRunAndroid$15$2;-><init>(LExtensions/CRunAndroid$15;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 1081
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, LExtensions/CRunAndroid$15$1;

    invoke-direct {v1, p0}, LExtensions/CRunAndroid$15$1;-><init>(LExtensions/CRunAndroid$15;)V

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
