.class LExtensions/CRunGPGLeaderboard$LBLeaderboard;
.super Ljava/lang/Object;
.source "CRunGPGLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunGPGLeaderboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LBLeaderboard"
.end annotation


# instance fields
.field public LBID:Ljava/lang/String;

.field public LBIcon:Ljava/lang/String;

.field public LBName:Ljava/lang/String;

.field public LBOrder:I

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

    .line 132
    iput-object p1, p0, LExtensions/CRunGPGLeaderboard$LBLeaderboard;->this$0:LExtensions/CRunGPGLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
