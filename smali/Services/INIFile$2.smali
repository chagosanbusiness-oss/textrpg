.class LServices/INIFile$2;
.super LRuntime/PermissionsResultAction;
.source "INIFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LServices/INIFile;->loadFromPermission()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LServices/INIFile;


# direct methods
.method constructor <init>(LServices/INIFile;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 517
    iput-object p1, p0, LServices/INIFile$2;->this$0:LServices/INIFile;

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

    .line 526
    iget-object p1, p0, LServices/INIFile$2;->this$0:LServices/INIFile;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LServices/INIFile;->access$102(LServices/INIFile;Z)Z

    const-string p1, "Read storage non granted... "

    .line 527
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 520
    iget-object v0, p0, LServices/INIFile$2;->this$0:LServices/INIFile;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LServices/INIFile;->access$102(LServices/INIFile;Z)Z

    .line 521
    iget-object v0, p0, LServices/INIFile$2;->this$0:LServices/INIFile;

    invoke-static {v0}, LServices/INIFile;->access$300(LServices/INIFile;)V

    return-void
.end method
