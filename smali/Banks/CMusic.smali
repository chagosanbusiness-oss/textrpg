.class public LBanks/CMusic;
.super Ljava/lang/Object;
.source "CMusic.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public application:LApplication/CRunApp;

.field public bPaused:Z

.field bPrepared:Z

.field public bUninterruptible:Z

.field public filename:Ljava/lang/String;

.field public handle:S

.field public mPlayer:LApplication/CMusicPlayer;

.field public mediaPlayer:Landroid/media/MediaPlayer;

.field public nLoops:I

.field public resID:I

.field public uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(LApplication/CMusicPlayer;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 47
    iput-short v0, p0, LBanks/CMusic;->handle:S

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, LBanks/CMusic;->bUninterruptible:Z

    const/4 v1, 0x0

    .line 49
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 52
    iput-boolean v0, p0, LBanks/CMusic;->bPaused:Z

    .line 61
    iput-object p1, p0, LBanks/CMusic;->mPlayer:LApplication/CMusicPlayer;

    return-void
.end method

.method public constructor <init>(LApplication/CMusicPlayer;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "filename"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "Error loading music: "

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, -0x1

    .line 47
    iput-short v1, p0, LBanks/CMusic;->handle:S

    const/4 v1, 0x0

    .line 48
    iput-boolean v1, p0, LBanks/CMusic;->bUninterruptible:Z

    const/4 v2, 0x0

    .line 49
    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 52
    iput-boolean v1, p0, LBanks/CMusic;->bPaused:Z

    .line 67
    iput-object p1, p0, LBanks/CMusic;->mPlayer:LApplication/CMusicPlayer;

    .line 68
    iput v1, p0, LBanks/CMusic;->resID:I

    .line 70
    :try_start_0
    invoke-static {p2}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 71
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 72
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 73
    :cond_0
    invoke-static {p2}, Landroid/webkit/URLUtil;->isAssetUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 74
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean p1, p1, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz p1, :cond_1

    .line 75
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    .line 76
    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    .line 77
    new-instance v3, Landroid/media/MediaPlayer;

    invoke-direct {v3}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v3, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 78
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    goto/16 :goto_0

    .line 82
    :cond_1
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 83
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    .line 84
    new-instance v3, Landroid/media/MediaPlayer;

    invoke-direct {v3}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v3, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 85
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 86
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V

    goto/16 :goto_0

    .line 89
    :cond_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge p1, v1, :cond_3

    .line 91
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 92
    new-instance p2, Landroid/media/MediaPlayer;

    invoke-direct {p2}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 93
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto/16 :goto_0

    .line 97
    :cond_3
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 98
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p2, p1}, LServices/CServices;->getUriFromFile(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_4

    .line 100
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".provider"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    .line 104
    :cond_4
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 105
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 118
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 119
    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_0

    :catch_1
    move-exception p1

    .line 115
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 116
    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_0

    :catch_2
    move-exception p1

    .line 112
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 113
    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_0

    :catch_3
    move-exception p1

    .line 109
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 110
    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 121
    :goto_0
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 122
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 123
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 124
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V

    return-void
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 218
    iget-boolean v0, p0, LBanks/CMusic;->bPaused:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 206
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public load(SLApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "h",
            "app"
        }
    .end annotation

    .line 129
    iput-short p1, p0, LBanks/CMusic;->handle:S

    .line 130
    iput-object p2, p0, LBanks/CMusic;->application:LApplication/CRunApp;

    .line 135
    invoke-virtual {p0}, LBanks/CMusic;->reload()V

    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mp"
        }
    .end annotation

    .line 232
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 233
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 234
    invoke-virtual {p0}, LBanks/CMusic;->reload()V

    .line 235
    iget p1, p0, LBanks/CMusic;->nLoops:I

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 237
    iput p1, p0, LBanks/CMusic;->nLoops:I

    if-nez p1, :cond_0

    .line 240
    iget-object p1, p0, LBanks/CMusic;->mPlayer:LApplication/CMusicPlayer;

    invoke-virtual {p1, p0}, LApplication/CMusicPlayer;->removeMusic(LBanks/CMusic;)V

    return-void

    .line 243
    :cond_0
    iget-object p1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    :cond_1
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mp",
            "what",
            "extra"
        }
    .end annotation

    const/4 p1, 0x0

    .line 255
    iput-boolean p1, p0, LBanks/CMusic;->bPrepared:Z

    .line 256
    invoke-virtual {p0}, LBanks/CMusic;->release()V

    return p1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mp"
        }
    .end annotation

    const/4 v0, 0x1

    .line 249
    iput-boolean v0, p0, LBanks/CMusic;->bPrepared:Z

    .line 250
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method public pause()V
    .locals 1

    .line 210
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, LBanks/CMusic;->bPaused:Z

    :cond_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 222
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 224
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 225
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 226
    iput-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method public reload()V
    .locals 9

    const-string v0, "Error loading music: "

    .line 139
    iget-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    .line 140
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    :cond_0
    const/4 v1, 0x0

    .line 142
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 146
    :try_start_0
    new-instance v2, Landroid/media/MediaPlayer;

    invoke-direct {v2}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_3

    .line 149
    iget-object v3, p0, LBanks/CMusic;->uri:Landroid/net/Uri;

    if-nez v3, :cond_2

    .line 151
    iget v2, p0, LBanks/CMusic;->resID:I

    if-nez v2, :cond_1

    return-void

    .line 154
    :cond_1
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p0, LBanks/CMusic;->resID:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    .line 155
    iget-object v3, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    goto :goto_0

    .line 159
    :cond_2
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, LBanks/CMusic;->uri:Landroid/net/Uri;

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 163
    :cond_3
    :goto_0
    iget-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 164
    iget-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 165
    iget-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 166
    iget-object v2, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 178
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 179
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1

    :catch_1
    move-exception v2

    .line 175
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 176
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1

    :catch_2
    move-exception v2

    .line 172
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 173
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1

    :catch_3
    move-exception v2

    .line 169
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 170
    iput-object v1, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    :goto_1
    return-void
.end method

.method public setLoopCount(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "count"
        }
    .end annotation

    .line 184
    iput p1, p0, LBanks/CMusic;->nLoops:I

    return-void
.end method

.method public start()V
    .locals 2

    .line 188
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, LBanks/CMusic;->bPrepared:Z

    if-eqz v1, :cond_0

    .line 190
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    const/4 v0, 0x0

    .line 191
    iput-boolean v0, p0, LBanks/CMusic;->bPaused:Z

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 196
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 199
    iget-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, LBanks/CMusic;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 201
    invoke-virtual {p0}, LBanks/CMusic;->reload()V

    :cond_0
    return-void
.end method
