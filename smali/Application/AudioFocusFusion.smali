.class public LApplication/AudioFocusFusion;
.super Ljava/lang/Object;
.source "AudioFocusFusion.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LApplication/AudioFocusFusion$AudioFocusListener;
    }
.end annotation


# static fields
.field private static DUCK_AUDIO_AT:I = 0x0

.field private static DUCK_AUDIO_TO:I = 0x0

.field private static final DUCK_DURATION:I = 0x5dc

.field private static final FOCUS_GAIN_TYPE:I = 0x1

.field private static final STREAM_TYPE:I = 0x3

.field private static final TAG:Ljava/lang/String; = "MMFRuntime"

.field private static final USE_BUILDER_FOCUS_REQUEST:Z


# instance fields
.field private audioFocus:Z

.field private final audioManager:Landroid/media/AudioManager;

.field private audiofocusListener:LApplication/AudioFocusFusion$AudioFocusListener;

.field private final context:Landroid/content/Context;

.field private final controller:Landroid/media/session/MediaController;

.field private handler:Landroid/os/Handler;

.field private final mediaSession:Landroid/media/session/MediaSession;

.field private final request:Landroid/media/AudioFocusRequest;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, LApplication/AudioFocusFusion;->USE_BUILDER_FOCUS_REQUEST:Z

    .line 52
    sput v1, LApplication/AudioFocusFusion;->DUCK_AUDIO_TO:I

    .line 53
    sput v1, LApplication/AudioFocusFusion;->DUCK_AUDIO_AT:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/media/AudioAttributes;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "context",
            "attributes"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, LApplication/AudioFocusFusion;->handler:Landroid/os/Handler;

    .line 69
    iput-object p1, p0, LApplication/AudioFocusFusion;->context:Landroid/content/Context;

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x15

    if-lt v0, v2, :cond_0

    .line 72
    new-instance v0, Landroid/media/session/MediaSession;

    const-string v2, "AudioFusion"

    invoke-direct {v0, p1, v2}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, LApplication/AudioFocusFusion;->mediaSession:Landroid/media/session/MediaSession;

    .line 73
    new-instance v2, Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-direct {v2, p1, v0}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    iput-object v2, p0, LApplication/AudioFocusFusion;->controller:Landroid/media/session/MediaController;

    goto :goto_0

    .line 76
    :cond_0
    iput-object v1, p0, LApplication/AudioFocusFusion;->controller:Landroid/media/session/MediaController;

    .line 77
    iput-object v1, p0, LApplication/AudioFocusFusion;->mediaSession:Landroid/media/session/MediaSession;

    :goto_0
    const-string v0, "audio"

    .line 80
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    .line 82
    sget-boolean p1, LApplication/AudioFocusFusion;->USE_BUILDER_FOCUS_REQUEST:Z

    if-eqz p1, :cond_1

    .line 83
    new-instance p1, Landroid/media/AudioFocusRequest$Builder;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    .line 84
    invoke-virtual {p1, p2}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    .line 85
    invoke-virtual {p1, v0}, Landroid/media/AudioFocusRequest$Builder;->setAcceptsDelayedFocusGain(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    .line 86
    invoke-virtual {p1, v0}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    .line 87
    invoke-virtual {p1, p0}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    .line 88
    invoke-virtual {p1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object p1

    iput-object p1, p0, LApplication/AudioFocusFusion;->request:Landroid/media/AudioFocusRequest;

    goto :goto_1

    .line 90
    :cond_1
    iput-object v1, p0, LApplication/AudioFocusFusion;->request:Landroid/media/AudioFocusRequest;

    .line 92
    :goto_1
    invoke-virtual {p0}, LApplication/AudioFocusFusion;->getMaxVolume()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3dcccccd    # 0.1f

    mul-float p1, p1, p2

    float-to-int p1, p1

    sput p1, LApplication/AudioFocusFusion;->DUCK_AUDIO_TO:I

    .line 93
    invoke-virtual {p0}, LApplication/AudioFocusFusion;->getVolume()I

    move-result p1

    sput p1, LApplication/AudioFocusFusion;->DUCK_AUDIO_AT:I

    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, LApplication/AudioFocusFusion;->audioFocus:Z

    return-void
.end method

.method static synthetic access$000(LApplication/AudioFocusFusion;)Landroid/media/session/MediaController;
    .locals 0

    .line 40
    iget-object p0, p0, LApplication/AudioFocusFusion;->controller:Landroid/media/session/MediaController;

    return-object p0
.end method

.method private animateAudio(II)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "from",
            "to"
        }
    .end annotation

    .line 202
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 v2, 0x1

    aput p2, v1, v2

    .line 203
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    const-wide/16 v1, 0x5dc

    .line 204
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 205
    new-instance v1, LApplication/AudioFocusFusion$2;

    invoke-direct {v1, p0, p1, p2}, LApplication/AudioFocusFusion$2;-><init>(LApplication/AudioFocusFusion;II)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 221
    new-instance p1, LApplication/AudioFocusFusion$3;

    invoke-direct {p1, p0}, LApplication/AudioFocusFusion$3;-><init>(LApplication/AudioFocusFusion;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 227
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private onAudioFocusGain()V
    .locals 2

    const-string v0, "MMFRuntime"

    const-string v1, "audio focus change to gain ..."

    .line 180
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    sget v0, LApplication/AudioFocusFusion;->DUCK_AUDIO_TO:I

    sget v1, LApplication/AudioFocusFusion;->DUCK_AUDIO_AT:I

    invoke-direct {p0, v0, v1}, LApplication/AudioFocusFusion;->animateAudio(II)V

    const/4 v0, 0x1

    .line 182
    iput-boolean v0, p0, LApplication/AudioFocusFusion;->audioFocus:Z

    .line 183
    iget-object v1, p0, LApplication/AudioFocusFusion;->audiofocusListener:LApplication/AudioFocusFusion$AudioFocusListener;

    if-eqz v1, :cond_0

    .line 184
    invoke-interface {v1, v0}, LApplication/AudioFocusFusion$AudioFocusListener;->callback(Z)V

    :cond_0
    return-void
.end method

.method private onAudioFocusLoss()V
    .locals 2

    const-string v0, "MMFRuntime"

    const-string v1, "audio focus change to loss ..."

    .line 188
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 189
    iput-boolean v0, p0, LApplication/AudioFocusFusion;->audioFocus:Z

    .line 190
    invoke-virtual {p0}, LApplication/AudioFocusFusion;->abandonAudioFocus()V

    .line 191
    iget-object v1, p0, LApplication/AudioFocusFusion;->audiofocusListener:LApplication/AudioFocusFusion$AudioFocusListener;

    if-eqz v1, :cond_0

    .line 192
    invoke-interface {v1, v0}, LApplication/AudioFocusFusion$AudioFocusListener;->callback(Z)V

    :cond_0
    return-void
.end method

.method private onAudioFocusLossCanDuck()V
    .locals 2

    const-string v0, "MMFRuntime"

    const-string v1, "audio focus change to loss can duck ..."

    .line 196
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-virtual {p0}, LApplication/AudioFocusFusion;->getVolume()I

    move-result v0

    sput v0, LApplication/AudioFocusFusion;->DUCK_AUDIO_AT:I

    .line 198
    sget v1, LApplication/AudioFocusFusion;->DUCK_AUDIO_TO:I

    invoke-direct {p0, v0, v1}, LApplication/AudioFocusFusion;->animateAudio(II)V

    return-void
.end method


# virtual methods
.method public abandonAudioFocus()V
    .locals 2

    .line 124
    sget-boolean v0, LApplication/AudioFocusFusion;->USE_BUILDER_FOCUS_REQUEST:Z

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, LApplication/AudioFocusFusion;->request:Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    :goto_0
    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, LApplication/AudioFocusFusion;->audioFocus:Z

    return-void
.end method

.method public dispose()V
    .locals 2

    .line 102
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 103
    iget-object v0, p0, LApplication/AudioFocusFusion;->mediaSession:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V

    .line 106
    :cond_0
    invoke-virtual {p0}, LApplication/AudioFocusFusion;->abandonAudioFocus()V

    return-void
.end method

.method public getAudioFocus()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, LApplication/AudioFocusFusion;->audioFocus:Z

    return v0
.end method

.method public getMaxVolume()I
    .locals 2

    .line 137
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    return v0
.end method

.method public getVolume()I
    .locals 2

    .line 133
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    return v0
.end method

.method public onAudioFocusChange(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "focusChange"
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "A change in audio focus was detected with focus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MMFRuntime"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x3

    if-eq p1, v0, :cond_3

    const/4 v0, -0x2

    if-eq p1, v0, :cond_2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    invoke-direct {p0}, LApplication/AudioFocusFusion;->onAudioFocusGain()V

    goto :goto_0

    .line 163
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_4

    .line 164
    iget-object p1, p0, LApplication/AudioFocusFusion;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    .line 165
    iget-object p1, p0, LApplication/AudioFocusFusion;->handler:Landroid/os/Handler;

    new-instance v0, LApplication/AudioFocusFusion$1;

    invoke-direct {v0, p0}, LApplication/AudioFocusFusion$1;-><init>(LApplication/AudioFocusFusion;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 174
    :cond_2
    invoke-direct {p0}, LApplication/AudioFocusFusion;->onAudioFocusLoss()V

    goto :goto_0

    .line 160
    :cond_3
    invoke-direct {p0}, LApplication/AudioFocusFusion;->onAudioFocusLossCanDuck()V

    :cond_4
    :goto_0
    return-void
.end method

.method public requestAudioFocus()Z
    .locals 3

    .line 115
    sget-boolean v0, LApplication/AudioFocusFusion;->USE_BUILDER_FOCUS_REQUEST:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    iget-object v2, p0, LApplication/AudioFocusFusion;->request:Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result v0

    goto :goto_0

    .line 118
    :cond_0
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {v0, p0, v2, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    :goto_0
    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public setAudioFocusListener(LApplication/AudioFocusFusion$AudioFocusListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "afl"
        }
    .end annotation

    .line 98
    iput-object p1, p0, LApplication/AudioFocusFusion;->audiofocusListener:LApplication/AudioFocusFusion$AudioFocusListener;

    return-void
.end method

.method public setVolume(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "volume"
        }
    .end annotation

    .line 141
    iget-object v0, p0, LApplication/AudioFocusFusion;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    return-void
.end method
