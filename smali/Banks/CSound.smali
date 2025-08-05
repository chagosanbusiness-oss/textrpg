.class public LBanks/CSound;
.super Ljava/lang/Object;
.source "CSound.java"


# instance fields
.field public application:LApplication/CRunApp;

.field protected bGPaused:Z

.field protected bLoaded:Z

.field protected bPaused:Z

.field protected bPlayed:Z

.field protected bPlaying:Z

.field protected bPrepared:Z

.field public bUninterruptible:Z

.field private callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

.field fd:Landroid/content/res/AssetFileDescriptor;

.field public flags:I

.field public frequency:I

.field public handle:S

.field public length:I

.field private mHandlerOffPool:Landroid/os/Handler;

.field public mRand:I

.field public mediaSound:LBanks/MediaSound;

.field public nLoops:I

.field public origFrequency:I

.field public pan:F

.field private poolKiller:Ljava/lang/Runnable;

.field public position:I

.field public resID:I

.field public sPlayer:LApplication/CSoundPlayer;

.field public soundID:I

.field public soundName:Ljava/lang/String;

.field public soundStart:J

.field public streamDelay:J

.field public streamDuration:J

.field public streamID:I

.field public streamRate:F

.field public streamStart:J

.field uri:Landroid/net/Uri;

.field public volume:F


# direct methods
.method public constructor <init>(LApplication/CSoundPlayer;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "p",
            "filename"
        }
    .end annotation

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput-short v0, p0, LBanks/CSound;->handle:S

    const/4 v1, 0x0

    .line 47
    iput-boolean v1, p0, LBanks/CSound;->bUninterruptible:Z

    const/4 v2, 0x0

    .line 49
    iput-object v2, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    .line 54
    iput v0, p0, LBanks/CSound;->soundID:I

    .line 55
    iput v0, p0, LBanks/CSound;->streamID:I

    .line 73
    iput v1, p0, LBanks/CSound;->mRand:I

    const/4 v2, 0x1

    .line 75
    iput v2, p0, LBanks/CSound;->nLoops:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 77
    iput v2, p0, LBanks/CSound;->volume:F

    const/4 v2, 0x0

    .line 78
    iput v2, p0, LBanks/CSound;->pan:F

    .line 80
    iput v0, p0, LBanks/CSound;->origFrequency:I

    .line 81
    iput v0, p0, LBanks/CSound;->frequency:I

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    .line 89
    new-instance v0, LBanks/CSound$1;

    invoke-direct {v0, p0}, LBanks/CSound$1;-><init>(LBanks/CSound;)V

    iput-object v0, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    .line 99
    new-instance v0, LBanks/CSound$2;

    invoke-direct {v0, p0}, LBanks/CSound$2;-><init>(LBanks/CSound;)V

    iput-object v0, p0, LBanks/CSound;->callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

    .line 270
    iput-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    const-string p1, "/"

    .line 271
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string v0, "Can\'t open file"

    if-eqz p1, :cond_3

    const-string p1, "http:"

    .line 272
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "rtsp:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "file:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 275
    :cond_0
    invoke-static {p2}, LServices/CServices;->filenameToURI(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    if-eqz p1, :cond_1

    goto :goto_1

    .line 276
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 273
    :cond_2
    :goto_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    goto :goto_1

    .line 281
    :cond_3
    :try_start_0
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    iput-object p1, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 287
    :goto_1
    iput-object p2, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 289
    iput-wide p1, p0, LBanks/CSound;->soundStart:J

    .line 290
    iput v1, p0, LBanks/CSound;->resID:I

    .line 292
    invoke-direct {p0}, LBanks/CSound;->initSoundsFlags()V

    return-void

    .line 283
    :catch_0
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(LApplication/CSoundPlayer;Ljava/lang/String;SIIII)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "p",
            "name",
            "handle",
            "soundID",
            "frequency",
            "length",
            "flags"
        }
    .end annotation

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput-short v0, p0, LBanks/CSound;->handle:S

    const/4 v1, 0x0

    .line 47
    iput-boolean v1, p0, LBanks/CSound;->bUninterruptible:Z

    const/4 v2, 0x0

    .line 49
    iput-object v2, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    .line 54
    iput v0, p0, LBanks/CSound;->soundID:I

    .line 55
    iput v0, p0, LBanks/CSound;->streamID:I

    .line 73
    iput v1, p0, LBanks/CSound;->mRand:I

    const/4 v1, 0x1

    .line 75
    iput v1, p0, LBanks/CSound;->nLoops:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 77
    iput v1, p0, LBanks/CSound;->volume:F

    const/4 v2, 0x0

    .line 78
    iput v2, p0, LBanks/CSound;->pan:F

    .line 80
    iput v0, p0, LBanks/CSound;->origFrequency:I

    .line 81
    iput v0, p0, LBanks/CSound;->frequency:I

    .line 87
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    .line 89
    new-instance v3, LBanks/CSound$1;

    invoke-direct {v3, p0}, LBanks/CSound$1;-><init>(LBanks/CSound;)V

    iput-object v3, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    .line 99
    new-instance v3, LBanks/CSound$2;

    invoke-direct {v3, p0}, LBanks/CSound$2;-><init>(LBanks/CSound;)V

    iput-object v3, p0, LBanks/CSound;->callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

    .line 210
    iput-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    .line 212
    iput p4, p0, LBanks/CSound;->soundID:I

    .line 214
    iput p6, p0, LBanks/CSound;->length:I

    .line 216
    iput v1, p0, LBanks/CSound;->volume:F

    .line 217
    iput v2, p0, LBanks/CSound;->pan:F

    .line 218
    iput p5, p0, LBanks/CSound;->frequency:I

    .line 219
    iput p5, p0, LBanks/CSound;->origFrequency:I

    .line 221
    iput-short p3, p0, LBanks/CSound;->handle:S

    .line 223
    iput-object p2, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    const-wide/16 p5, 0x0

    .line 225
    iput-wide p5, p0, LBanks/CSound;->soundStart:J

    .line 226
    iput p7, p0, LBanks/CSound;->flags:I

    if-eq p4, v0, :cond_0

    .line 228
    iget-object p1, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    if-eqz p1, :cond_0

    .line 229
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object p1, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget-object p2, p0, LBanks/CSound;->callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

    invoke-virtual {p1, p3, p2}, LBanks/SoundPoolSound;->setCompleteCallback(ILBanks/SoundPoolSound$OnLoadCompleteCallback;)V

    .line 231
    :cond_0
    invoke-direct {p0}, LBanks/CSound;->initSoundsFlags()V

    return-void
