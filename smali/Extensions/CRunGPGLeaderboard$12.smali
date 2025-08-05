.class LExtensions/CRunGPGLeaderboard$12;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actSubmitScoreCurrency(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGLeaderboard;

.field final synthetic val$score:J


# direct methods
.method constructor <init>(LExtensions/CRunGPGLeaderboard;J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$score"
        }
    .end annotation

    .line 720
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$12;->this$0:LExtensions/CRunGPGLeaderboard;

    iput-wide p2, p0, LExtensions/CRunGPGLeaderboard$12;->val$score:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "scoreSubmissionData"
        }
    .end annotation

    .line 723
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$12;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-wide v1, p0, LExtensions/CRunGPGLeaderboard$12;->val$score:J

    const/4 v3, 0x0

    invoke-static {v0, p1, v3, v1, v2}, LExtensions/CRunGPGLeaderboard;->access$1000(LExtensions/CRunGPGLeaderboard;Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;IJ)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "scoreSubmissionData"
        }
    .end annotation

    .line 720
    check-cast p1, Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$12;->onSuccess(Lcom/google/android/gms/games/leaderboard/ScoreSubmissionData;)V

    return-void
.end method
