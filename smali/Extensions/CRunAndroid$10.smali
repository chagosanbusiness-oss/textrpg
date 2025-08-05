.class LExtensions/CRunAndroid$10;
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

.field final synthetic val$filename:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$filename"
        }
    .end annotation

    .line 857
    iput-object p1, p0, LExtensions/CRunAndroid$10;->this$0:LExtensions/CRunAndroid;

    iput-object p2, p0, LExtensions/CRunAndroid$10;->val$filename:Ljava/lang/String;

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

    const-string p1, "MMFRuntime"

    const-string v0, "Storage permissions non granted..."

    .line 866
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onGranted()V
    .locals 6

    .line 861
    iget-object v0, p0, LExtensions/CRunAndroid$10;->this$0:LExtensions/CRunAndroid;

    iget-object v1, p0, LExtensions/CRunAndroid$10;->val$filename:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-static/range {v0 .. v5}, LExtensions/CRunAndroid;->access$300(LExtensions/CRunAndroid;Ljava/lang/String;IIII)V

    return-void
.end method