.end method

.method public constructor <init>(LBanks/CSound;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sound"
        }
    .end annotation

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 45
    iput-short v0, p0, LBanks/CSound;->handle:S

    const/4 v1, 0x0

    .line 47
    iput-boolean v1, p0, LBanks/CSound;->bUninterruptible:Z

    const/4 v2, 0x0

    .line 49
    iput-object v2, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    .line 54
    iput v0, p0, LBanks/CSound;->soundID:I

    .line 55
    iput v0, p0, LBanks/CSound;->streamID:I

    .line 73
    iput v1, p0, LBanks/CSound;->mRand:I

    const/4 v1, 0x1

    .line 75
    iput v1, p0, LBanks/CSound;->nLoops:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 77
    iput v1, p0, LBanks/CSound;->volume:F

    const/4 v1, 0x0

    .line 78
    iput v1, p0, LBanks/CSound;->pan:F

    .line 80
    iput v0, p0, LBanks/CSound;->origFrequency:I

    .line 81
    iput v0, p0, LBanks/CSound;->frequency:I

    .line 87
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    .line 89
    new-instance v1, LBanks/CSound$1;

    invoke-direct {v1, p0}, LBanks/CSound$1;-><init>(LBanks/CSound;)V

    iput-object v1, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    .line 99
    new-instance v1, LBanks/CSound$2;

    invoke-direct {v1, p0}, LBanks/CSound$2;-><init>(LBanks/CSound;)V

    iput-object v1, p0, LBanks/CSound;->callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

    .line 236
    iget-object v1, p1, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iput-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    .line 238
    iget v2, p1, LBanks/CSound;->resID:I

    iput v2, p0, LBanks/CSound;->resID:I

    .line 239
    iget-object v2, p1, LBanks/CSound;->uri:Landroid/net/Uri;

    iput-object v2, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    .line 240
    iget-object v2, p1, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    iput-object v2, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    .line 242
    iget v2, p1, LBanks/CSound;->nLoops:I

    iput v2, p0, LBanks/CSound;->nLoops:I

    .line 244
    iget v2, p1, LBanks/CSound;->soundID:I

    iput v2, p0, LBanks/CSound;->soundID:I

    .line 246
    iget v3, p1, LBanks/CSound;->volume:F

    iput v3, p0, LBanks/CSound;->volume:F

    .line 247
    iget v3, p1, LBanks/CSound;->pan:F

    iput v3, p0, LBanks/CSound;->pan:F

    .line 248
    iget v3, p1, LBanks/CSound;->frequency:I

    iput v3, p0, LBanks/CSound;->frequency:I

    .line 249
    iget v3, p1, LBanks/CSound;->origFrequency:I

    iput v3, p0, LBanks/CSound;->origFrequency:I

    .line 250
    iget v3, p1, LBanks/CSound;->length:I

    iput v3, p0, LBanks/CSound;->length:I

    .line 251
    iget-object v3, p1, LBanks/CSound;->soundName:Ljava/lang/String;

    iput-object v3, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    .line 253
    iget v3, p1, LBanks/CSound;->flags:I

    iput v3, p0, LBanks/CSound;->flags:I

    .line 254
    iget-boolean v3, p1, LBanks/CSound;->bUninterruptible:Z

    iput-boolean v3, p0, LBanks/CSound;->bUninterruptible:Z

    .line 255
    iget-short v3, p1, LBanks/CSound;->handle:S

    iput-short v3, p0, LBanks/CSound;->handle:S

    .line 256
    iget-wide v3, p1, LBanks/CSound;->soundStart:J

    iput-wide v3, p0, LBanks/CSound;->soundStart:J

    if-eq v2, v0, :cond_0

    .line 262
    iget-object p1, v1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    if-eqz p1, :cond_0

    .line 263
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object p1, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget-short v0, p0, LBanks/CSound;->handle:S

    iget-object v1, p0, LBanks/CSound;->callback:LBanks/SoundPoolSound$OnLoadCompleteCallback;

    invoke-virtual {p1, v0, v1}, LBanks/SoundPoolSound;->setCompleteCallback(ILBanks/SoundPoolSound$OnLoadCompleteCallback;)V

    .line 265
    :cond_0
    invoke-direct {p0}, LBanks/CSound;->initSoundsFlags()V

    return-void
