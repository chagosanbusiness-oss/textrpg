.class LExtensions/CRunGPGConnect$1;
.super Ljava/lang/Object;
.source "CRunGPGConnect.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGConnect;->fillPlayerData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Lcom/google/android/gms/games/Player;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGConnect;


# direct methods
.method constructor <init>(LExtensions/CRunGPGConnect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 916
    iput-object p1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "task"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/tasks/Task<",
            "Lcom/google/android/gms/games/Player;",
            ">;)V"
        }
    .end annotation

    .line 920
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 921
    iget-object v0, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/Player;

    invoke-interface {v1}, Lcom/google/android/gms/games/Player;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LExtensions/CRunGPGConnect;->access$002(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 922
    iget-object v0, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/Player;

    invoke-interface {v1}, Lcom/google/android/gms/games/Player;->getPlayerId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LExtensions/CRunGPGConnect;->access$102(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 923
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/Player;

    invoke-interface {v0}, Lcom/google/android/gms/games/Player;->getHiResImageUrl()Ljava/lang/String;

    move-result-object v0

    .line 924
    iget-object v1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-static {v1, v0}, LExtensions/CRunGPGConnect;->access$202(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 925
    iget-object v0, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/Player;

    invoke-interface {p1}, Lcom/google/android/gms/games/Player;->getHiResImageUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, LExtensions/CRunGPGConnect;->makePlayerIcon(Landroid/net/Uri;)V

    goto :goto_0

    .line 927
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    .line 928
    iget-object v0, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    const-string v1, "Error collecting data ..."

    invoke-static {v0, p1, v1}, LExtensions/CRunGPGConnect;->access$300(LExtensions/CRunGPGConnect;Ljava/lang/Exception;Ljava/lang/String;)V

    .line 929
    iget-object p1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    const-string v0, ""

    invoke-static {p1, v0}, LExtensions/CRunGPGConnect;->access$002(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 930
    iget-object p1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-static {p1, v0}, LExtensions/CRunGPGConnect;->access$102(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 931
    iget-object p1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    invoke-static {p1, v0}, LExtensions/CRunGPGConnect;->access$202(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 932
    iget-object p1, p0, LExtensions/CRunGPGConnect$1;->this$0:LExtensions/CRunGPGConnect;

    iget-object p1, p1, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    return-void
.end method
