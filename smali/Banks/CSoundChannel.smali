.class public LBanks/CSoundChannel;
.super Ljava/lang/Object;
.source "CSoundChannel.java"


# instance fields
.field public currentSound:LBanks/CSound;

.field public frequency:I

.field public loaded:Z

.field public locked:Z

.field public pan:F

.field public volume:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 28
    iput v0, p0, LBanks/CSoundChannel;->volume:F

    const/4 v0, 0x0

    .line 29
    iput v0, p0, LBanks/CSoundChannel;->pan:F

    return-void
.end method


# virtual methods
.method public stop(Z)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bForce"
        }
    .end annotation

    .line 34
    iget-object v0, p0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_1

    .line 36
    iget-boolean v0, v0, LBanks/CSound;->bUninterruptible:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 39
    :cond_0
    iget-object p1, p0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->stop()V

    .line 40
    iget-object p1, p0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->release()V

    const/4 p1, 0x0

    .line 41
    iput-object p1, p0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
