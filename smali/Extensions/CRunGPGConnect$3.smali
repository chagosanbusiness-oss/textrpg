.class LExtensions/CRunGPGConnect$3;
.super Ljava/lang/Object;
.source "CRunGPGConnect.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGConnect;->readPlayerStats()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Lcom/google/android/gms/games/AnnotatedData<",
        "Lcom/google/android/gms/games/stats/PlayerStats;",
        ">;>;"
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

    .line 975
    iput-object p1, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 4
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
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/stats/PlayerStats;",
            ">;>;)V"
        }
    .end annotation

    .line 978
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 980
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {v0}, Lcom/google/android/gms/games/AnnotatedData;->isStale()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "using cached data"

    .line 981
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 983
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/stats/PlayerStats;

    if-eqz p1, :cond_3

    .line 985
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getAverageSessionLength()F

    move-result v2

    invoke-static {v0, v2}, LExtensions/CRunGPGConnect;->access$502(LExtensions/CRunGPGConnect;F)F

    .line 986
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getDaysSinceLastPlayed()I

    move-result v2

    invoke-static {v0, v2}, LExtensions/CRunGPGConnect;->access$602(LExtensions/CRunGPGConnect;I)I

    .line 987
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getNumberOfPurchases()I

    move-result v2

    invoke-static {v0, v2}, LExtensions/CRunGPGConnect;->access$702(LExtensions/CRunGPGConnect;I)I

    .line 988
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getNumberOfSessions()I

    move-result v2

    invoke-static {v0, v2}, LExtensions/CRunGPGConnect;->access$802(LExtensions/CRunGPGConnect;I)I

    .line 989
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getSessionPercentile()F

    move-result v2

    invoke-static {v0, v2}, LExtensions/CRunGPGConnect;->access$902(LExtensions/CRunGPGConnect;F)F

    .line 990
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-interface {p1}, Lcom/google/android/gms/games/stats/PlayerStats;->getSpendPercentile()F

    move-result p1

    invoke-static {v0, p1}, LExtensions/CRunGPGConnect;->access$1002(LExtensions/CRunGPGConnect;F)F

    const-string p1, "Player stats loaded"

    .line 991
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 992
    iget-object p1, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    iget-object p1, p1, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 v0, 0x10

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    :cond_1
    const/16 v0, 0xa

    .line 996
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v2

    instance-of v2, v2, Lcom/google/android/gms/common/api/ApiException;

    if-eqz v2, :cond_2

    .line 997
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/ApiException;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result v0

    .line 999
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to fetch Stats Data status: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1000
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 999
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1001
    iget-object v0, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    const-string v2, "Error collecting statistics ..."

    invoke-static {v0, p1, v2}, LExtensions/CRunGPGConnect;->access$300(LExtensions/CRunGPGConnect;Ljava/lang/Exception;Ljava/lang/String;)V

    .line 1002
    iget-object p1, p0, LExtensions/CRunGPGConnect$3;->this$0:LExtensions/CRunGPGConnect;

    iget-object p1, p1, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_3
    :goto_0
    return-void
.end method
