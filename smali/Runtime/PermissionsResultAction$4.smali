.class LRuntime/PermissionsResultAction$4;
.super Ljava/lang/Object;
.source "PermissionsResultAction.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/PermissionsResultAction;->onResult(Ljava/lang/String;LRuntime/Permissions;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/PermissionsResultAction;

.field final synthetic val$permission:Ljava/lang/String;


# direct methods
.method constructor <init>(LRuntime/PermissionsResultAction;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$permission"
        }
    .end annotation

    .line 136
    iput-object p1, p0, LRuntime/PermissionsResultAction$4;->this$0:LRuntime/PermissionsResultAction;

    iput-object p2, p0, LRuntime/PermissionsResultAction$4;->val$permission:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 139
    iget-object v0, p0, LRuntime/PermissionsResultAction$4;->this$0:LRuntime/PermissionsResultAction;

    iget-object v1, p0, LRuntime/PermissionsResultAction$4;->val$permission:Ljava/lang/String;

    invoke-virtual {v0, v1}, LRuntime/PermissionsResultAction;->onDenied(Ljava/lang/String;)V

    return-void
.end method
