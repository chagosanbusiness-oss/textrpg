.class Lcom/clickteam/special/CTSignInClient$2;
.super Ljava/lang/Object;
.source "CTSignInClient.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/clickteam/special/CTSignInClient;->signOut()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/clickteam/special/CTSignInClient;


# direct methods
.method constructor <init>(Lcom/clickteam/special/CTSignInClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/clickteam/special/CTSignInClient$2;->this$0:Lcom/clickteam/special/CTSignInClient;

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
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 238
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "signOut(): success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Void;

    invoke-static {p1}, Lcom/clickteam/special/CTSignInClient;->onSignOutComplete(Ljava/lang/Void;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    const-string v0, "signOut() failed!"

    .line 242
    invoke-static {v0, p1}, Lcom/clickteam/special/CTSignInClient;->onSignError(Ljava/lang/String;I)V

    .line 244
    :goto_0
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->onSignDisconnected()V

    return-void
.end method
