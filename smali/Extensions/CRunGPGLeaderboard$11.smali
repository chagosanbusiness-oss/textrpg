.class LExtensions/CRunGPGLeaderboard$11;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actSubmitScoreCurrency(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGLeaderboard;


# direct methods
.method constructor <init>(LExtensions/CRunGPGLeaderboard;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 725
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$11;->this$0:LExtensions/CRunGPGLeaderboard;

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

    .line 728
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$11;->this$0:LExtensions/CRunGPGLeaderboard;

    const/16 v1, 0x3ec

    invoke-static {v0, v1}, LExtensions/CRunGPGLeaderboard;->access$002(LExtensions/CRunGPGLeaderboard;I)I

    .line 729
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$11;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, LExtensions/CRunGPGLeaderboard;->access$102(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 730
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$11;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method
