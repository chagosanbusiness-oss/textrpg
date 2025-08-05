.class LExtensions/CRunGPGAchievement$1;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actReadAchiev(LActions/CActExtension;)V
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
        "Lcom/google/android/gms/games/achievement/AchievementBuffer;",
        ">;>;"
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

    .line 467
    iput-object p1, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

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
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/achievement/AchievementBuffer;",
            ">;>;)V"
        }
    .end annotation

    .line 470
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 472
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    if-eqz p1, :cond_1

    .line 473
    iget-object v0, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

    invoke-static {v0}, LExtensions/CRunGPGAchievement;->access$000(LExtensions/CRunGPGAchievement;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 476
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

    invoke-static {v0, p1}, LExtensions/CRunGPGAchievement;->access$100(LExtensions/CRunGPGAchievement;Lcom/google/android/gms/games/AnnotatedData;)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 480
    :cond_2
    iget-object p1, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

    const/16 v0, 0x3ed

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$202(LExtensions/CRunGPGAchievement;I)I

    .line 481
    iget-object p1, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

    const-string v0, "Problem Reading Achievement..."

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;

    .line 482
    iget-object p1, p0, LExtensions/CRunGPGAchievement$1;->this$0:LExtensions/CRunGPGAchievement;

    iget-object p1, p1, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_1
    return-void
.end method
