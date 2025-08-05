.class LExtensions/CRunGPGLeaderboard$6;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actReadTopScoreLB(LActions/CActExtension;)V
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
.field private currentBufferSize:I

.field private remaining:I

.field final synthetic this$0:LExtensions/CRunGPGLeaderboard;

.field final synthetic val$maxRequest:I


# direct methods
.method constructor <init>(LExtensions/CRunGPGLeaderboard;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$maxRequest"
        }
    .end annotation

    .line 610
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    iput p2, p0, LExtensions/CRunGPGLeaderboard$6;->val$maxRequest:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 611
    iput p1, p0, LExtensions/CRunGPGLeaderboard$6;->currentBufferSize:I

    .line 612
    iput p2, p0, LExtensions/CRunGPGLeaderboard$6;->remaining:I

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

    if-eqz p1, :cond_5

    .line 616
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$200(LExtensions/CRunGPGLeaderboard;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 619
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;

    invoke-virtual {p1}, Lcom/google/android/gms/games/LeaderboardsClient$LeaderboardScores;->getScores()Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;

    move-result-object p1

    .line 621
    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v0

    iget v1, p0, LExtensions/CRunGPGLeaderboard$6;->currentBufferSize:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v0

    iget v1, p0, LExtensions/CRunGPGLeaderboard$6;->val$maxRequest:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 641
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGLeaderboard$6;->currentBufferSize:I

    .line 642
    iget v1, p0, LExtensions/CRunGPGLeaderboard$6;->remaining:I

    sub-int/2addr v1, v0

    iput v1, p0, LExtensions/CRunGPGLeaderboard$6;->remaining:I

    const/4 v0, 0x1

    .line 643
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, LExtensions/CRunGPGLeaderboard$6;->remaining:I

    .line 644
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$900(LExtensions/CRunGPGLeaderboard;)Lcom/google/android/gms/games/LeaderboardsClient;

    move-result-object v0

    iget v1, p0, LExtensions/CRunGPGLeaderboard$6;->remaining:I

    const/16 v3, 0x19

    if-le v1, v3, :cond_2

    const/16 v1, 0x19

    :cond_2
    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/games/LeaderboardsClient;->loadMoreScores(Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;II)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    goto/16 :goto_2

    :cond_3
    :goto_0
    const/4 v0, 0x0

    .line 623
    :goto_1
    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 624
    new-instance v1, LExtensions/CRunGPGLeaderboard$LBScore;

    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {v1, v3}, LExtensions/CRunGPGLeaderboard$LBScore;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 625
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayRank()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayRankScore:Ljava/lang/String;

    .line 626
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getDisplayScore()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayScoreScore:Ljava/lang/String;

    .line 627
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderDisplayName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayNameScore:Ljava/lang/String;

    .line 628
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreHolderIconImageUrl()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBDisplayIconScore:Ljava/lang/String;

    .line 629
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getRank()J

    move-result-wide v3

    iput-wide v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBRankScore:J

    .line 630
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getRawScore()J

    move-result-wide v3

    iput-wide v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBRawScoreScore:J

    .line 631
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getScoreTag()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBTag:Ljava/lang/String;

    .line 632
    invoke-virtual {p1, v0}, Lcom/google/android/gms/games/leaderboard/LeaderboardScoreBuffer;->get(I)Lcom/google/android/gms/games/leaderboard/LeaderboardScore;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/LeaderboardScore;->getTimestampMillis()J

    move-result-wide v3

    iput-wide v3, v1, LExtensions/CRunGPGLeaderboard$LBScore;->LBTimeScore:J

    .line 633
    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v3}, LExtensions/CRunGPGLeaderboard;->access$800(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v3

    iget-object v4, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v4}, LExtensions/CRunGPGLeaderboard;->access$700(LExtensions/CRunGPGLeaderboard;)I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 635
    :cond_4
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {p1}, LExtensions/CRunGPGLeaderboard;->access$800(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-static {p1, v0}, LExtensions/CRunGPGLeaderboard;->access$712(LExtensions/CRunGPGLeaderboard;I)I

    .line 636
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$6;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v0, 0x3

    invoke-virtual {p1, v0, v2}, LObjects/CExtension;->pushEvent(II)V

    const-string p1, "Just read topscore"

    .line 637
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_5
    :goto_2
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

    .line 610
    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$6;->onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method
