.class public LRuntime/MMFRuntime$IMMResult;
.super Landroid/os/ResultReceiver;
.source "MMFRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LRuntime/MMFRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IMMResult"
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/MMFRuntime;


# direct methods
.method public constructor <init>(LRuntime/MMFRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1836
    iput-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    const/4 p1, 0x0

    .line 1837
    invoke-direct {p0, p1}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onReceiveResult(ILandroid/os/Bundle;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "r",
            "data"
        }
    .end annotation

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 1846
    :cond_0
    iget-object v1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iput-boolean p2, v1, LRuntime/MMFRuntime;->keyBoardOn:Z

    .line 1847
    iget-object v1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    const v2, 0x2dc6c0

    invoke-static {v1, v2}, LRuntime/MMFRuntime;->access$002(LRuntime/MMFRuntime;I)I

    .line 1848
    iget-object v1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    .line 1849
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1851
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunAndroid;

    iget-object v2, v2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v3, 0x16

    invoke-virtual {v2, v3, v0}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_0

    :cond_1
    if-eq p1, p2, :cond_2

    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    .line 1857
    :cond_2
    iget-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iput-boolean v0, p1, LRuntime/MMFRuntime;->keyBoardOn:Z

    .line 1858
    iget-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    const/16 p2, 0x5dc

    invoke-static {p1, p2}, LRuntime/MMFRuntime;->access$002(LRuntime/MMFRuntime;I)I

    .line 1859
    iget-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->androidObjects:Ljava/util/Set;

    .line 1860
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1862
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LExtensions/CRunAndroid;

    iget-object p2, p2, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 v1, 0x17

    invoke-virtual {p2, v1, v0}, LObjects/CExtension;->generateEvent(II)V

    goto :goto_1

    .line 1866
    :cond_3
    iget-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    invoke-static {p1}, LRuntime/MMFRuntime;->access$100(LRuntime/MMFRuntime;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iget-object p2, p2, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1867
    iget-object p1, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    invoke-static {p1}, LRuntime/MMFRuntime;->access$100(LRuntime/MMFRuntime;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    iget-object p2, p2, LRuntime/MMFRuntime;->displaySystemUIBar:Ljava/lang/Runnable;

    iget-object v0, p0, LRuntime/MMFRuntime$IMMResult;->this$0:LRuntime/MMFRuntime;

    invoke-static {v0}, LRuntime/MMFRuntime;->access$000(LRuntime/MMFRuntime;)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
