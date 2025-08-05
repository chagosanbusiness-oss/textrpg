.class public LApplication/CMusicPlayer;
.super Ljava/lang/Object;
.source "CMusicPlayer.java"


# instance fields
.field app:LApplication/CRunApp;

.field bOn:Z

.field music:LBanks/CMusic;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "a"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, LApplication/CMusicPlayer;->bOn:Z

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    .line 38
    iput-object p1, p0, LApplication/CMusicPlayer;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public isMusicPaused()Z
    .locals 1

    .line 110
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {v0}, LBanks/CMusic;->isPaused()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isMusicPlaying()Z
    .locals 1

    .line 102
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, LBanks/CMusic;->isPlaying()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isMusicPlaying(S)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 118
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 120
    iget-short v0, v0, LBanks/CMusic;->handle:S

    if-ne v0, p1, :cond_0

    .line 122
    iget-object p1, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    invoke-virtual {p1}, LBanks/CMusic;->isPlaying()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public pause()V
    .locals 1

    .line 88
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, LBanks/CMusic;->pause()V

    :cond_0
    return-void
.end method

.method public play(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "filename",
            "nLoops"
        }
    .end annotation

    .line 60
    :try_start_0
    new-instance v0, LBanks/CMusic;

    invoke-direct {v0, p0, p1}, LBanks/CMusic;-><init>(LApplication/CMusicPlayer;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    invoke-virtual {v0, p2}, LBanks/CMusic;->setLoopCount(I)V

    .line 68
    iget-object p1, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    invoke-virtual {p1}, LBanks/CMusic;->start()V

    :catchall_0
    return-void
.end method

.method public play(SI)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "nLoops"
        }
    .end annotation

    .line 43
    iget-object v0, p0, LApplication/CMusicPlayer;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->musicBank:LBanks/CMusicBank;

    invoke-virtual {v0, p1}, LBanks/CMusicBank;->getMusicFromHandle(S)LBanks/CMusic;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 48
    :cond_0
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-ne p1, v0, :cond_1

    .line 50
    invoke-virtual {v0}, LBanks/CMusic;->stop()V

    .line 52
    :cond_1
    iput-object p1, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    .line 53
    invoke-virtual {p1, p2}, LBanks/CMusic;->setLoopCount(I)V

    .line 54
    iget-object p1, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    invoke-virtual {p1}, LBanks/CMusic;->start()V

    return-void
.end method

.method public removeMusic(LBanks/CMusic;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "music"
        }
    .end annotation

    return-void
.end method

.method public resume()V
    .locals 1

    .line 95
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0}, LBanks/CMusic;->start()V

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 80
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0}, LBanks/CMusic;->stop()V

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    :cond_0
    return-void
.end method

.method public stopAllMusics()V
    .locals 1

    .line 72
    iget-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {v0}, LBanks/CMusic;->stop()V

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, LApplication/CMusicPlayer;->music:LBanks/CMusic;

    :cond_0
    return-void
.end method
