.class LExtensions/CRunGPGCloud$9;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->saveSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
        "Lcom/google/android/gms/games/snapshot/Snapshot;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGCloud;


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 912
    iput-object p1, p0, LExtensions/CRunGPGCloud$9;->this$0:LExtensions/CRunGPGCloud;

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
            "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;>;)V"
        }
    .end annotation

    .line 915
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 916
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;

    invoke-virtual {p1}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    .line 917
    iget-object v0, p0, LExtensions/CRunGPGCloud$9;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {v0, p1}, LExtensions/CRunGPGCloud;->access$700(LExtensions/CRunGPGCloud;Lcom/google/android/gms/games/snapshot/Snapshot;)V

    goto :goto_0

    .line 920
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGCloud$9;->this$0:LExtensions/CRunGPGCloud;

    const/16 v0, 0x3ec

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 921
    iget-object p1, p0, LExtensions/CRunGPGCloud$9;->this$0:LExtensions/CRunGPGCloud;

    const-string v0, "Snapshot error opening"

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 922
    iget-object p1, p0, LExtensions/CRunGPGCloud$9;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    return-void
.end method
