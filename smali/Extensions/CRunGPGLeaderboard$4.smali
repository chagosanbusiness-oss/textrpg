.class LExtensions/CRunGPGLeaderboard$4;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actReadCenterScoreLB(LActions/CActExtension;)V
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
        "Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;",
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

    .line 548
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "leaderboardScoresAnnotatedData"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 551
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$200(LExtensions/CRunGPGLeaderboard;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    return-void

    .line 554
    :cond_2
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$500(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 556
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;

    invoke-virtual {p1}, Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;->getScores()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object p1

    .line 557
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v1

    invoke-static {v0, v1}, LExtensions/CRunGPGLeaderboard;->access$602(LExtensions/CRunGPGLeaderboard;I)I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 558
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 559
    new-instance v2, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {v2, v3}, LExtensions/CRunGPGLeaderboard$LBScore;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 560
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayRank()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayRankScore:Ljava/lang/String;

    .line 561
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayScore()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayScoreScore:Ljava/lang/String;

    .line 562
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderDisplayName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayNameScore:Ljava/lang/String;

    .line 563
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderIconImageUrl()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayIconScore:Ljava/lang/String;

    .line 564
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getRank()J

    move-result-wide v3

    iput-wide v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBRankScore:J

    .line 565
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getRawScore()J

    move-result-wide v3

    iput-wide v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBRawScoreScore:J

    .line 566
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreTag()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBTag:Ljava/lang/String;

    .line 567
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getTimestampMillis()J

    move-result-wide v3

    iput-wide v3, v2, LExtensions/CRunGPGLeaderboard$LBScore;->LBTimeScore:J

    .line 568
    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v3}, LExtensions/CRunGPGLeaderboard;->access$500(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 570
    :cond_3
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$4;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "leaderboardScoresAnnotatedData"
        }
    .end annotation

    .line 548
    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$4;->onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method
