.class LExtensions/CRunGPGCloud$8;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->writeSnapshot(Lcom/google/android/gms/games/snapshot/Snapshot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Lcom/google/android/gms/games/snapshot/SnapshotMetadata;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGCloud;

.field final synthetic val$metadataChange:Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud;Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$metadataChange"
        }
    .end annotation

    .line 860
    iput-object p1, p0, LExtensions/CRunGPGCloud$8;->this$0:LExtensions/CRunGPGCloud;

    iput-object p2, p0, LExtensions/CRunGPGCloud$8;->val$metadataChange:Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;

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
            "Lcom/google/android/gms/games/snapshot/SnapshotMetadata;",
            ">;)V"
        }
    .end annotation

    .line 863
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 864
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    invoke-interface {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getDescription()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunGPGCloud$8;->val$metadataChange:Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;

    invoke-interface {v1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataChange;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, " Ok done .."

    .line 865
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 866
    iget-object p1, p0, LExtensions/CRunGPGCloud$8;->this$0:LExtensions/CRunGPGCloud;

    const/4 v0, 0x0

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 867
    iget-object p1, p0, LExtensions/CRunGPGCloud$8;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, ""

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 868
    iget-object p1, p0, LExtensions/CRunGPGCloud$8;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    :cond_0
    const-string v0, " when writing failed"

    .line 871
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 872
    iget-object v0, p0, LExtensions/CRunGPGCloud$8;->this$0:LExtensions/CRunGPGCloud;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    const-string v1, "Error when writing ..."

    invoke-virtual {v0, p1, v1}, LExtensions/CRunGPGCloud;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
