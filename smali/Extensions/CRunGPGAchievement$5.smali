.class LExtensions/CRunGPGAchievement$5;
.super Ljava/lang/Object;
.source "CRunGPGAchievement.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGAchievement;->actReadAll(LActions/CActExtension;)V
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

    .line 566
    iput-object p1, p0, LExtensions/CRunGPGAchievement$5;->this$0:LExtensions/CRunGPGAchievement;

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

    .line 569
    iget-object p1, p0, LExtensions/CRunGPGAchievement$5;->this$0:LExtensions/CRunGPGAchievement;

    const/16 v0, 0x3ed

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$202(LExtensions/CRunGPGAchievement;I)I

    .line 570
    iget-object p1, p0, LExtensions/CRunGPGAchievement$5;->this$0:LExtensions/CRunGPGAchievement;

    const-string v0, "Problem Reading Achievements..."

    invoke-static {p1, v0}, LExtensions/CRunGPGAchievement;->access$302(LExtensions/CRunGPGAchievement;Ljava/lang/String;)Ljava/lang/String;

    .line 571
    iget-object p1, p0, LExtensions/CRunGPGAchievement$5;->this$0:LExtensions/CRunGPGAchievement;

    iget-object p1, p1, LExtensions/CRunGPGAchievement;->ho:LObjects/CExtension;

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method
