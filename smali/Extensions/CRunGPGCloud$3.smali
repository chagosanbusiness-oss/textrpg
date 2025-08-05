.class LExtensions/CRunGPGCloud$3;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->deleteSnapshot(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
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

    .line 650
    iput-object p1, p0, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "snapshotDataOrConflict"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;)V"
        }
    .end annotation

    .line 653
    invoke-virtual {p1}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getMetadata()Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    move-result-object p1

    .line 654
    iget-object v0, p0, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {v0}, LExtensions/CRunGPGCloud;->access$400(LExtensions/CRunGPGCloud;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/google/android/gms/games/SnapshotsClient;->delete(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGCloud$3$1;

    invoke-direct {v1, p0, p1}, LExtensions/CRunGPGCloud$3$1;-><init>(LExtensions/CRunGPGCloud$3;Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "snapshotDataOrConflict"
        }
    .end annotation

    .line 650
    check-cast p1, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud$3;->onSuccess(Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;)V

    return-void
.end method
