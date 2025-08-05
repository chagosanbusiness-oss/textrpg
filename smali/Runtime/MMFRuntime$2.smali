.class LRuntime/MMFRuntime$2;
.super Landroid/content/BroadcastReceiver;
.source "MMFRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->onCreate(Landroid/os/Bundle;)V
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

    .line 622
    iput-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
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

    .line 627
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Receiving a menu appearing "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 628
    sget-boolean p1, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "tv.ouya.intent.action.OUYA_MENU_APPEARING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 629
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    if-eqz p1, :cond_0

    .line 630
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 632
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunOUYA;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExtensions/CRunOUYA;->OnSystemTapped(I)V

    goto :goto_0

    .line 637
    :cond_0
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz p1, :cond_1

    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz p1, :cond_1

    .line 638
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    const/4 v0, -0x2

    iput-short v0, p1, LRunLoop/CRun;->rhQuit:S

    .line 641
    :cond_1
    sget-boolean p1, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u001ctv.ouya.intent.category.GAME"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 642
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    if-eqz p1, :cond_2

    .line 643
    iget-object p1, p0, LRuntime/MMFRuntime$2;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 645
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LExtensions/CRunOUYA;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, LExtensions/CRunOUYA;->OnSystemTapped(I)V

    goto :goto_1

    :cond_2
    return-void
.end method
