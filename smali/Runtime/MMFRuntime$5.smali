.class LRuntime/MMFRuntime$5;
.super Landroid/content/BroadcastReceiver;
.source "MMFRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->onResume()V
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

    .line 1239
    iput-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "intent"
        }
    .end annotation

    .line 1243
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, LRuntime/MMFRuntime;->batteryLevel:I

    .line 1244
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    const-string v0, "status"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, LRuntime/MMFRuntime;->batteryStatus:I

    .line 1245
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    const-string v0, "plugged"

    const v2, -0x21524111

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, LRuntime/MMFRuntime;->batteryPlugged:I

    .line 1246
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    const-string v0, "health"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, LRuntime/MMFRuntime;->batteryHealth:I

    .line 1247
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    const-string v0, "scale"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    iput p2, p1, LRuntime/MMFRuntime;->batteryScale:I

    .line 1249
    iget-object p1, p0, LRuntime/MMFRuntime$5;->this$0:LRuntime/MMFRuntime;

    iput-boolean v1, p1, LRuntime/MMFRuntime;->batteryReceived:Z

    return-void
.end method
