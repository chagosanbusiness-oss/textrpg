.class LExtensions/CRunGPGLeaderboard$LBScore;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunGPGLeaderboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LBScore"
.end annotation


# instance fields
.field public LBDisplayIconScore:Ljava/lang/String;

.field public LBDisplayNameScore:Ljava/lang/String;

.field public LBDisplayRankScore:Ljava/lang/String;

.field public LBDisplayScoreScore:Ljava/lang/String;

.field public LBRankScore:J

.field public LBRawScoreScore:J

.field public LBTag:Ljava/lang/String;

.field public LBTimeScore:J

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

    .line 139
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$LBScore;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
