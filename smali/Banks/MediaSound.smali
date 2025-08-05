.class public LBanks/MediaSound;
.super Ljava/lang/Object;
.source "MediaSound.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LBanks/MediaSound$MediaSoundListener;
    }
.end annotation


# static fields
.field public static final ASSET_PLAYING:I = 0x3

.field public static final RESOURCE_PLAYING:I = 0x2

.field public static final STATE_LOADING:I = 0x4

.field public static final STATE_PAUSED:I = 0x2

.field public static final STATE_PLAYING:I = 0x1

.field public static final STATE_PREPARED:I = 0x5

.field public static final STATE_STOP:I = 0x3

.field public static final URI_PLAYING:I = 0x1


# instance fields
.field private audioAttributes:Landroid/media/AudioAttributes;

.field private audioFocusFusion:LApplication/AudioFocusFusion;

.field private completionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private context:Landroid/content/Context;

.field private errorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private fd:Landroid/content/res/AssetFileDescriptor;

.field private filePlaying:I

.field private handle:I

.field private mediaPlayerIndex:I

.field private mediaSoundListener:LBanks/MediaSound$MediaSoundListener;

.field private mp:[Landroid/media/MediaPlayer;

.field private nLoops:I

.field private preparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field private resourceId:I

.field private state:I

.field private uri:Landroid/net/Uri;

.field private volumes:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;[FIILandroid/media/AudioAttributes;LApplication/AudioFocusFusion;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "vol",
            "handle",
            "loops",
            "audioAttributes",
            "audioFocusFusion"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 43
    iput v0, p0, LBanks/MediaSound;->state:I

    const/4 v1, -0x1

    .line 46
    iput v1, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    const/4 v1, 0x0

    .line 56
    iput-object v1, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    .line 57
    iput-object v1, p0, LBanks/MediaSound;->audioFocusFusion:LApplication/AudioFocusFusion;

    .line 449
    new-instance v2, LBanks/MediaSound$2;

    invoke-direct {v2, p0}, LBanks/MediaSound$2;-><init>(LBanks/MediaSound;)V

    iput-object v2, p0, LBanks/MediaSound;->completionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 537
    new-instance v2, LBanks/MediaSound$3;

    invoke-direct {v2, p0}, LBanks/MediaSound$3;-><init>(LBanks/MediaSound;)V

    iput-object v2, p0, LBanks/MediaSound;->errorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 578
    new-instance v2, LBanks/MediaSound$4;

    invoke-direct {v2, p0}, LBanks/MediaSound$4;-><init>(LBanks/MediaSound;)V

    iput-object v2, p0, LBanks/MediaSound;->preparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 60
    iput-object p1, p0, LBanks/MediaSound;->context:Landroid/content/Context;

    .line 61
    iput-object p2, p0, LBanks/MediaSound;->volumes:[F

    .line 62
    iput p3, p0, LBanks/MediaSound;->handle:I

    .line 63
    iput-object v1, p0, LBanks/MediaSound;->mediaSoundListener:LBanks/MediaSound$MediaSoundListener;

    .line 64
    iput p4, p0, LBanks/MediaSound;->nLoops:I

    const/4 p1, 0x1

    if-ne p4, p1, :cond_0

    const/4 v0, 0x1

    .line 65
    :cond_0
    new-array p1, v0, [Landroid/media/MediaPlayer;

    iput-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    .line 66
    iput-object p5, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    .line 67
    iput-object p6, p0, LBanks/MediaSound;->audioFocusFusion:LApplication/AudioFocusFusion;

    return-void
.end method

.method static synthetic access$000(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->state:I

    return p0
.end method

.method static synthetic access$002(LBanks/MediaSound;I)I
    .locals 0

    .line 21
    iput p1, p0, LBanks/MediaSound;->state:I

    return p1
.end method

.method static synthetic access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$1000(LBanks/MediaSound;)Landroid/net/Uri;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$1100(LBanks/MediaSound;)Landroid/media/MediaPlayer$OnErrorListener;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->errorListener:Landroid/media/MediaPlayer$OnErrorListener;

    return-object p0
.end method

.method static synthetic access$1200(LBanks/MediaSound;)Landroid/media/AudioAttributes;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    return-object p0
.end method

.method static synthetic access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->fd:Landroid/content/res/AssetFileDescriptor;

    return-object p0
.end method

.method static synthetic access$1400(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->resourceId:I

    return p0
.end method

.method static synthetic access$200(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    return p0
.end method

.method static synthetic access$202(LBanks/MediaSound;I)I
    .locals 0

    .line 21
    iput p1, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    return p1
.end method

.method static synthetic access$300(LBanks/MediaSound;)LApplication/AudioFocusFusion;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->audioFocusFusion:LApplication/AudioFocusFusion;

    return-object p0
.end method

.method static synthetic access$400(LBanks/MediaSound;)[F
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->volumes:[F

    return-object p0
.end method

.method static synthetic access$500(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->handle:I

    return p0
.end method

.method static synthetic access$600(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->nLoops:I

    return p0
.end method

.method static synthetic access$606(LBanks/MediaSound;)I
    .locals 1

    .line 21
    iget v0, p0, LBanks/MediaSound;->nLoops:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LBanks/MediaSound;->nLoops:I

    return v0
.end method

.method static synthetic access$700(LBanks/MediaSound;)LBanks/MediaSound$MediaSoundListener;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->mediaSoundListener:LBanks/MediaSound$MediaSoundListener;

    return-object p0
.end method

.method static synthetic access$800(LBanks/MediaSound;)I
    .locals 0

    .line 21
    iget p0, p0, LBanks/MediaSound;->filePlaying:I

    return p0
.end method

.method static synthetic access$900(LBanks/MediaSound;)Landroid/content/Context;
    .locals 0

    .line 21
    iget-object p0, p0, LBanks/MediaSound;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public Create(I)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "resourceId"
        }
    .end annotation

    .line 122
    iput p1, p0, LBanks/MediaSound;->resourceId:I

    .line 123
    iget v0, p0, LBanks/MediaSound;->nLoops:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7fffffff

    :goto_0
    iput v0, p0, LBanks/MediaSound;->nLoops:I

    const/4 v0, 0x2

    .line 124
    iput v0, p0, LBanks/MediaSound;->filePlaying:I

    .line 125
    invoke-virtual {p0}, LBanks/MediaSound;->stop()V

    .line 126
    iget v1, p0, LBanks/MediaSound;->nLoops:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v1, v1

    sub-int/2addr v1, v2

    :goto_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x3

    if-ge v4, v1, :cond_7

    .line 129
    :try_start_0
    iget-object v6, p0, LBanks/MediaSound;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    if-nez v6, :cond_2

    return-void

    .line 132
    :cond_2
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v8, v7, v4

    if-nez v8, :cond_3

    .line 133
    new-instance v8, Landroid/media/MediaPlayer;

    invoke-direct {v8}, Landroid/media/MediaPlayer;-><init>()V

    aput-object v8, v7, v4

    .line 134
    :cond_3
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v7, v7, v4

    iget-object v8, p0, LBanks/MediaSound;->errorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v7, v8}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 135
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v8, v7, v4

    if-eqz v8, :cond_6

    .line 136
    aget-object v7, v7, v4

    invoke-virtual {v7}, Landroid/media/MediaPlayer;->reset()V

    .line 137
    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gez v11, :cond_4

    .line 138
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v7, v7, v4

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_3

    .line 140
    :cond_4
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v8, v7, v4

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v9

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v10

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v12

    invoke-virtual/range {v8 .. v13}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 142
    :goto_3
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v7, v8, :cond_5

    .line 143
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v7, v7, v4

    iget-object v8, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    invoke-virtual {v7, v8}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    goto :goto_4

    .line 145
    :cond_5
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v7, v7, v4

    invoke-virtual {v7, v5}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 146
    :goto_4
    iget-object v7, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v7, v7, v4

    iget-object v8, p0, LBanks/MediaSound;->completionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v7, v8}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 147
    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 148
    iget-object v6, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Landroid/media/MediaPlayer;->prepare()V

    .line 149
    iget-object v6, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v6, v6, v4

    iget-object v7, p0, LBanks/MediaSound;->volumes:[F

    aget v8, v7, v3

    aget v7, v7, v2

    invoke-virtual {v6, v8, v7}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :catch_0
    nop

    goto :goto_5

    :cond_7
    if-eq v1, v2, :cond_8

    .line 154
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, p1, v3

    aget-object p1, p1, v2

    invoke-virtual {v4, p1}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V

    .line 156
    :cond_8
    iput v2, p0, LBanks/MediaSound;->state:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 158
    :goto_5
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, p1, v3

    if-eqz v4, :cond_9

    .line 159
    aget-object p1, p1, v3

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    :cond_9
    if-ne v1, v0, :cond_a

    .line 161
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, p1, v2

    if-eqz v4, :cond_a

    .line 162
    aget-object p1, p1, v2

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    :cond_a
    if-ne v1, v5, :cond_b

    .line 165
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, p1, v0

    if-eqz v1, :cond_b

    .line 166
    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 169
    :cond_b
    :goto_6
    iput v3, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    return-void
.end method

.method public Create(Landroid/content/res/AssetFileDescriptor;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "fd"
        }
    .end annotation

    .line 178
    iput-object p1, p0, LBanks/MediaSound;->fd:Landroid/content/res/AssetFileDescriptor;

    .line 179
    iget v0, p0, LBanks/MediaSound;->nLoops:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7fffffff

    :goto_0
    iput v0, p0, LBanks/MediaSound;->nLoops:I

    const/4 v0, 0x3

    .line 180
    iput v0, p0, LBanks/MediaSound;->filePlaying:I

    .line 181
    invoke-virtual {p0}, LBanks/MediaSound;->stop()V

    .line 182
    iget v1, p0, LBanks/MediaSound;->nLoops:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v1, v1

    sub-int/2addr v1, v2

    :goto_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v1, :cond_6

    .line 185
    :try_start_0
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v6, v5, v4

    if-nez v6, :cond_2

    .line 186
    new-instance v6, Landroid/media/MediaPlayer;

    invoke-direct {v6}, Landroid/media/MediaPlayer;-><init>()V

    aput-object v6, v5, v4

    .line 187
    :cond_2
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v6, v5, v4

    if-eqz v6, :cond_5

    .line 188
    aget-object v5, v5, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer;->reset()V

    .line 189
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-gez v9, :cond_3

    .line 190
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_3

    .line 192
    :cond_3
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v6, v5, v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v8

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v10

    invoke-virtual/range {v6 .. v11}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 194
    :goto_3
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x15

    if-lt v5, v6, :cond_4

    .line 195
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    iget-object v6, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    goto :goto_4

    .line 197
    :cond_4
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    invoke-virtual {v5, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 198
    :goto_4
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    iget-object v6, p0, LBanks/MediaSound;->completionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 199
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    iget-object v6, p0, LBanks/MediaSound;->errorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 200
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Landroid/media/MediaPlayer;->prepare()V

    .line 201
    iget-object v5, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v5, v4

    iget-object v6, p0, LBanks/MediaSound;->volumes:[F

    aget v7, v6, v3

    aget v6, v6, v2

    invoke-virtual {v5, v7, v6}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :catch_0
    nop

    goto :goto_5

    :cond_6
    if-eq v1, v2, :cond_7

    .line 205
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, p1, v3

    aget-object p1, p1, v2

    invoke-virtual {v4, p1}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V

    .line 207
    :cond_7
    iput v2, p0, LBanks/MediaSound;->state:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 209
    :goto_5
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, p1, v3

    if-eqz v4, :cond_8

    .line 210
    aget-object p1, p1, v3

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    :cond_8
    const/4 p1, 0x2

    if-ne v1, p1, :cond_9

    .line 212
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v4, v2

    if-eqz v5, :cond_9

    .line 213
    aget-object v2, v4, v2

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->release()V

    :cond_9
    if-ne v1, v0, :cond_a

    .line 216
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v0, p1

    if-eqz v1, :cond_a

    .line 217
    aget-object p1, v0, p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 220
    :cond_a
    :goto_6
    iput v3, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    return-void
.end method

.method public Create(Landroid/net/Uri;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uri"
        }
    .end annotation

    .line 76
    iput-object p1, p0, LBanks/MediaSound;->uri:Landroid/net/Uri;

    .line 77
    iget v0, p0, LBanks/MediaSound;->nLoops:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7fffffff

    :goto_0
    iput v0, p0, LBanks/MediaSound;->nLoops:I

    const/4 v0, 0x1

    .line 78
    iput v0, p0, LBanks/MediaSound;->filePlaying:I

    .line 79
    invoke-virtual {p0}, LBanks/MediaSound;->stop()V

    .line 81
    iget v1, p0, LBanks/MediaSound;->nLoops:I

    if-ne v1, v0, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v1, v1

    sub-int/2addr v1, v0

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v1, :cond_5

    .line 84
    :try_start_0
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v4, v3

    if-nez v5, :cond_2

    .line 85
    new-instance v5, Landroid/media/MediaPlayer;

    invoke-direct {v5}, Landroid/media/MediaPlayer;-><init>()V

    aput-object v5, v4, v3

    .line 86
    :cond_2
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v5, v4, v3

    if-eqz v5, :cond_4

    .line 87
    aget-object v4, v4, v3

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->reset()V

    .line 88
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_3

    .line 89
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    iget-object v5, p0, LBanks/MediaSound;->audioAttributes:Landroid/media/AudioAttributes;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    goto :goto_3

    .line 91
    :cond_3
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 92
    :goto_3
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    iget-object v5, p0, LBanks/MediaSound;->context:Landroid/content/Context;

    invoke-virtual {v4, v5, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 93
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    iget-object v5, p0, LBanks/MediaSound;->completionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 94
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    iget-object v5, p0, LBanks/MediaSound;->errorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 95
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->prepare()V

    .line 96
    iget-object v4, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v4, v4, v3

    iget-object v5, p0, LBanks/MediaSound;->volumes:[F

    aget v6, v5, v2

    aget v5, v5, v0

    invoke-virtual {v4, v6, v5}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    goto :goto_4

    :catch_2
    move-exception p1

    goto :goto_4

    :cond_5
    if-eq v1, v0, :cond_6

    .line 101
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v3, p1, v2

    aget-object p1, p1, v0

    invoke-virtual {v3, p1}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V

    .line 103
    :cond_6
    iput v0, p0, LBanks/MediaSound;->state:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    .line 105
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "URI problem: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "MediaSound"

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v3, p1, v2

    if-eqz v3, :cond_7

    .line 107
    aget-object p1, p1, v2

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    :cond_7
    if-eq v1, v0, :cond_8

    .line 109
    iget-object p1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, p1, v0

    if-eqz v1, :cond_8

    .line 110
    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 113
    :cond_8
    :goto_5
    iput v2, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    return-void
.end method

.method public getCurrentPosition()I
    .locals 4

    const/4 v0, 0x0

    .line 396
    :try_start_0
    iget v1, p0, LBanks/MediaSound;->state:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 397
    :cond_0
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v2, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v3, v1, v2

    if-eqz v3, :cond_1

    .line 398
    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "MediaSound"

    const-string v2, "illegal state when reading duration"

    .line 403
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return v0
.end method

.method public getDuration()I
    .locals 3

    .line 388
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v1, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v2, v0, v1

    if-eqz v2, :cond_0

    .line 389
    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getState()I
    .locals 1

    .line 308
    iget v0, p0, LBanks/MediaSound;->state:I

    return v0
.end method

.method public isPlaying()Z
    .locals 2

    .line 225
    iget v0, p0, LBanks/MediaSound;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public pause()V
    .locals 4

    const-string v0, "MediaSound"

    .line 266
    :try_start_0
    iget v1, p0, LBanks/MediaSound;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v2, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v3, v1, v2

    if-eqz v3, :cond_1

    .line 267
    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 268
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v2, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    :cond_0
    const-string v1, "pausing"

    .line 269
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    .line 270
    iput v1, p0, LBanks/MediaSound;->state:I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "illegal state when pausing"

    .line 273
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public play()V
    .locals 2

    .line 232
    new-instance v0, LBanks/MediaSound$1;

    invoke-direct {v0, p0}, LBanks/MediaSound$1;-><init>(LBanks/MediaSound;)V

    .line 258
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->run()V

    return-void
.end method

.method public release()V
    .locals 4

    const/4 v0, 0x0

    .line 278
    :goto_0
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v2, v1

    const-string v3, "MediaSound"

    if-ge v0, v2, :cond_2

    .line 280
    :try_start_0
    aget-object v2, v1, v0

    if-eqz v2, :cond_1

    .line 281
    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 282
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V

    .line 283
    :cond_0
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->reset()V

    .line 284
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 285
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    aput-object v2, v1, v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v1, "illegal state when releasing"

    .line 288
    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 291
    iput v0, p0, LBanks/MediaSound;->state:I

    .line 292
    iget-object v0, p0, LBanks/MediaSound;->fd:Landroid/content/res/AssetFileDescriptor;

    if-eqz v0, :cond_3

    .line 294
    :try_start_1
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 296
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_2
    return-void
.end method

.method public reset()V
    .locals 3

    .line 341
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 343
    :goto_0
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 344
    aget-object v2, v1, v0

    if-eqz v2, :cond_1

    .line 346
    :try_start_0
    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->reset()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v1, "MediaSound"

    const-string v2, "illegal state when stopping"

    .line 348
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 352
    iput v0, p0, LBanks/MediaSound;->state:I

    return-void
.end method

.method public seekTo(I)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 411
    :try_start_0
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v1, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v2, v0, v1

    if-nez v2, :cond_0

    return-void

    .line 413
    :cond_0
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "seekTo"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Long;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/Integer;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    .line 414
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v6

    const/4 v2, 0x0

    .line 415
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 419
    :catch_0
    :try_start_1
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v1, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const-string p1, "MediaSound"

    const-string v0, "illegal state when seeking"

    .line 422
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setLoops(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "loop"
        }
    .end annotation

    .line 429
    iput p1, p0, LBanks/MediaSound;->nLoops:I

    return-void
.end method

.method public setOnMediaSoundCompletionListener(LBanks/MediaSound$MediaSoundListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msl"
        }
    .end annotation

    .line 443
    iput-object p1, p0, LBanks/MediaSound;->mediaSoundListener:LBanks/MediaSound$MediaSoundListener;

    return-void
.end method

.method public setVolume([F)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "volumes"
        }
    .end annotation

    const-string v0, "MediaSound"

    const/4 v1, 0x0

    .line 361
    aget v2, p1, v1

    iget-object v3, p0, LBanks/MediaSound;->volumes:[F

    aget v4, v3, v1

    const/4 v5, 0x1

    cmpl-float v2, v2, v4

    if-nez v2, :cond_0

    aget v2, p1, v5

    aget v3, v3, v5

    cmpl-float v2, v2, v3

    if-nez v2, :cond_0

    return-void

    .line 365
    :cond_0
    iput-object p1, p0, LBanks/MediaSound;->volumes:[F

    .line 367
    :try_start_0
    iget-object v2, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    iget v3, p0, LBanks/MediaSound;->mediaPlayerIndex:I

    aget-object v4, v2, v3

    if-eqz v4, :cond_1

    .line 368
    aget-object v2, v2, v3

    aget v3, p1, v1

    aget v4, p1, v5

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_1
    const/4 v2, 0x0

    .line 369
    :goto_0
    iget-object v3, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v4, v3
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    if-ge v2, v4, :cond_3

    .line 371
    :try_start_1
    aget-object v4, v3, v2

    if-eqz v4, :cond_2

    .line 372
    aget-object v3, v3, v2

    aget v4, p1, v1

    aget v6, p1, v5

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 373
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Set volume - handle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, LBanks/MediaSound;->handle:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " to volume "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, p1, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_1
    const-string p1, "illegal state when stopping"

    .line 383
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public stop()V
    .locals 3

    .line 315
    iget-object v0, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 317
    :goto_0
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 318
    aget-object v2, v1, v0

    if-eqz v2, :cond_1

    .line 320
    :try_start_0
    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 321
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 322
    iget-object v1, p0, LBanks/MediaSound;->mp:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    .line 334
    iput v0, p0, LBanks/MediaSound;->state:I

    return-void
.end method
