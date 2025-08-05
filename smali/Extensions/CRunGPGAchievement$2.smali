.class LExtensions/CRunGPGAchievement$2;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actUnlock(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGAchievement;


# direct methods
.method constructor <init>(LExtensions/CRunGPGAchievement;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 498
    iput-object p1, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 3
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
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 501
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 503
    iget-object p1, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    iget-object p1, p1, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_1

    .line 507
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 509
    iget-object v0, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    const/16 v2, 0x3ec

    invoke-static {v0, v2}, LExtensions/CRunGPGAchievement;->access$202(LExtensions/CRunGPGAchievement;I)I

    if-eqz p1, :cond_1

    .line 511
    iget-object v0, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    invoke-static {v0, p1}, LExtensions/CRunGPGAchievement;->access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 513
    :cond_1
    iget-object p1, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    const-string v0, "Unknown error ..."

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;

    .line 514
    :goto_0
    iget-object p1, p0, LExtensions/CRunGPGAchievement$2;->this$0:LExtensions/CRunGPGAchievement;

    iget-object p1, p1, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v0, 0x5

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_1
    return-void
.end method
