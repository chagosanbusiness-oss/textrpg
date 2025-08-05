.class LExtensions/CRunGPGCloud$4;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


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
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "[B>;"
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

    .line 763
    iput-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 1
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
            "[B>;)V"
        }
    .end annotation

    .line 767
    iget-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    if-eqz p1, :cond_0

    iget-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {p1}, LServices/CustomProgressDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 768
    iget-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    invoke-virtual {p1}, LServices/CustomProgressDialog;->dismiss()V

    .line 770
    iget-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    const/4 v0, 0x0

    iput-object v0, p1, LExtensions/CRunGPGCloud;->mLoadingDialog:LServices/CustomProgressDialog;

    .line 771
    iget-object p1, p0, LExtensions/CRunGPGCloud$4;->this$0:LExtensions/CRunGPGCloud;

    invoke-static {p1}, LExtensions/CRunGPGCloud;->access$500(LExtensions/CRunGPGCloud;)V

    :cond_0
    return-void
.end method