.end method

.method static synthetic access$000(LBanks/CSound;)V
    .locals 0

    .line 41
    invoke-direct {p0}, LBanks/CSound;->removeSound()V

    return-void
.end method

.method private createPlayer()V
    .locals 8

    .line 332
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    .line 333
    iget-short v0, p0, LBanks/CSound;->handle:S

    invoke-direct {p0, v0}, LBanks/CSound;->reload(S)V

    .line 334
    new-instance v0, LBanks/MediaSound;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget v1, p0, LBanks/CSound;->volume:F

    invoke-virtual {p0, v1}, LBanks/CSound;->getVolumes(F)[F

    move-result-object v3

    iget-short v4, p0, LBanks/CSound;->handle:S

    iget v5, p0, LBanks/CSound;->nLoops:I

    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v6, v1, LApplication/CSoundPlayer;->attributes:Landroid/media/AudioAttributes;

    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v7, v1, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, LBanks/MediaSound;-><init>(Landroid/content/Context;[FIILandroid/media/AudioAttributes;LApplication/AudioFocusFusion;)V

    iput-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_6

    .line 337
    new-instance v1, LBanks/CSound$3;

    invoke-direct {v1, p0}, LBanks/CSound$3;-><init>(LBanks/CSound;)V

    invoke-virtual {v0, v1}, LBanks/MediaSound;->setOnMediaSoundCompletionListener(LBanks/MediaSound$MediaSoundListener;)V

    .line 349
    :try_start_0
    iget v0, p0, LBanks/CSound;->resID:I

    if-eqz v0, :cond_0

    .line 350
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1, v0}, LBanks/MediaSound;->Create(I)V

    goto/16 :goto_0

    .line 351
    :cond_0
    iget-object v0, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    if-eqz v0, :cond_1

    .line 352
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1, v0}, LBanks/MediaSound;->Create(Landroid/content/res/AssetFileDescriptor;)V

    goto/16 :goto_0

    .line 353
    :cond_1
    iget-object v0, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_5

    .line 356
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    .line 359
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    iget-object v1, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, LBanks/MediaSound;->Create(Landroid/net/Uri;)V

    goto :goto_0

    .line 362
    :cond_2
    iget-object v1, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android_asset"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 363
    iget-object v0, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 364
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    iput-object v0, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    .line 365
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1, v0}, LBanks/MediaSound;->Create(Landroid/content/res/AssetFileDescriptor;)V

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_5

    const-string v1, "http"

    .line 369
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "rtsp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "file"

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "content"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 371
    :cond_4
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    iget-object v1, p0, LBanks/CSound;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, LBanks/MediaSound;->Create(Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "resource not found"

    .line 379
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string v0, "error in file"

    .line 377
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 382
    :cond_5
    :goto_0
    invoke-direct {p0}, LBanks/CSound;->setPreparedAndLoaded()V

    :cond_6
    return-void
.end method

.method private initSoundsFlags()V
    .locals 1

    const/4 v0, 0x1

    .line 323
    iput-boolean v0, p0, LBanks/CSound;->bPaused:Z

    const/4 v0, 0x0

    .line 324
    iput-boolean v0, p0, LBanks/CSound;->bGPaused:Z

    .line 325
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    .line 326
    iput-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    .line 327
    iput-boolean v0, p0, LBanks/CSound;->bPlaying:Z

    return-void
.end method

.method private reload(S)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "h"
        }
    .end annotation

    .line 307
    iget-object v0, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    if-nez v0, :cond_1

    .line 308
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->assetsAvailable:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 309
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    aput-object p1, v2, v1

    const-string p1, "s%04d"

    invoke-static {v3, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->getSoundFromAssets(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    iput-object p1, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    goto :goto_0

    .line 311
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v0, :cond_1

    .line 312
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    aput-object p1, v2, v1

    const-string p1, "res/raw/s%04d"

    invoke-static {v3, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->getSoundFromOBB(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    iput-object p1, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    :cond_1
    :goto_0
    return-void
.end method

.method private removeSound()V
    .locals 1

    .line 388
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0, p0}, LApplication/CSoundPlayer;->removeSound(LBanks/CSound;)V

    return-void
.end method

.method private setPreparedAndLoaded()V
    .locals 1

    const/4 v0, 0x1

    .line 318
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    .line 319
    iput-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    return-void
.end method


# virtual methods
.method public DoUpdateSound(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation

    .line 110
    iget p1, p0, LBanks/CSound;->streamID:I

    if-gtz p1, :cond_3

    iget-boolean p1, p0, LBanks/CSound;->bLoaded:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, LBanks/CSound;->bPlaying:Z

    if-eqz p1, :cond_3

    .line 111
    iget p1, p0, LBanks/CSound;->volume:F

    invoke-virtual {p0, p1}, LBanks/CSound;->getVolumes(F)[F

    move-result-object p1

    .line 112
    invoke-virtual {p0}, LBanks/CSound;->getRate()F

    move-result v0

    iput v0, p0, LBanks/CSound;->streamRate:F

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    .line 114
    iget v0, p0, LBanks/CSound;->length:I

    iget v2, p0, LBanks/CSound;->nLoops:I

    mul-int v0, v0, v2

    add-int/lit16 v0, v0, 0x96

    int-to-float v0, v0

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, LBanks/CSound;->streamDuration:J

    .line 115
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {v0}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    .line 116
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v1, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget-short v2, p0, LBanks/CSound;->handle:S

    const/4 v0, 0x0

    aget v3, p1, v0

    const/4 v0, 0x1

    aget v4, p1, v0

    const/4 v5, 0x0

    iget p1, p0, LBanks/CSound;->nLoops:I

    if-gtz p1, :cond_0

    const/4 p1, -0x1

    const/4 v6, -0x1

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v0

    move v6, p1

    :goto_0
    iget v7, p0, LBanks/CSound;->streamRate:F

    invoke-virtual/range {v1 .. v7}, LBanks/SoundPoolSound;->play(IFFIIF)I

    move-result p1

    iput p1, p0, LBanks/CSound;->streamID:I

    .line 117
    iget p1, p0, LBanks/CSound;->nLoops:I

    if-nez p1, :cond_1

    const-wide/16 v1, -0x1

    goto :goto_1

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :goto_1
    iput-wide v1, p0, LBanks/CSound;->streamStart:J

    .line 118
    iput-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    .line 119
    iget-object p1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    iget-object v1, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    iget v2, p0, LBanks/CSound;->streamID:I

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x4

    :goto_2
    int-to-long v2, v0

    iget-wide v4, p0, LBanks/CSound;->streamDuration:J

    mul-long v2, v2, v4

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 120
    iget-boolean p1, p0, LBanks/CSound;->bPaused:Z

    if-eqz p1, :cond_4

    iget p1, p0, LBanks/CSound;->streamID:I

    if-lez p1, :cond_4

    .line 121
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object p1, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v0, p0, LBanks/CSound;->streamID:I

    invoke-virtual {p1, v0}, LBanks/SoundPoolSound;->pause(I)V

    goto :goto_3

    .line 123
    :cond_3
    invoke-virtual {p0}, LBanks/CSound;->resume()V

    :cond_4
    :goto_3
    return-void
.end method

.method public getDuration()I
    .locals 2

    .line 574
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 575
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, LBanks/CSound;->bPrepared:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 578
    :cond_0
    invoke-virtual {v0}, LBanks/MediaSound;->getDuration()I

    move-result v0

    return v0

    .line 576
    :cond_1
    :goto_0
    iget v0, p0, LBanks/CSound;->length:I

    return v0

    .line 580
    :cond_2
    iget v0, p0, LBanks/CSound;->length:I

    return v0
.end method

.method public getPosition()I
    .locals 3

    .line 601
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 603
    :try_start_0
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, LBanks/CSound;->bPrepared:Z

    if-eqz v1, :cond_1

    .line 604
    invoke-virtual {v0}, LBanks/MediaSound;->getCurrentPosition()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 606
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Checking the position but "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    .line 609
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v1, :cond_1

    return v1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public getRate()F
    .locals 6

    .line 160
    iget v0, p0, LBanks/CSound;->frequency:I

    if-gtz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    :cond_0
    int-to-float v0, v0

    .line 163
    iget v1, p0, LBanks/CSound;->origFrequency:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-double v1, v0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpg-double v5, v1, v3

    if-gez v5, :cond_1

    const/high16 v0, 0x3f000000    # 0.5f

    :cond_1
    float-to-double v1, v0

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_2

    const/high16 v0, 0x40000000    # 2.0f

    :cond_2
    return v0
.end method

.method public getVolumes(F)[F
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sVolume"
        }
    .end annotation

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 129
    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v1}, LApplication/CSoundPlayer;->getVolume()F

    move-result v1

    iget v2, p0, LBanks/CSound;->volume:F

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    goto :goto_0

    .line 131
    :cond_0
    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v1}, LApplication/CSoundPlayer;->getVolume()F

    move-result v1

    mul-float v1, v1, p1

    .line 133
    :goto_0
    iget-object v2, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v2}, LApplication/CSoundPlayer;->getPan()F

    move-result v2

    iget v3, p0, LBanks/CSound;->pan:F

    add-float/2addr v2, v3

    const/high16 v3, -0x40800000    # -1.0f

    .line 137
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    cmpl-float v4, v2, v0

    if-ltz v4, :cond_1

    sub-float v4, v3, v2

    goto :goto_1

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_1
    cmpg-float v5, v2, v0

    if-gtz v5, :cond_2

    neg-float v2, v2

    sub-float/2addr v3, v2

    :cond_2
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v5, 0x0

    float-to-double v6, v1

    float-to-double v8, v4

    const-wide v10, 0x4005ae147ae147aeL    # 2.71

    .line 149
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    double-to-float v1, v8

    aput v1, v2, v5

    const/4 v1, 0x1

    float-to-double v3, v3

    .line 150
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v3

    double-to-float v3, v6

    aput v3, v2, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_3

    .line 154
    iput p1, p0, LBanks/CSound;->volume:F

    :cond_3
    return-object v2
.end method

.method public isPaused()Z
    .locals 1

    .line 496
    iget-boolean v0, p0, LBanks/CSound;->bPaused:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 4

    .line 483
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 485
    :try_start_0
    iget-boolean v0, p0, LBanks/CSound;->bPlaying:Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 487
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Checking if playing but "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v1

    .line 491
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public load(SLApplication/CRunApp;)V
    .locals 3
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

    .line 297
    iput-short p1, p0, LBanks/CSound;->handle:S

    .line 298
    iput-object p2, p0, LBanks/CSound;->application:LApplication/CRunApp;

    const/4 p2, 0x0

    .line 299
    iput p2, p0, LBanks/CSound;->resID:I

    .line 301
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->obbAvailable:Z

    if-nez v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->assetsAvailable:Z

    if-nez v0, :cond_0

    .line 302
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    aput-object p1, v2, p2

    const-string p1, "raw/s%04d"

    invoke-static {v1, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, LBanks/CSound;->resID:I

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 3

    .line 500
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 501
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_2

    .line 502
    iget-boolean v2, p0, LBanks/CSound;->bLoaded:Z

    if-eqz v2, :cond_0

    .line 503
    invoke-virtual {v0}, LBanks/MediaSound;->pause()V

    .line 504
    :cond_0
    iput-boolean v1, p0, LBanks/CSound;->bPaused:Z

    goto :goto_0

    .line 507
    :cond_1
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_2

    .line 508
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v2, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v2}, LBanks/SoundPoolSound;->pause(I)V

    .line 509
    iput-boolean v1, p0, LBanks/CSound;->bPaused:Z

    :cond_2
    :goto_0
    const-string v0, "pausing ..."

    .line 513
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public pause2()V
    .locals 3

    .line 538
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 539
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, LBanks/MediaSound;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 540
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v0}, LBanks/MediaSound;->pause()V

    .line 541
    iput-boolean v1, p0, LBanks/CSound;->bGPaused:Z

    goto :goto_0

    .line 544
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_1

    .line 545
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v2, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v2}, LBanks/SoundPoolSound;->pause(I)V

    .line 546
    iput-boolean v1, p0, LBanks/CSound;->bGPaused:Z

    :cond_1
    :goto_0
    const-string v0, "pausing 2 ..."

    .line 550
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public release()V
    .locals 3

    const/4 v0, 0x0

    .line 618
    iput-boolean v0, p0, LBanks/CSound;->bPaused:Z

    .line 619
    iput-boolean v0, p0, LBanks/CSound;->bGPaused:Z

    .line 620
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    .line 621
    iput-boolean v0, p0, LBanks/CSound;->bPlaying:Z

    .line 623
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v1, :cond_0

    .line 624
    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v2, v1, LApplication/CSoundPlayer;->actMediaSound:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, LApplication/CSoundPlayer;->actMediaSound:I

    .line 625
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1}, LBanks/MediaSound;->stop()V

    .line 626
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1}, LBanks/MediaSound;->release()V

    const/4 v1, 0x0

    .line 627
    iput-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    .line 628
    iput-object v1, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    .line 629
    iput-object v1, p0, LBanks/CSound;->fd:Landroid/content/res/AssetFileDescriptor;

    .line 630
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Release "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 631
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    goto :goto_0

    .line 633
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 634
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v2, v0, LApplication/CSoundPlayer;->actSoundPool:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, LApplication/CSoundPlayer;->actSoundPool:I

    .line 635
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v2, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v2}, LBanks/SoundPoolSound;->stop(I)V

    .line 636
    iput v1, p0, LBanks/CSound;->streamID:I

    .line 637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "streamID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public resume()V
    .locals 3

    .line 517
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 518
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, LBanks/CSound;->bPaused:Z

    if-eqz v0, :cond_2

    .line 519
    iget-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    if-eqz v0, :cond_0

    .line 520
    iget v0, p0, LBanks/CSound;->volume:F

    invoke-virtual {p0, v0}, LBanks/CSound;->getVolumes(F)[F

    move-result-object v0

    .line 521
    iget-object v2, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v2, v0}, LBanks/MediaSound;->setVolume([F)V

    .line 522
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v0}, LBanks/MediaSound;->play()V

    .line 525
    :cond_0
    iput-boolean v1, p0, LBanks/CSound;->bPaused:Z

    goto :goto_0

    .line 528
    :cond_1
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_2

    .line 529
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v2, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v2}, LBanks/SoundPoolSound;->resume(I)V

    .line 530
    iput-boolean v1, p0, LBanks/CSound;->bPaused:Z

    :cond_2
    :goto_0
    const-string v0, "resuming ..."

    .line 533
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public resume2()V
    .locals 3

    .line 555
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 556
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, LBanks/CSound;->bGPaused:Z

    if-eqz v0, :cond_1

    .line 557
    iput-boolean v1, p0, LBanks/CSound;->bGPaused:Z

    .line 558
    iget-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    if-eqz v0, :cond_1

    .line 559
    iget v0, p0, LBanks/CSound;->volume:F

    invoke-virtual {p0, v0}, LBanks/CSound;->getVolumes(F)[F

    move-result-object v0

    .line 560
    iget-object v1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v1, v0}, LBanks/MediaSound;->setVolume([F)V

    .line 561
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {v0}, LBanks/MediaSound;->play()V

    goto :goto_0

    .line 565
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_1

    .line 566
    iput-boolean v1, p0, LBanks/CSound;->bGPaused:Z

    .line 567
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v1, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v1}, LBanks/SoundPoolSound;->resume(I)V

    :cond_1
    :goto_0
    const-string v0, "resuming 2 ..."

    .line 570
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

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

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    .line 393
    iput p1, p0, LBanks/CSound;->nLoops:I

    goto :goto_0

    .line 395
    :cond_0
    iput p1, p0, LBanks/CSound;->nLoops:I

    :goto_0
    return-void
