.class LExtensions/CRunkclist$7;
.super LRuntime/PermissionsResultAction;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunkclist;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunkclist;

.field final synthetic val$startFolderD:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/CRunkclist;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$startFolderD"
        }
    .end annotation

    .line 810
    iput-object p1, p0, LExtensions/CRunkclist$7;->this$0:LExtensions/CRunkclist;

    iput-object p2, p0, LExtensions/CRunkclist$7;->val$startFolderD:Ljava/lang/String;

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

    const-string p1, "Storage permissions non granted..."

    .line 819
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public onGranted()V
    .locals 3

    .line 814
    iget-object v0, p0, LExtensions/CRunkclist$7;->this$0:LExtensions/CRunkclist;

    iget-object v1, p0, LExtensions/CRunkclist$7;->val$startFolderD:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, LExtensions/CRunkclist;->access$400(LExtensions/CRunkclist;Ljava/lang/String;Z)V

    return-void
.end method
