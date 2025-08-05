.class Lcom/clickteam/special/CTSignInClient$1;
.super Ljava/lang/Object;
.source "CTSignInClient.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/clickteam/special/CTSignInClient;->signInSilently()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;",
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

    .line 176
    iput-object p1, p0, Lcom/clickteam/special/CTSignInClient$1;->this$0:Lcom/clickteam/special/CTSignInClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 5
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
            "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;",
            ">;)V"
        }
    .end annotation

    .line 179
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 180
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "signInSilently(): success"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    invoke-static {p1, v1}, Lcom/clickteam/special/CTSignInClient;->onSignInComplete(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;I)V

    goto :goto_1

    .line 184
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signInSilently(): failure"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const-class v0, Lcom/google/android/gms/common/api/ApiException;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->getResult(Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/google/android/gms/common/api/ApiException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 188
    iget-object v0, p0, Lcom/clickteam/special/CTSignInClient$1;->this$0:Lcom/clickteam/special/CTSignInClient;

    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->access$100()Lcom/clickteam/special/CTSignInClient;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/clickteam/special/CTSignInClient;->errorMessage(Lcom/google/android/gms/common/api/ApiException;)Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    move-result-object p1

    iput-object p1, v0, Lcom/clickteam/special/CTSignInClient;->errMsg:Lcom/clickteam/special/CTSignInClient$ErrorStatus;

    :goto_0
    const-string p1, "When signing silently"

    .line 190
    invoke-static {p1, v1}, Lcom/clickteam/special/CTSignInClient;->onSignError(Ljava/lang/String;I)V

    .line 191
    invoke-static {}, Lcom/clickteam/special/CTSignInClient;->onSignDisconnected()V

    :goto_1
    return-void
.end method
