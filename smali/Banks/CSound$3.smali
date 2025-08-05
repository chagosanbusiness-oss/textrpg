.class LBanks/CSound$3;
.super Ljava/lang/Object;
.source "CSound.java"

# interfaces
.implements LBanks/MediaSound$MediaSoundListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LBanks/CSound;->createPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LBanks/CSound;


# direct methods
.method constructor <init>(LBanks/CSound;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 337
    iput-object p1, p0, LBanks/CSound$3;->this$0:LBanks/CSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnMediaSoundCompletion()V
    .locals 2

    .line 341
    iget-object v0, p0, LBanks/CSound$3;->this$0:LBanks/CSound;

    invoke-static {v0}, LBanks/CSound;->access$000(LBanks/CSound;)V

    .line 342
    iget-object v0, p0, LBanks/CSound$3;->this$0:LBanks/CSound;

    const/4 v1, 0x0

    iput-boolean v1, v0, LBanks/CSound;->bPlaying:Z

    return-void
.end method
