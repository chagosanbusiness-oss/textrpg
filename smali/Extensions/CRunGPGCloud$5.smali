.class LExtensions/CRunGPGCloud$5;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/Continuation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->loadFromSnapshot(Lcom/google/android/gms/games/snapshot/SnapshotMetadata;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/Continuation<",
        "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
        "Lcom/google/android/gms/games/snapshot/Snapshot;",
        ">;[B>;"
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

    .line 740
    iput-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic then(Lcom/google/android/gms/tasks/Task;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "task"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 740
    invoke-virtual {p0, p1}, LExtensions/CRunGPGCloud$5;->then(Lcom/google/android/gms/tasks/Task;)[B

    move-result-object p1

    return-object p1
.end method

.method public then(Lcom/google/android/gms/tasks/Task;)[B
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
            "Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict<",
            "Lcom/google/android/gms/games/snapshot/Snapshot;",
            ">;>;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 743
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;

    invoke-virtual {p1}, Lcom/google/android/gms/games/SnapshotsClient$DataOrConflict;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 747
    :try_start_0
    iget-object v1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    new-instance v2, Ljava/lang/String;

    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getSnapshotContents()Lcom/google/android/gms/games/snapshot/SnapshotContents;

    move-result-object p1

    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotContents;->readFully()[B

    move-result-object p1

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v1, v2}, LExtensions/CRunGPGCloud;->access$602(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 748
    iget-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 749
    iget-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, ""

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 750
    iget-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 752
    iget-object v1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    const/16 v2, 0x3ec

    invoke-static {v1, v2}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 753
    iget-object v1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    const-string v2, "Snapshot can not be read"

    invoke-static {v1, v2}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 754
    iget-object v1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    iget-object v1, v1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v2, 0x5

    invoke-virtual {v1, v2, v0}, LObjects/CExtension;->pushEvent(II)V

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error while reading snapshot contents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 759
    :cond_0
    :goto_0
    iget-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {p1}, LServices/CustomProgressDialog;->dismiss()V

    .line 760
    iget-object p1, p0, LExtensions/CRunGPGCloud$5;->this$0:LExtensions/CRunGPGCloud;

    const/4 v0, 0x0

    iput-object v0, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    return-object v0
.end method
