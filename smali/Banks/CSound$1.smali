.class LBanks/CSound$1;
.super Ljava/lang/Object;
.source "CSound.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LBanks/CSound;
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

    .line 89
    iput-object p1, p0, LBanks/CSound$1;->this$0:LBanks/CSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 93
    iget-object v0, p0, LBanks/CSound$1;->this$0:LBanks/CSound;

    invoke-virtual {v0}, LBanks/CSound;->tick()V

    .line 94
    iget-object v0, p0, LBanks/CSound$1;->this$0:LBanks/CSound;

    const/4 v1, 0x0

    iput-boolean v1, v0, LBanks/CSound;->bPlaying:Z

    return-void
.end method
