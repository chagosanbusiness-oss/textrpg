.class LRuntime/MMFRuntime$10;
.super Ljava/lang/Object;
.source "MMFRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LRuntime/MMFRuntime;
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

    .line 2551
    iput-object p1, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2554
    iget-object v0, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->nav_flag:I

    .line 2556
    iget-object v1, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    invoke-static {v1}, LRuntime/MMFRuntime;->access$100(LRuntime/MMFRuntime;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    .line 2558
    iget-object v2, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    iget-boolean v2, v2, LRuntime/MMFRuntime;->keyBoardOn:Z

    if-nez v2, :cond_0

    .line 2559
    iget-object v2, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    invoke-static {v2}, LRuntime/MMFRuntime;->access$100(LRuntime/MMFRuntime;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 2561
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "displaySystemUIBar was:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " with flags:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LRuntime/MMFRuntime$10;->this$0:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->nav_flag:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method
