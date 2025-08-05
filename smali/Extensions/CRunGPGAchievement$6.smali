.class LExtensions/CRunGPGAchievement$6;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actReadAll(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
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

    .line 557
    iput-object p1, p0, LExtensions/CRunGPGAchievement$6;->this$0:LExtensions/CRunGPGAchievement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "achievementBufferAnnotatedData"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/achievement/AchievementBuffer;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 560
    iget-object v0, p0, LExtensions/CRunGPGAchievement$6;->this$0:LExtensions/CRunGPGAchievement;

    invoke-static {v0}, LExtensions/CRunGPGAchievement;->access$000(LExtensions/CRunGPGAchievement;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 563
    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGAchievement$6;->this$0:LExtensions/CRunGPGAchievement;

    invoke-static {v0, p1}, LExtensions/CRunGPGAchievement;->access$100(LExtensions/CRunGPGAchievement;Lcom/google/android/gms/games/AnnotatedData;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "achievementBufferAnnotatedData"
        }
    .end annotation

    .line 557
    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGAchievement$6;->onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method
