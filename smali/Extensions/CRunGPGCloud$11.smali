.class LExtensions/CRunGPGCloud$11;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->readSnapshots()V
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
        "Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;",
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

    .line 940
    iput-object p1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 6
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
            "Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;",
            ">;>;)V"
        }
    .end annotation

    .line 943
    iget-object v0, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    iget-object v0, v0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    iget-object v0, v0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {v0}, LServices/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 944
    iget-object v0, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    iget-object v0, v0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {v0}, LServices/CustomProgressDialog;->dismiss()V

    .line 945
    iget-object v0, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    const/4 v1, 0x0

    iput-object v1, v0, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    .line 948
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_1

    .line 949
    iget-object v0, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    invoke-static {v0, p1}, LExtensions/CRunGPGCloud;->access$800(LExtensions/CRunGPGCloud;Ljava/lang/Exception;)V

    goto/16 :goto_1

    .line 951
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    .line 953
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->isStale()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "The selected snapshot result was stale!"

    .line 954
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 957
    :cond_2
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;

    if-eqz v0, :cond_4

    .line 959
    iget-object v1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;

    invoke-virtual {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;->getCount()I

    move-result p1

    invoke-static {v1, p1}, LExtensions/CRunGPGCloud;->access$902(LExtensions/CRunGPGCloud;I)I

    .line 960
    iget-object p1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1}, LExtensions/CRunGPGCloud;->access$300(LExtensions/CRunGPGCloud;)Landroid/util/SparseArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    .line 962
    invoke-virtual {v0}, Lcom/google/android/gms/games/snapshot/SnapshotMetadataBuffer;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 963
    new-instance v3, LExtensions/CRunGPGCloud$SnapValue;

    iget-object v4, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {v3, v4}, LExtensions/CRunGPGCloud$SnapValue;-><init>(LExtensions/CRunGPGCloud;)V

    .line 964
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getUniqueName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LExtensions/CRunGPGCloud$SnapValue;->FileName:Ljava/lang/String;

    .line 965
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getTitle()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LExtensions/CRunGPGCloud$SnapValue;->Title:Ljava/lang/String;

    .line 966
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getDescription()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LExtensions/CRunGPGCloud$SnapValue;->Description:Ljava/lang/String;

    .line 967
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getOwner()Lcom/google/android/gms/games/Player;

    move-result-object v4

    invoke-interface {v4}, Lcom/google/android/gms/games/Player;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LExtensions/CRunGPGCloud$SnapValue;->Player:Ljava/lang/String;

    .line 968
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getLastModifiedTimestamp()J

    move-result-wide v4

    iput-wide v4, v3, LExtensions/CRunGPGCloud$SnapValue;->LastModify:J

    .line 969
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getPlayedTime()J

    move-result-wide v4

    iput-wide v4, v3, LExtensions/CRunGPGCloud$SnapValue;->PlayedTime:J

    .line 970
    invoke-interface {v2}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getCoverImageUrl()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, LExtensions/CRunGPGCloud$SnapValue;->Icon:Ljava/lang/String;

    .line 971
    iget-object v2, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {v2}, LExtensions/CRunGPGCloud;->access$300(LExtensions/CRunGPGCloud;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 974
    :cond_3
    iget-object p1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 975
    iget-object p1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, ""

    invoke-static {p1, v1}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 976
    iget-object p1, p0, LExtensions/CRunGPGCloud$11;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    invoke-virtual {p1, v0, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_4
    :goto_1
    return-void
.end method
