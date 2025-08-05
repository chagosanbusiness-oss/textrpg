.class LRuntime/MMFRuntime$9;
.super LRuntime/PermissionsResultAction;
.source "MMFRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->expansionFileDelivered(ZIJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/MMFRuntime;


# direct methods
.method constructor <init>(LRuntime/MMFRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2050
    iput-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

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

    .line 2072
    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LRuntime/MMFRuntime;->access$202(LRuntime/MMFRuntime;Z)Z

    .line 2074
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_0

    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-static {p1}, LRuntime/MMFRuntime;->access$200(LRuntime/MMFRuntime;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2076
    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, p1, LApplication/CRunApp;->hdr2Options:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p1, LApplication/CRunApp;->hdr2Options:I

    .line 2077
    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->sendBack()V

    .line 2078
    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->finish()V

    .line 2079
    iget-object p1, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->die()V

    :cond_0
    return-void
.end method

.method public onGranted()V
    .locals 3

    .line 2054
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LRuntime/MMFRuntime;->access$202(LRuntime/MMFRuntime;Z)Z

    .line 2055
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-nez v0, :cond_2

    .line 2056
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    instance-of v0, v0, Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 2057
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iget-object v2, v0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 2058
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    iput-object v1, v0, LRuntime/MMFRuntime;->receiver:Landroid/content/BroadcastReceiver;

    .line 2061
    :cond_0
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-static {v0}, LRuntime/MMFRuntime;->access$300(LRuntime/MMFRuntime;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-static {v0}, LRuntime/MMFRuntime;->access$300(LRuntime/MMFRuntime;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    instance-of v0, v0, Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 2062
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-static {v0}, LRuntime/MMFRuntime;->access$300(LRuntime/MMFRuntime;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    invoke-virtual {v0, v2}, LRuntime/MMFRuntime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 2063
    iget-object v0, p0, LRuntime/MMFRuntime$9;->this$0:LRuntime/MMFRuntime;

    invoke-static {v0, v1}, LRuntime/MMFRuntime;->access$302(LRuntime/MMFRuntime;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    .line 2065
    :cond_1
    invoke-static {}, LRuntime/MMFRuntime;->doRestart()V

    :cond_2
    return-void
.end method
