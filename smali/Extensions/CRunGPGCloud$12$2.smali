.class LExtensions/CRunGPGCloud$12$2;
.super Ljava/lang/Object;
.source "CRunGPGCloud.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGCloud$12;->onComplete(Lcom/google/android/gms/tasks/Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 1095
    iput-object p1, p0, LExtensions/CRunGPGCloud$12$2;->this$1:LExtensions/CRunGPGCloud$12;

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

    .line 1098
    iget-object v0, p0, LExtensions/CRunGPGCloud$12$2;->this$1:LExtensions/CRunGPGCloud$12;

    iget-object v0, v0, LExtensions/CRunGPGCloud$12;->this$0:LExtensions/CRunGPGCloud;

    const-string v1, "when resolving conflict"

    invoke-virtual {v0, p1, v1}, LExtensions/CRunGPGCloud;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
