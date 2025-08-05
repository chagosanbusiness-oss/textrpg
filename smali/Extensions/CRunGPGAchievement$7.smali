.class LExtensions/CRunGPGAchievement$7;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actDisplayUI(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 592
    iput-object p1, p0, LExtensions/CRunGPGAchievement$7;->this$0:LExtensions/CRunGPGAchievement;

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

    .line 595
    iget-object v0, p0, LExtensions/CRunGPGAchievement$7;->this$0:LExtensions/CRunGPGAchievement;

    const-string v1, "Problem when about to display achievements"

    invoke-virtual {v0, p1, v1}, LExtensions/CRunGPGAchievement;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
