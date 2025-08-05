.class LBanks/CSound$2;
.super Ljava/lang/Object;
.source "CSound.java"

# interfaces
.implements LBanks/SoundPoolSound$OnLoadCompleteCallback;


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

    .line 99
    iput-object p1, p0, LBanks/CSound$2;->this$0:LBanks/CSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(ZJ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "loaded",
            "time"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 103
    iget-object v0, p0, LBanks/CSound$2;->this$0:LBanks/CSound;

    invoke-virtual {v0, p1}, LBanks/CSound;->DoUpdateSound(Z)V

    .line 104
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "load complete sound #: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LBanks/CSound$2;->this$0:LBanks/CSound;

    iget-short v0, v0, LBanks/CSound;->handle:S

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " and took time (msecs): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
