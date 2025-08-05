.class LExtensions/CRunGPGCloud$12;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->resolveSnapshotConflict(ILjava/lang/String;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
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

.field final synthetic val$conflictId:Ljava/lang/String;

.field final synthetic val$requestCode:I

.field final synthetic val$retryCount:I


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$conflictId",
            "val$requestCode",
            "val$retryCount"
        }
    .end annotation

    .line 1090
    iput-object p1, p0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    iput-object p2, p0, LExtensions/CRunGPGCloud$12;->val$conflictId:Ljava/lang/String;

    iput p3, p0, LExtensions/CRunGPGCloud$12;->val$requestCode:I

    iput p4, p0, LExtensions/CRunGPGCloud$12;->val$retryCount:I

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

    .line 1093
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1094
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;

    invoke-virtual {p1}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getConflict()Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/games/SnapshotsClient$SnapshotConflict;->getSnapshot()Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object p1

    .line 1095
    iget-object v0, p0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {v0}, LExtensions/CRunGPGCloud;->access$400(LExtensions/CRunGPGCloud;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunGPGCloud$12;->val$conflictId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/google/android/gms/games/SnapshotsClient;->resolveConflict(Ljava/lang/String;Lcom/google/android/gms/games/snapshot/Snapshot;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {v0}, LExtensions/CRunGPGCloud;->access$1000(LExtensions/CRunGPGCloud;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGCloud$12$2;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$12$2;-><init>(LExtensions/CRunGPGCloud$12;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object v0, p0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    .line 1100
    invoke-static {v0}, LExtensions/CRunGPGCloud;->access$1000(LExtensions/CRunGPGCloud;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, LExtensions/CRunGPGCloud$12$1;

    invoke-direct {v1, p0}, LExtensions/CRunGPGCloud$12$1;-><init>(LExtensions/CRunGPGCloud$12;)V

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    :cond_0
    return-void
.end method
