.class LExtensions/CRunGPGLeaderboard$13;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGLeaderboard;->actDisplayLBUI(LActions/CActExtension;)V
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

    .line 750
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$13;->this$0:LExtensions/CRunGPGLeaderboard;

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

    .line 753
    iget-object v0, p0, LExtensions/CRunGPGLeaderboard$13;->this$0:LExtensions/CRunGPGLeaderboard;

    const-string v1, "There was an issue communicating with this leaderboard."

    invoke-virtual {v0, p1, v1}, LExtensions/CRunGPGLeaderboard;->onError(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
