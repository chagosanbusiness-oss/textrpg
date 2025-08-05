.class public LApplication/CSoundPlayer;
.super Ljava/lang/Object;
.source "CSoundPlayer.java"


# static fields
.field public static final SNDF_LOADONCALL:I = 0x10

.field public static final SNDF_PLAYFROMDISK:I = 0x20

.field public static final nChannels:I = 0x30


# instance fields
.field private AudioFocus:Z

.field public actMediaSound:I

.field public actSoundPool:I

.field public app:LApplication/CRunApp;

.field public attributes:Landroid/media/AudioAttributes;

.field public audioFocusFusion:LApplication/AudioFocusFusion;

.field protected audioMgr:Landroid/media/AudioManager;

.field private audioflistener:LApplication/AudioFocusFusion$AudioFocusListener;

.field public bMultipleSounds:Z

.field bOn:Z

.field protected channels:[LBanks/CSoundChannel;

.field private mainPan:F

.field private mainVolume:F

.field public maxMediaSound:I

.field public maxSoundPool:I

.field public soundPoolSound:LBanks/SoundPoolSound;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "a"
        }
    .end annotation

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, LApplication/CSoundPlayer;->bOn:Z

    .line 46
    iput-boolean v0, p0, LApplication/CSoundPlayer;->bMultipleSounds:Z

    const/high16 v0, 0x3f800000    # 1.0f

    .line 50
    iput v0, p0, LApplication/CSoundPlayer;->mainVolume:F

    const/4 v0, 0x0

    .line 51
    iput v0, p0, LApplication/CSoundPlayer;->mainPan:F

    .line 111
    new-instance v0, LApplication/CSoundPlayer$1;

    invoke-direct {v0, p0}, LApplication/CSoundPlayer$1;-><init>(LApplication/CSoundPlayer;)V

    iput-object v0, p0, LApplication/CSoundPlayer;->audioflistener:LApplication/AudioFocusFusion$AudioFocusListener;

    .line 121
    iput-object p1, p0, LApplication/CSoundPlayer;->app:LApplication/CRunApp;

    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, LApplication/CSoundPlayer;->attributes:Landroid/media/AudioAttributes;

    .line 123
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 124
    new-instance p1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {p1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v0, 0xe

    .line 125
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    const/4 v0, 0x2

    .line 126
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    const/16 v0, 0x100

    .line 127
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    .line 128
    invoke-virtual {p1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object p1

    iput-object p1, p0, LApplication/CSoundPlayer;->attributes:Landroid/media/AudioAttributes;

    .line 131
    :cond_0
    iget-object p1, p0, LApplication/CSoundPlayer;->audioMgr:Landroid/media/AudioManager;

    if-nez p1, :cond_1

    .line 132
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, LApplication/CSoundPlayer;->audioMgr:Landroid/media/AudioManager;

    .line 134
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x11

    if-lt p1, v0, :cond_2

    .line 136
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Sample rate for device: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LApplication/CSoundPlayer;->audioMgr:Landroid/media/AudioManager;

    const-string v1, "android.media.property.OUTPUT_SAMPLE_RATE"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_0

    .line 139
    :cond_2
    iget-object p1, p0, LApplication/CSoundPlayer;->audioMgr:Landroid/media/AudioManager;

    const-string v0, "android.media.property.OUTPUT_SAMPLE_RATE=44100"

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 143
    :goto_0
    new-instance p1, LApplication/AudioFocusFusion;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LApplication/CSoundPlayer;->attributes:Landroid/media/AudioAttributes;

    invoke-direct {p1, v0, v1}, LApplication/AudioFocusFusion;-><init>(Landroid/content/Context;Landroid/media/AudioAttributes;)V

    iput-object p1, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    .line 144
    iget-object v0, p0, LApplication/CSoundPlayer;->audioflistener:LApplication/AudioFocusFusion$AudioFocusListener;

    invoke-virtual {p1, v0}, LApplication/AudioFocusFusion;->setAudioFocusListener(LApplication/AudioFocusFusion$AudioFocusListener;)V

    .line 146
    iget-object p1, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {p1}, LApplication/AudioFocusFusion;->getAudioFocus()Z

    move-result p1

    iput-boolean p1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    .line 148
    new-instance p1, LBanks/SoundPoolSound;

    iget-object v0, p0, LApplication/CSoundPlayer;->attributes:Landroid/media/AudioAttributes;

    invoke-direct {p1, v0}, LBanks/SoundPoolSound;-><init>(Landroid/media/AudioAttributes;)V

    iput-object p1, p0, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    const/16 p1, 0x30

    new-array p1, p1, [LBanks/CSoundChannel;

    .line 149
    iput-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    const/4 p1, 0x0

    .line 151
    :goto_1
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    array-length v1, v0

    if-ge p1, v1, :cond_3

    .line 152
    new-instance v1, LBanks/CSoundChannel;

    invoke-direct {v1}, LBanks/CSoundChannel;-><init>()V

    aput-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 154
    :cond_3
    invoke-virtual {p0}, LApplication/CSoundPlayer;->getVolume()F

    return-void
.end method

.method static synthetic access$002(LApplication/CSoundPlayer;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    return p1
.end method


# virtual methods
.method public getChannel(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 583
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 585
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-object v1, v1, LBanks/CSound;->soundName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getChannelDuration(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 610
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 612
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->getDuration()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getChannelSampleName(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_1

    const/16 v0, 0x30

    if-ge p1, v0, :cond_1

    .line 598
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_1

    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v0}, LBanks/CSound;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v0}, LBanks/CSound;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 600
    :cond_0
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-object p1, p1, LBanks/CSound;->soundName:Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public getFrequency(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_1

    const/16 v0, 0x30

    if-ge p1, v0, :cond_1

    .line 798
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget v0, v0, LBanks/CSoundChannel;->frequency:I

    if-lez v0, :cond_0

    .line 799
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget p1, p1, LBanks/CSoundChannel;->frequency:I

    return p1

    .line 800
    :cond_0
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_1

    .line 801
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget p1, p1, LBanks/CSound;->frequency:I

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getPan()F
    .locals 1

    .line 108
    iget v0, p0, LApplication/CSoundPlayer;->mainPan:F

    return v0
.end method

.method public getPanChannel(I)F
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 727
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget p1, p1, LBanks/CSoundChannel;->pan:F

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getPositionChannel(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 643
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 645
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->getPosition()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getSampleDuration(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 620
    invoke-virtual {p0, p1}, LApplication/CSoundPlayer;->getChannel(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 623
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->getDuration()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getSampleFrequency(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 808
    invoke-virtual {p0, p1}, LApplication/CSoundPlayer;->getChannel(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 811
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 812
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget p1, p1, LBanks/CSound;->frequency:I

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getSamplePan(Ljava/lang/String;)F
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 734
    invoke-virtual {p0, p1}, LApplication/CSoundPlayer;->getChannel(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_1

    .line 737
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 738
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget p1, p1, LBanks/CSound;->pan:F

    return p1

    .line 740
    :cond_0
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget p1, p1, LBanks/CSoundChannel;->pan:F

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getSamplePosition(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 653
    invoke-virtual {p0, p1}, LApplication/CSoundPlayer;->getChannel(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 656
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->getPosition()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getSampleVolume(Ljava/lang/String;)F
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 700
    invoke-virtual {p0, p1}, LApplication/CSoundPlayer;->getChannel(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 703
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget p1, p1, LBanks/CSound;->volume:F

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getVolume()F
    .locals 1

    .line 88
    iget v0, p0, LApplication/CSoundPlayer;->mainVolume:F

    return v0
.end method

.method public getVolumeChannel(I)F
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 693
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget p1, p1, LBanks/CSoundChannel;->volume:F

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isChannelPaused(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 428
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 430
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->isPaused()Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isChannelPlaying(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 416
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->isPlaying()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isSamplePaused(S)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x30

    if-ge v1, v2, :cond_1

    .line 398
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v2, :cond_0

    .line 400
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v2, v2, LBanks/CSound;->handle:S

    if-ne v2, p1, :cond_0

    .line 402
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v2}, LBanks/CSound;->isPaused()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public isSamplePlaying(S)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x30

    if-ge v1, v2, :cond_1

    .line 379
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v2, :cond_0

    .line 381
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v2, v2, LBanks/CSound;->handle:S

    if-ne v2, p1, :cond_0

    .line 383
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v2}, LBanks/CSound;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public isSoundPlaying()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x30

    if-ge v1, v2, :cond_1

    .line 363
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v2, :cond_0

    .line 365
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v2}, LBanks/CSound;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public lockChannel(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 850
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    const/4 v0, 0x1

    iput-boolean v0, p1, LBanks/CSoundChannel;->locked:Z

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 474
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 476
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->pause()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public pause(S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 444
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 446
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    .line 448
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->pause()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public pause2()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x30

    if-ge v1, v2, :cond_1

    .line 487
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v2, :cond_0

    .line 489
    iget-object v2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v2}, LBanks/CSound;->pause2()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 492
    :cond_1
    iget-boolean v1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-eqz v1, :cond_2

    .line 493
    iget-object v1, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {v1}, LApplication/AudioFocusFusion;->abandonAudioFocus()V

    .line 494
    iput-boolean v0, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    :cond_2
    return-void
.end method

.method public pauseAllChannels()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 503
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 505
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->pause()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public pauseChannel(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 555
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 557
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->pause()V

    :cond_0
    return-void
.end method

.method public play(SIIZIII)V
    .locals 5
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
            "handle",
            "nLoops",
            "channel",
            "bPrio",
            "_volume",
            "_pan",
            "_freq"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 166
    :goto_0
    iget-boolean v3, p0, LApplication/CSoundPlayer;->bOn:Z

    if-nez v3, :cond_1

    return-void

    .line 171
    :cond_1
    iget-object v3, p0, LApplication/CSoundPlayer;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->soundBank:LBanks/CSoundBank;

    invoke-virtual {v3, p1}, LBanks/CSoundBank;->newSoundFromHandle(S)LBanks/CSound;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 177
    :cond_2
    iget-boolean v3, p0, LApplication/CSoundPlayer;->bMultipleSounds:Z

    if-nez v3, :cond_3

    const/4 p3, 0x0

    :cond_3
    const/16 v3, 0x30

    if-gez p3, :cond_7

    const/4 p3, 0x0

    :goto_1
    if-ge p3, v3, :cond_5

    .line 194
    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-object v4, v4, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-nez v4, :cond_4

    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-boolean v4, v4, LBanks/CSoundChannel;->locked:Z

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    if-ne p3, v3, :cond_7

    const/4 p3, 0x0

    :goto_3
    if-ge p3, v3, :cond_7

    .line 201
    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-boolean v4, v4, LBanks/CSoundChannel;->locked:Z

    if-nez v4, :cond_6

    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    invoke-virtual {v4, v1}, LBanks/CSoundChannel;->stop(Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_7
    :goto_4
    if-ltz p3, :cond_e

    if-ge p3, v3, :cond_e

    .line 209
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, p3

    invoke-virtual {v1, p4}, LBanks/CSoundChannel;->stop(Z)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_6

    .line 212
    :cond_8
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, p3

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_9

    .line 213
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, p3

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->release()V

    .line 215
    :cond_9
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, p3

    iput-object p1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    .line 217
    invoke-virtual {p1, p4}, LBanks/CSound;->setUninterruptible(Z)V

    .line 218
    invoke-virtual {p1, p2}, LBanks/CSound;->setLoopCount(I)V

    if-eq p5, v0, :cond_a

    .line 222
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    int-to-float p4, p5

    const/high16 p5, 0x42c80000    # 100.0f

    div-float/2addr p4, p5

    iput p4, p2, LBanks/CSoundChannel;->volume:F

    .line 223
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    int-to-float p4, p6

    div-float/2addr p4, p5

    iput p4, p2, LBanks/CSoundChannel;->pan:F

    .line 224
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iput p7, p2, LBanks/CSoundChannel;->frequency:I

    goto :goto_5

    :cond_a
    if-nez v2, :cond_b

    .line 228
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    const/high16 p4, 0x3f800000    # 1.0f

    iput p4, p2, LBanks/CSoundChannel;->volume:F

    .line 229
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    const/4 p4, 0x0

    iput p4, p2, LBanks/CSoundChannel;->pan:F

    .line 230
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iput v0, p2, LBanks/CSoundChannel;->frequency:I

    .line 233
    :cond_b
    :goto_5
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iget p2, p2, LBanks/CSoundChannel;->volume:F

    invoke-virtual {p1, p2}, LBanks/CSound;->setVolume(F)V

    .line 234
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iget p2, p2, LBanks/CSoundChannel;->frequency:I

    if-lez p2, :cond_c

    .line 235
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iget p2, p2, LBanks/CSoundChannel;->frequency:I

    invoke-virtual {p0, p3, p2}, LApplication/CSoundPlayer;->setFrequencyChannel(II)V

    .line 236
    :cond_c
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p3

    iget p2, p2, LBanks/CSoundChannel;->pan:F

    invoke-virtual {p0, p3, p2}, LApplication/CSoundPlayer;->setPanChannel(IF)V

    .line 238
    iget-boolean p2, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-nez p2, :cond_d

    .line 239
    iget-object p2, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {p2}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    move-result p2

    iput-boolean p2, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    .line 241
    :cond_d
    iget-boolean p2, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-eqz p2, :cond_e

    .line 242
    invoke-virtual {p1, p3}, LBanks/CSound;->start(I)V

    :cond_e
    :goto_6
    return-void
.end method

.method public playFile(Ljava/lang/String;IIZIII)V
    .locals 5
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
            "filename",
            "nLoops",
            "channel",
            "bPrio",
            "_volume",
            "_pan",
            "_freq"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 250
    :goto_0
    iget-boolean v3, p0, LApplication/CSoundPlayer;->bOn:Z

    if-nez v3, :cond_1

    return-void

    .line 259
    :cond_1
    :try_start_0
    new-instance v3, LBanks/CSound;

    invoke-direct {v3, p0, p1}, LBanks/CSound;-><init>(LApplication/CSoundPlayer;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    iget-boolean p1, p0, LApplication/CSoundPlayer;->bMultipleSounds:Z

    if-nez p1, :cond_2

    const/4 p3, 0x0

    :cond_2
    const/16 p1, 0x30

    if-gez p3, :cond_6

    const/4 p3, 0x0

    :goto_1
    if-ge p3, p1, :cond_4

    .line 275
    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-object v4, v4, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-nez v4, :cond_3

    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-boolean v4, v4, LBanks/CSoundChannel;->locked:Z

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    if-ne p3, p1, :cond_6

    const/4 p3, 0x0

    :goto_3
    if-ge p3, p1, :cond_6

    .line 282
    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    iget-boolean v4, v4, LBanks/CSoundChannel;->locked:Z

    if-nez v4, :cond_5

    iget-object v4, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v4, v4, p3

    invoke-virtual {v4, v1}, LBanks/CSoundChannel;->stop(Z)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    if-ltz p3, :cond_c

    if-ge p3, p1, :cond_c

    .line 288
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    invoke-virtual {p1, v1}, LBanks/CSoundChannel;->stop(Z)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_6

    .line 291
    :cond_7
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iput-object v3, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    .line 292
    invoke-virtual {v3, p4}, LBanks/CSound;->setUninterruptible(Z)V

    .line 293
    invoke-virtual {v3, p2}, LBanks/CSound;->setLoopCount(I)V

    if-eq p5, v0, :cond_8

    .line 297
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    int-to-float p2, p5

    const/high16 p4, 0x42c80000    # 100.0f

    div-float/2addr p2, p4

    iput p2, p1, LBanks/CSoundChannel;->volume:F

    .line 298
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    int-to-float p2, p6

    div-float/2addr p2, p4

    iput p2, p1, LBanks/CSoundChannel;->pan:F

    .line 299
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iput p7, p1, LBanks/CSoundChannel;->frequency:I

    goto :goto_5

    :cond_8
    if-nez v2, :cond_9

    .line 303
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p1, LBanks/CSoundChannel;->volume:F

    .line 304
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    const/4 p2, 0x0

    iput p2, p1, LBanks/CSoundChannel;->pan:F

    .line 305
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iput v0, p1, LBanks/CSoundChannel;->frequency:I

    .line 308
    :cond_9
    :goto_5
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iget p1, p1, LBanks/CSoundChannel;->volume:F

    invoke-virtual {v3, p1}, LBanks/CSound;->setVolume(F)V

    .line 309
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iget p1, p1, LBanks/CSoundChannel;->frequency:I

    if-lez p1, :cond_a

    .line 310
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iget p1, p1, LBanks/CSoundChannel;->frequency:I

    invoke-virtual {p0, p3, p1}, LApplication/CSoundPlayer;->setFrequencyChannel(II)V

    .line 311
    :cond_a
    iget-object p1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p1, p3

    iget p1, p1, LBanks/CSoundChannel;->pan:F

    invoke-virtual {p0, p3, p1}, LApplication/CSoundPlayer;->setPanChannel(IF)V

    .line 313
    iget-boolean p1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-nez p1, :cond_b

    .line 314
    iget-object p1, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {p1}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    move-result p1

    iput-boolean p1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    .line 315
    :cond_b
    iget-boolean p1, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-eqz p1, :cond_c

    .line 316
    invoke-virtual {v3, p3}, LBanks/CSound;->start(I)V

    :catchall_0
    :cond_c
    :goto_6
    return-void
.end method

.method public release()V
    .locals 1

    .line 337
    iget-object v0, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    if-eqz v0, :cond_0

    .line 338
    invoke-virtual {v0}, LApplication/AudioFocusFusion;->abandonAudioFocus()V

    .line 339
    iget-object v0, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {v0}, LApplication/AudioFocusFusion;->dispose()V

    :cond_0
    return-void
.end method

.method public removeSound(LBanks/CSound;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sound"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 839
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-ne v1, p1, :cond_0

    .line 841
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, LBanks/CSoundChannel;->stop(Z)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public resume()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 515
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 517
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->resume()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public resume(S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 459
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 461
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    .line 463
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->resume()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public resume2()V
    .locals 2

    .line 526
    iget-boolean v0, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    if-nez v0, :cond_0

    .line 527
    iget-object v0, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {v0}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    move-result v0

    iput-boolean v0, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_2

    .line 531
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_1

    .line 533
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->resume2()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public resumeAllChannels()V
    .locals 2

    .line 540
    iget-object v0, p0, LApplication/CSoundPlayer;->audioFocusFusion:LApplication/AudioFocusFusion;

    invoke-virtual {v0}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    move-result v0

    iput-boolean v0, p0, LApplication/CSoundPlayer;->AudioFocus:Z

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 544
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 546
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->resume()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public resumeChannel(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 572
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1}, LBanks/CSound;->resume()V

    :cond_0
    return-void
.end method

.method public setFrequency(SI)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "frequency"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 782
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 784
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    .line 786
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iput p2, v1, LBanks/CSound;->frequency:I

    .line 787
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iput p2, v1, LBanks/CSoundChannel;->frequency:I

    .line 788
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    const/high16 v2, -0x40800000    # -1.0f

    invoke-virtual {v1, v2}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setFrequencyChannel(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "channel",
            "frequency"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 665
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iput p2, v0, LBanks/CSoundChannel;->frequency:I

    .line 667
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 669
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iput p2, v0, LBanks/CSound;->frequency:I

    .line 670
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p2, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    const/high16 p2, -0x40800000    # -1.0f

    invoke-virtual {p1, p2}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    return-void
.end method

.method public setMultipleSounds(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bMultiple"
        }
    .end annotation

    .line 321
    iput-boolean p1, p0, LApplication/CSoundPlayer;->bMultipleSounds:Z

    return-void
.end method

.method public setPan(F)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pan"
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    const/high16 p1, -0x40800000    # -1.0f

    .line 99
    :cond_1
    iput p1, p0, LApplication/CSoundPlayer;->mainPan:F

    const/4 p1, 0x0

    .line 101
    :goto_0
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    array-length v2, v1

    if-ge p1, v2, :cond_3

    .line 102
    aget-object v1, v1, p1

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_2

    .line 103
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, p1

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1, v0}, LBanks/CSound;->updateVolume(F)V

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public setPan(SF)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "pan"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 822
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 824
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 826
    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 827
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iput p2, v1, LBanks/CSound;->pan:F

    .line 828
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    const/high16 v2, -0x40000000    # -2.0f

    invoke-virtual {v1, v2}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setPanChannel(IF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "channel",
            "pan"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 712
    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 713
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iput p2, v0, LBanks/CSoundChannel;->pan:F

    .line 715
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 717
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iput p2, v0, LBanks/CSound;->pan:F

    .line 718
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, p2, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    const/high16 p2, -0x40000000    # -2.0f

    invoke-virtual {p1, p2}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    return-void
.end method

.method public setPosition(SI)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "pos"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 750
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 752
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    .line 754
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1, p2}, LBanks/CSound;->setPosition(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setPositionChannel(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "channel",
            "pos"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 632
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_0

    .line 634
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {p1, p2}, LBanks/CSound;->setPosition(I)V

    :cond_0
    return-void
.end method

.method public setVolume(F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "volume"
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    const/4 p1, 0x0

    .line 74
    :cond_1
    iget v0, p0, LApplication/CSoundPlayer;->mainVolume:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_2

    return-void

    .line 77
    :cond_2
    iput p1, p0, LApplication/CSoundPlayer;->mainVolume:F

    const/4 p1, 0x0

    .line 79
    :goto_0
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    array-length v1, v0

    if-ge p1, v1, :cond_4

    .line 80
    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v0, :cond_3

    .line 81
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v0, v1}, LBanks/CSound;->updateVolume(F)V

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public setVolume(SF)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "volume"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 765
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 767
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 769
    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 770
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iput p2, v1, LBanks/CSound;->volume:F

    .line 771
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1, p2}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setVolumeChannel(IF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "channel",
            "volume"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 679
    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 680
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v0, v0, p1

    iput p2, v0, LBanks/CSoundChannel;->volume:F

    .line 682
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p1

    iget-object p2, p2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz p2, :cond_0

    .line 684
    iget-object p2, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p2, p2, p1

    iget-object p2, p2, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    iget p1, p1, LBanks/CSoundChannel;->volume:F

    invoke-virtual {p2, p1}, LBanks/CSound;->updateVolume(F)V

    :cond_0
    return-void
.end method

.method public stop(S)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 348
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 350
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    iget-short v1, v1, LBanks/CSound;->handle:S

    if-ne v1, p1, :cond_0

    .line 352
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, LBanks/CSoundChannel;->stop(Z)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public stopAllSounds()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 329
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v2, v1, v0

    if-eqz v2, :cond_0

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 330
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, LBanks/CSoundChannel;->stop(Z)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public stopChannel(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 565
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, LBanks/CSoundChannel;->stop(Z)Z

    :cond_0
    return-void
.end method

.method public tick()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x30

    if-ge v0, v1, :cond_1

    .line 865
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    if-eqz v1, :cond_0

    .line 866
    iget-object v1, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CSoundChannel;->currentSound:LBanks/CSound;

    invoke-virtual {v1}, LBanks/CSound;->tick()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public unlockChannel(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "channel"
        }
    .end annotation

    if-ltz p1, :cond_0

    const/16 v0, 0x30

    if-ge p1, v0, :cond_0

    .line 858
    iget-object v0, p0, LApplication/CSoundPlayer;->channels:[LBanks/CSoundChannel;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    iput-boolean v0, p1, LBanks/CSoundChannel;->locked:Z

    :cond_0
    return-void
.end method
