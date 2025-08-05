.class LExtensions/CRunGPGCloud$13;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->resolveSnapshotConflict(ILjava/lang/String;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 1085
    iput-object p1, p0, LExtensions/CRunGPGCloud$13;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "e"
        }
    .end annotation

    .line 1088
    iget-object v0, p0, LExtensions/CRunGPGCloud$13;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, "Failed to open for resolving ..."

    invoke-virtual {v0, p1, v1}, LExtensions/CRunGPGCloud;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