.end method

.method public setPosition(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 585
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 586
    iput v1, p0, LBanks/CSound;->position:I

    .line 588
    :try_start_0
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_1

    .line 589
    iget-boolean v1, p0, LBanks/CSound;->bPrepared:Z

    if-eqz v1, :cond_0

    .line 590
    invoke-virtual {v0, p1}, LBanks/MediaSound;->seekTo(I)V

    goto :goto_0

    .line 592
    :cond_0
    iput p1, p0, LBanks/CSound;->position:I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 595
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set position but "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setUninterruptible(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFlag"
        }
    .end annotation

    .line 399
    iput-boolean p1, p0, LBanks/CSound;->bUninterruptible:Z

    return-void
.end method

.method public setVolume(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "volume"
        }
    .end annotation

    .line 174
    iput p1, p0, LBanks/CSound;->volume:F

    return-void
.end method

.method public start(I)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    const/4 v0, 0x0

    .line 403
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    .line 404
    iput-boolean v0, p0, LBanks/CSound;->bPaused:Z

    const/4 v1, 0x1

    .line 405
    iput-boolean v1, p0, LBanks/CSound;->bPlaying:Z

    .line 406
    iget v2, p0, LBanks/CSound;->volume:F

    invoke-virtual {p0, v2}, LBanks/CSound;->getVolumes(F)[F

    move-result-object v2

    .line 407
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, LBanks/CSound;->soundStart:J

    .line 409
    iget v3, p0, LBanks/CSound;->soundID:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    .line 410
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MediaSound "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, LBanks/CSound;->soundName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " with handle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v4, p0, LBanks/CSound;->handle:S

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " on channel "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p1, v1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 411
    iget-object p1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-nez p1, :cond_0

    .line 412
    invoke-direct {p0}, LBanks/CSound;->createPlayer()V

    .line 414
    :cond_0
    iget-object p1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz p1, :cond_1

    iget-boolean p1, p0, LBanks/CSound;->bLoaded:Z

    if-eqz p1, :cond_1

    .line 415
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object p1, p1, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {p1}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    .line 416
    iget-object p1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {p1, v2}, LBanks/MediaSound;->setVolume([F)V

    .line 417
    iget-object p1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    invoke-virtual {p1}, LBanks/MediaSound;->play()V

    .line 418
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v0, p1, LApplication/CSoundPlayer;->maxMediaSound:I

    iget-object v2, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v3, v2, LApplication/CSoundPlayer;->actMediaSound:I

    add-int/2addr v3, v1

    iput v3, v2, LApplication/CSoundPlayer;->actMediaSound:I

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, LApplication/CSoundPlayer;->maxMediaSound:I

    goto/16 :goto_3

    .line 420
    :cond_1
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    goto/16 :goto_3

    .line 423
    :cond_2
    :try_start_0
    invoke-virtual {p0}, LBanks/CSound;->getRate()F

    move-result p1

    iput p1, p0, LBanks/CSound;->streamRate:F

    const-wide/16 v5, 0x96

    .line 424
    iput-wide v5, p0, LBanks/CSound;->streamDelay:J

    const/high16 v3, 0x3f800000    # 1.0f

    div-float/2addr v3, p1

    .line 425
    iget p1, p0, LBanks/CSound;->length:I

    iget v7, p0, LBanks/CSound;->nLoops:I

    mul-int p1, p1, v7

    int-to-long v7, p1

    add-long/2addr v7, v5

    long-to-float p1, v7

    mul-float v3, v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v5, p1

    iput-wide v5, p0, LBanks/CSound;->streamDuration:J

    .line 430
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v5, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget-short v6, p0, LBanks/CSound;->handle:S

    aget v7, v2, v0

    aget v8, v2, v1

    const/4 v9, 0x0

    iget p1, p0, LBanks/CSound;->nLoops:I

    if-gtz p1, :cond_3

    const/4 v10, -0x1

    goto :goto_0

    :cond_3
    add-int/lit8 v4, p1, -0x1

    move v10, v4

    :goto_0
    iget v11, p0, LBanks/CSound;->streamRate:F

    invoke-virtual/range {v5 .. v11}, LBanks/SoundPoolSound;->play(IFFIIF)I

    move-result p1

    iput p1, p0, LBanks/CSound;->streamID:I

    if-gtz p1, :cond_4

    .line 435
    iput-boolean v0, p0, LBanks/CSound;->bPrepared:Z

    .line 436
    iput-boolean v0, p0, LBanks/CSound;->bLoaded:Z

    .line 437
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "asking to play handle:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v0, p0, LBanks/CSound;->handle:S

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " but not ready ..."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_1

    .line 439
    :cond_4
    iput-boolean v1, p0, LBanks/CSound;->bLoaded:Z

    .line 440
    iget-object p1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    iget-object v0, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    iget-wide v2, p0, LBanks/CSound;->streamDuration:J

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 443
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "stream ID: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, LBanks/CSound;->streamID:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " Playing sound ID: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, LBanks/CSound;->soundID:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 444
    iget p1, p0, LBanks/CSound;->nLoops:I

    if-nez p1, :cond_5

    const-wide/16 v2, -0x1

    goto :goto_2

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    :goto_2
    iput-wide v2, p0, LBanks/CSound;->streamStart:J

    .line 445
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v0, p1, LApplication/CSoundPlayer;->maxSoundPool:I

    iget-object v2, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v3, v2, LApplication/CSoundPlayer;->actSoundPool:I

    add-int/2addr v3, v1

    iput v3, v2, LApplication/CSoundPlayer;->actSoundPool:I

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, LApplication/CSoundPlayer;->maxSoundPool:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 448
    sget-boolean v0, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz v0, :cond_6

    .line 449
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    const-string p1, "postponed ..."

    .line 450
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public stop()V
    .locals 4

    .line 457
    iget v0, p0, LBanks/CSound;->soundID:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 458
    iget-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz v0, :cond_2

    .line 459
    invoke-virtual {v0}, LBanks/MediaSound;->release()V

    const/4 v0, 0x0

    .line 460
    iput-object v0, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    const-string v0, "Destroying ..."

    .line 461
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 462
    iput-boolean v1, p0, LBanks/CSound;->bPrepared:Z

    .line 463
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v2, v0, LApplication/CSoundPlayer;->actMediaSound:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, LApplication/CSoundPlayer;->actMediaSound:I

    goto :goto_1

    .line 466
    :cond_0
    iget v0, p0, LBanks/CSound;->streamID:I

    if-eq v0, v2, :cond_2

    .line 468
    :try_start_0
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget v3, v0, LApplication/CSoundPlayer;->actSoundPool:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v0, LApplication/CSoundPlayer;->actSoundPool:I

    .line 469
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v0, v0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v3, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v0, v3}, LBanks/SoundPoolSound;->stop(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 471
    sget-boolean v3, LRuntime/MMFRuntime;->isDebuggable:Z

    if-eqz v3, :cond_1

    .line 472
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 474
    :cond_1
    :goto_0
    iput v2, p0, LBanks/CSound;->streamID:I

    .line 475
    iput-boolean v1, p0, LBanks/CSound;->bLoaded:Z

    .line 479
    :cond_2
    :goto_1
    iput-boolean v1, p0, LBanks/CSound;->bPlaying:Z

    return-void
.end method

.method public tick()V
    .locals 6

    .line 644
    iget v0, p0, LBanks/CSound;->streamID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-wide v2, p0, LBanks/CSound;->streamStart:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 645
    iget-object v0, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    invoke-virtual {v0, p0}, LApplication/CSoundPlayer;->removeSound(LBanks/CSound;)V

    const/4 v0, 0x0

    .line 646
    iput-boolean v0, p0, LBanks/CSound;->bPlaying:Z

    .line 647
    iput v1, p0, LBanks/CSound;->streamID:I

    :cond_0
    return-void
.end method

.method public updateVolume(F)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "volume"
        }
    .end annotation

    .line 180
    invoke-virtual {p0, p1}, LBanks/CSound;->getVolumes(F)[F

    move-result-object v0

    .line 182
    iget v1, p0, LBanks/CSound;->soundID:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 183
    iget-object p1, p0, LBanks/CSound;->mediaSound:LBanks/MediaSound;

    if-eqz p1, :cond_2

    .line 184
    invoke-virtual {p1, v0}, LBanks/MediaSound;->setVolume([F)V

    goto :goto_0

    .line 186
    :cond_0
    iget v1, p0, LBanks/CSound;->streamID:I

    if-eq v1, v2, :cond_2

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_1

    .line 188
    invoke-virtual {p0}, LBanks/CSound;->getRate()F

    move-result p1

    .line 190
    iget-wide v1, p0, LBanks/CSound;->streamDuration:J

    long-to-float v1, v1

    div-float/2addr v1, p1

    float-to-long v1, v1

    iput-wide v1, p0, LBanks/CSound;->streamDuration:J

    .line 191
    iget-object v1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object v1, v1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v2, p0, LBanks/CSound;->streamID:I

    invoke-virtual {v1, v2, p1}, LBanks/SoundPoolSound;->setRate(IF)V

    .line 192
    iput p1, p0, LBanks/CSound;->streamRate:F

    .line 193
    iget-object p1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 194
    iget-object p1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    iget-object v1, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 195
    iget-object p1, p0, LBanks/CSound;->mHandlerOffPool:Landroid/os/Handler;

    iget-object v1, p0, LBanks/CSound;->poolKiller:Ljava/lang/Runnable;

    iget-wide v2, p0, LBanks/CSound;->streamDuration:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 198
    :cond_1
    iget-object p1, p0, LBanks/CSound;->sPlayer:LApplication/CSoundPlayer;

    iget-object p1, p1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    iget v1, p0, LBanks/CSound;->streamID:I

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {p1, v1, v2, v0}, LBanks/SoundPoolSound;->setVolume(IFF)V

    :cond_2
    :goto_0
    return-void
.end method
