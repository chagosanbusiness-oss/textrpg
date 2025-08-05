.class public LBanks/CMusicBank;
.super Ljava/lang/Object;
.source "CMusicBank.java"

# interfaces
.implements LBanks/IEnum;


# instance fields
.field handleToIndex:[S

.field public mPlayer:LApplication/CMusicPlayer;

.field public musics:[LBanks/CMusic;

.field public nHandlesReel:I

.field public nMusics:I

.field useCount:[S


# direct methods
.method public constructor <init>(LApplication/CMusicPlayer;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    .line 40
    iput-object p1, p0, LBanks/CMusicBank;->mPlayer:LApplication/CMusicPlayer;

    return-void
.end method


# virtual methods
.method public enumerate(S)S
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 106
    invoke-virtual {p0, p1}, LBanks/CMusicBank;->setToLoad(S)V

    const/4 p1, -0x1

    return p1
.end method

.method public getMusicFromHandle(S)LBanks/CMusic;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 63
    iget-object v0, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 65
    iget v1, p0, LBanks/CMusicBank;->nHandlesReel:I

    if-ge p1, v1, :cond_0

    .line 67
    iget-object v1, p0, LBanks/CMusicBank;->handleToIndex:[S

    aget-short v2, v1, p1

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 69
    aget-short p1, v1, p1

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMusicFromIndex(S)LBanks/CMusic;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 78
    iget-object v0, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 80
    iget v1, p0, LBanks/CMusicBank;->nMusics:I

    if-ge p1, v1, :cond_0

    .line 82
    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public load(LApplication/CRunApp;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    const/4 v0, 0x0

    .line 115
    iput v0, p0, LBanks/CMusicBank;->nMusics:I

    const/4 v1, 0x0

    .line 116
    :goto_0
    iget v2, p0, LBanks/CMusicBank;->nHandlesReel:I

    const/4 v3, -0x1

    if-ge v1, v2, :cond_2

    .line 118
    iget-object v2, p0, LBanks/CMusicBank;->useCount:[S

    aget-short v2, v2, v1

    if-eqz v2, :cond_0

    .line 120
    iget v2, p0, LBanks/CMusicBank;->nMusics:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, LBanks/CMusicBank;->nMusics:I

    goto :goto_1

    .line 124
    :cond_0
    iget-object v2, p0, LBanks/CMusicBank;->handleToIndex:[S

    aget-short v4, v2, v1

    if-eq v4, v3, :cond_1

    .line 126
    iget-object v3, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    aget-short v4, v2, v1

    aget-object v4, v3, v4

    if-eqz v4, :cond_1

    .line 128
    aget-short v2, v2, v1

    aget-object v2, v3, v2

    invoke-virtual {v2}, LBanks/CMusic;->release()V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_2
    iget v1, p0, LBanks/CMusicBank;->nMusics:I

    new-array v1, v1, [LBanks/CMusic;

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 137
    :goto_2
    iget v5, p0, LBanks/CMusicBank;->nHandlesReel:I

    if-ge v2, v5, :cond_5

    .line 139
    iget-object v5, p0, LBanks/CMusicBank;->useCount:[S

    aget-short v5, v5, v2

    if-eqz v5, :cond_4

    .line 141
    iget-object v5, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    if-eqz v5, :cond_3

    iget-object v6, p0, LBanks/CMusicBank;->handleToIndex:[S

    aget-short v7, v6, v2

    if-eq v7, v3, :cond_3

    aget-short v7, v6, v2

    aget-object v7, v5, v7

    if-eqz v7, :cond_3

    .line 143
    aget-short v6, v6, v2

    aget-object v5, v5, v6

    aput-object v5, v1, v4

    goto :goto_3

    .line 147
    :cond_3
    new-instance v5, LBanks/CMusic;

    iget-object v6, p0, LBanks/CMusicBank;->mPlayer:LApplication/CMusicPlayer;

    invoke-direct {v5, v6}, LBanks/CMusic;-><init>(LApplication/CMusicPlayer;)V

    aput-object v5, v1, v4

    .line 148
    aget-object v5, v1, v4

    int-to-short v6, v2

    invoke-virtual {v5, v6, p1}, LBanks/CMusic;->load(SLApplication/CRunApp;)V

    :goto_3
    add-int/lit8 v4, v4, 0x1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 153
    :cond_5
    iput-object v1, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    .line 156
    new-array p1, v5, [S

    iput-object p1, p0, LBanks/CMusicBank;->handleToIndex:[S

    const/4 p1, 0x0

    .line 157
    :goto_4
    iget v1, p0, LBanks/CMusicBank;->nHandlesReel:I

    if-ge p1, v1, :cond_6

    .line 159
    iget-object v1, p0, LBanks/CMusicBank;->handleToIndex:[S

    aput-short v3, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 161
    :cond_6
    :goto_5
    iget p1, p0, LBanks/CMusicBank;->nMusics:I

    if-ge v0, p1, :cond_7

    .line 163
    iget-object p1, p0, LBanks/CMusicBank;->handleToIndex:[S

    iget-object v1, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    aget-object v1, v1, v0

    iget-short v1, v1, LBanks/CMusic;->handle:S

    int-to-short v2, v0

    aput-short v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 167
    :cond_7
    invoke-virtual {p0}, LBanks/CMusicBank;->resetToLoad()V

    return-void
.end method

.method public preLoad(LServices/CFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput p1, p0, LBanks/CMusicBank;->nHandlesReel:I

    .line 49
    new-array p1, p1, [S

    iput-object p1, p0, LBanks/CMusicBank;->handleToIndex:[S

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 51
    :goto_0
    iget v1, p0, LBanks/CMusicBank;->nHandlesReel:I

    if-ge v0, v1, :cond_0

    .line 53
    iget-object v1, p0, LBanks/CMusicBank;->handleToIndex:[S

    const/4 v2, -0x1

    aput-short v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 55
    :cond_0
    new-array v0, v1, [S

    iput-object v0, p0, LBanks/CMusicBank;->useCount:[S

    .line 56
    invoke-virtual {p0}, LBanks/CMusicBank;->resetToLoad()V

    .line 57
    iput p1, p0, LBanks/CMusicBank;->nMusics:I

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, LBanks/CMusicBank;->musics:[LBanks/CMusic;

    return-void
.end method

.method public resetToLoad()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 91
    :goto_0
    iget v2, p0, LBanks/CMusicBank;->nHandlesReel:I

    if-ge v1, v2, :cond_0

    .line 93
    iget-object v2, p0, LBanks/CMusicBank;->useCount:[S

    aput-short v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setToLoad(S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 99
    iget-object v0, p0, LBanks/CMusicBank;->useCount:[S

    aget-short v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    aput-short v1, v0, p1

    return-void
.end method
