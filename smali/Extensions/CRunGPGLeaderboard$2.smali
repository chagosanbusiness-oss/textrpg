.class LExtensions/CRunGPGLeaderboard$2;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actRequestList(LActions/CActExtension;)V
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
        "Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;",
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

    .line 495
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "leaderboardBufferAnnotatedData"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/games/AnnotatedData<",
            "Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 498
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$200(LExtensions/CRunGPGLeaderboard;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    return-void

    .line 501
    :cond_2
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v0}, LExtensions/CRunGPGLeaderboard;->access$300(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 502
    invoke-virtual {p1}, Lcom/google/android/gms/games/AnnotatedData;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;

    .line 503
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->getCount()I

    move-result v1

    invoke-static {v0, v1}, LExtensions/CRunGPGLeaderboard;->access$402(LExtensions/CRunGPGLeaderboard;I)I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 505
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 506
    new-instance v2, LExtensions/CRunGPGLeaderboard$LBLeaderboard;

    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {v2, v3}, LExtensions/CRunGPGLeaderboard$LBLeaderboard;-><init>(LExtensions/CRunGPGLeaderboard;)V

    .line 507
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/leaderboard/Leaderboard;

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/Leaderboard;->getLeaderboardId()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBID:Ljava/lang/String;

    .line 508
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/leaderboard/Leaderboard;

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/Leaderboard;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBName:Ljava/lang/String;

    .line 509
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/leaderboard/Leaderboard;

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/Leaderboard;->getIconImageUrl()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBIcon:Ljava/lang/String;

    .line 510
    invoke-virtual {p1, v1}, Lcom/google/android/gms/games/leaderboard/LeaderboardBuffer;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/games/leaderboard/Leaderboard;

    invoke-interface {v3}, Lcom/google/android/gms/games/leaderboard/Leaderboard;->getScoreOrder()I

    move-result v3

    iput v3, v2, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->LBOrder:I

    .line 511
    iget-object v3, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-static {v3}, LExtensions/CRunGPGLeaderboard;->access$300(LExtensions/CRunGPGLeaderboard;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 513
    :cond_3
    iget-object p1, p0, LExtensions/CRunGPGLeaderboard$2;->this$0:LExtensions/CRunGPGLeaderboard;

    iget-object p1, p1, LExtensions/CRunGPGLeaderboard;->ho:LObjects/CExtension;

    const/4 v1, 0x1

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
            "leaderboardBufferAnnotatedData"
        }
    .end annotation

    .line 495
    check-cast p1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-virtual {p0, p1}, LExtensions/CRunGPGLeaderboard$2;->onSuccess(Lcom/google/android/gms/games/AnnotatedData;)V

    return-void
.end method
