.class LRuntime/PermissionsResultAction$3;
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


# direct methods
.method constructor <init>(LRuntime/PermissionsResultAction;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 127
    iput-object p1, p0, LRuntime/PermissionsResultAction$3;->this$0:LRuntime/PermissionsResultAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 130
    iget-object v0, p0, LRuntime/PermissionsResultAction$3;->this$0:LRuntime/PermissionsResultAction;

    invoke-virtual {v0}, LRuntime/PermissionsResultAction;->onGranted()V

    return-void
.end method
