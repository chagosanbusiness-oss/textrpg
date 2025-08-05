.class LExtensions/CRunGPGCloud$3$1;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud$3;->onSuccess(Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/CRunGPGCloud$3;

.field final synthetic val$snapSHotMetada:Lcom/google/android/gms/games/snapshot/SnapshotMetadata;


# direct methods
.method constructor <init>(LExtensions/CRunGPGCloud$3;Lcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$snapSHotMetada"
        }
    .end annotation

    .line 654
    iput-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iput-object p2, p0, LExtensions/CRunGPGCloud$3$1;->val$snapSHotMetada:Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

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
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 657
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, LExtensions/CRunGPGCloud$3$1;->val$snapSHotMetada:Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    invoke-interface {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getSnapshotId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 659
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 660
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, ""

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 661
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    const/4 v1, 0x0

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$202(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 662
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1}, LExtensions/CRunGPGCloud;->access$300(LExtensions/CRunGPGCloud;)Landroid/util/SparseArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    .line 663
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 667
    :cond_0
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    const/16 v1, 0x3f3

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 668
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, "Delete Snapshot failed"

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 669
    iget-object p1, p0, LExtensions/CRunGPGCloud$3$1;->this$1:LExtensions/CRunGPGCloud$3;

    iget-object p1, p1, LExtensions/CRunGPGCloud$3;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    const-string p1, "Failed to delete Snapshot."

    .line 670
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
