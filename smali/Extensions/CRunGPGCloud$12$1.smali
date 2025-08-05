.class LExtensions/CRunGPGCloud$12$1;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud$12;->onComplete(Lcom/google/android/gms/tasks/Task;)V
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
.field final synthetic this$1:LExtensions/CRunGPGCloud$12;


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 1100
    iput-object p1, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;)V
    .locals 3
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

    .line 1103
    iget-object v0, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    iget-object v0, v0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    iget-object v1, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    iget v1, v1, LExtensions/CRunGPGCloud$12;->val$requestCode:I

    iget-object v2, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    iget v2, v2, LExtensions/CRunGPGCloud$12;->val$retryCount:I

    invoke-virtual {v0, v1, p1, v2}, LExtensions/CRunGPGCloud;->processSnapshotOpenResult(ILcom/google/android/gms/games/SnapshotsClient$DataOrConflict;I)Lcom/google/android/gms/games/snapshot/Snapshot;

    move-result-object p1

    .line 1106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resolved snapshot conflict - snapshot is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 1111
    new-instance v0, Landroid/content/Intent;

    const-string v1, ""

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1113
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getMetadata()Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    move-result-object p1

    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->freeze()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    const-string v1, "snapshotmeta"

    .line 1112
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1114
    iget-object p1, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    iget-object p1, p1, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    iget-object v1, p0, LExtensions/CRunGPGCloud$12$1;->this$1:LExtensions/CRunGPGCloud$12;

    iget v1, v1, LExtensions/CRunGPGCloud$12;->val$requestCode:I

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2, v0}, LExtensions/CRunGPGCloud;->onActivityResult(IILandroid/content/Intent;)V

    :cond_0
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

    .line 1100
    check-cast p1, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud$12$1;->onSuccess(Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;)V

    return-void
.end method
