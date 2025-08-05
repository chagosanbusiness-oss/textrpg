.class LServices/INIFile$1;
.super LRuntime/PermissionsResultAction;
.source "INIFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LServices/INIFile;->saveFromPermision()Z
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

    .line 318
    iput-object p1, p0, LServices/INIFile$1;->this$0:LServices/INIFile;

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

    .line 327
    iget-object p1, p0, LServices/INIFile$1;->this$0:LServices/INIFile;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LServices/INIFile;->access$102(LServices/INIFile;Z)Z

    .line 328
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-le p1, v0, :cond_0

    .line 329
    iget-object p1, p0, LServices/INIFile$1;->this$0:LServices/INIFile;

    invoke-virtual {p1}, LServices/INIFile;->save()Z

    move-result v0

    invoke-static {p1, v0}, LServices/INIFile;->access$202(LServices/INIFile;Z)Z

    :cond_0
    return-void
.end method

.method public onGranted()V
    .locals 2

    .line 321
    iget-object v0, p0, LServices/INIFile$1;->this$0:LServices/INIFile;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LServices/INIFile;->access$102(LServices/INIFile;Z)Z

    .line 322
    iget-object v0, p0, LServices/INIFile$1;->this$0:LServices/INIFile;

    invoke-virtual {v0}, LServices/INIFile;->save()Z

    move-result v1

    invoke-static {v0, v1}, LServices/INIFile;->access$202(LServices/INIFile;Z)Z

    return-void
.end method
