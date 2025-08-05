.class LExtensions/CRunGPGCloud$7;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud;->writeSnapshot(Lcom/google/android/gms/games/snapshot/Snapshot;)V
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

    .line 875
    iput-object p1, p0, LExtensions/CRunGPGCloud$7;->this$0:LExtensions/CRunGPGCloud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "e"
        }
    .end annotation

    .line 878
    iget-object p1, p0, LExtensions/CRunGPGCloud$7;->this$0:LExtensions/CRunGPGCloud;

    const/16 v0, 0x3f3

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$002(LExtensions/CRunGPGCloud;I)I

    .line 879
    iget-object p1, p0, LExtensions/CRunGPGCloud$7;->this$0:LExtensions/CRunGPGCloud;

    const-string v0, "Could not open Snapshot for delete."

    invoke-static {p1, v0}, LExtensions/CRunGPGCloud;->access$102(LExtensions/CRunGPGCloud;Ljava/lang/String;)Ljava/lang/String;

    .line 880
    iget-object p1, p0, LExtensions/CRunGPGCloud$7;->this$0:LExtensions/CRunGPGCloud;

    iget-object p1, p1, LExtensions/CRunGPGCloud;->ho:LObjects/CExtension;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, LObjects/CExtension;->pushEvent(II)V

    .line 881
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method
