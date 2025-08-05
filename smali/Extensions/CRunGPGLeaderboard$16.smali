.class LExtensions/CRunGPGLeaderboard$16;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->loadScoreFromLeaderBoard(II)V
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
        "Lcom/google/android/gms/games/leaderboard/LeaderboardScore;",
        ">;>;"
    }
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

    .line 785
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "leaderboardScoreAnnotatedData"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/leaderboard/LeaderboardScore;",
            ">;)V"
        }
    .end annotation

    .line 788
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$200(LExtensions/CRunGPGLeaderboard;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 791
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 795
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayScore()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, LExtensions/CRunGPGLeaderboard;->access$1102(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 796
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayRank()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, LExtensions/CRunGPGLeaderboard;->access$1202(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 797
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, LExtensions/CRunGPGLeaderboard;->access$1302(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 798
    iget-object v1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderHiResImageUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, LExtensions/CRunGPGLeaderboard;->access$1402(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 799
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 802
    :cond_1
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    const/16 v1, 0x3e9

    invoke-static {p1, v1}, LExtensions/CRunGPGLeaderboard;->access$002(LExtensions/CRunGPGLeaderboard;I)I

    .line 803
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    const-string v1, "Invalid result"

    invoke-static {p1, v1}, LExtensions/CRunGPGLeaderboard;->access$102(LExtensions/CRunGPGLeaderboard;Ljava/lang/String;)Ljava/lang/String;

    .line 804
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$16;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v1, 0x6

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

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
            "leaderboardScoreAnnotatedData"
        }
    .end annotation

    .line 785
    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$16;->onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method
