.class public LBanks/SoundPoolSound;
.super Ljava/lang/Object;
.source "SoundPoolSound.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LBanks/SoundPoolSound$OnLoadCompleteCallback;
    }
.end annotation


# static fields
.field private static mHandleToCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "LBanks/SoundPoolSound$OnLoadCompleteCallback;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mHandleToSoundIdMap:Landroid/util/SparseIntArray;

.field private mHandleToTime:Landroid/util/SparseArray;

.field private mLoadedHandles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mSoundPool:Landroid/media/SoundPool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/media/AudioAttributes;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attributes"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    .line 28
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, LBanks/SoundPoolSound;->mHandleToTime:Landroid/util/SparseArray;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    .line 44
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 45
    invoke-virtual {p0, p1}, LBanks/SoundPoolSound;->createSoundPoolWithBuilder(Landroid/media/AudioAttributes;)V

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {p0}, LBanks/SoundPoolSound;->createSoundPoolWithConstructor()V

    .line 49
    :goto_0
    iget-object p1, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    if-eqz p1, :cond_1

    .line 52
    new-instance v0, LBanks/SoundPoolSound$1;

    invoke-direct {v0, p0}, LBanks/SoundPoolSound$1;-><init>(LBanks/SoundPoolSound;)V

    invoke-virtual {p1, v0}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    return-void

    .line 50
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Audio: failed to create SoundPool"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(LBanks/SoundPoolSound;I)I
    .locals 0

    .line 20
    invoke-direct {p0, p1}, LBanks/SoundPoolSound;->toHandle(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(LBanks/SoundPoolSound;)Ljava/util/List;
    .locals 0

    .line 20
    iget-object p0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .locals 1

    .line 20
    sget-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(LBanks/SoundPoolSound;)Landroid/util/SparseArray;
    .locals 0

    .line 20
    iget-object p0, p0, LBanks/SoundPoolSound;->mHandleToTime:Landroid/util/SparseArray;

    return-object p0
.end method

.method private toHandle(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "soundId"
        }
    .end annotation

    .line 184
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result p1

    .line 186
    :try_start_0
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public autoPause()V
    .locals 1

    .line 72
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {v0}, Landroid/media/SoundPool;->autoPause()V

    :cond_0
    return-void
.end method

.method public autoResume()V
    .locals 1

    .line 77
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Landroid/media/SoundPool;->autoResume()V

    :cond_0
    return-void
.end method

.method protected createSoundPoolWithBuilder(Landroid/media/AudioAttributes;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attributes"
        }
    .end annotation

    .line 35
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    invoke-virtual {v0, p1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object p1

    const/16 v0, 0x1e

    invoke-virtual {p1, v0}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object p1

    iput-object p1, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    return-void
.end method

.method protected createSoundPoolWithConstructor()V
    .locals 4

    .line 40
    new-instance v0, Landroid/media/SoundPool;

    const/16 v1, 0x10

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/media/SoundPool;-><init>(III)V

    iput-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    return-void
.end method

.method public isLoaded(I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 180
    iget-object v0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public load(Landroid/content/Context;III)I
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "resourceId",
            "handle",
            "priority"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 82
    invoke-virtual/range {v0 .. v5}, LBanks/SoundPoolSound;->load(Landroid/content/Context;IIILBanks/SoundPoolSound$OnLoadCompleteCallback;)I

    move-result p1

    return p1
.end method

.method public load(Landroid/content/Context;IIILBanks/SoundPoolSound$OnLoadCompleteCallback;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "resourceId",
            "handle",
            "priority",
            "callback"
        }
    .end annotation

    .line 90
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToTime:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 91
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p2, p4}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p1

    .line 92
    iget-object p4, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p4, p3, p1}, Landroid/util/SparseIntArray;->put(II)V

    if-eqz p5, :cond_0

    .line 94
    sget-object p3, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return p1
.end method

.method public load(Landroid/content/res/AssetFileDescriptor;II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "fd",
            "handle",
            "priority"
        }
    .end annotation

    const/4 v0, 0x0

    .line 86
    invoke-virtual {p0, p1, p2, p3, v0}, LBanks/SoundPoolSound;->load(Landroid/content/res/AssetFileDescriptor;IILBanks/SoundPoolSound$OnLoadCompleteCallback;)I

    move-result p1

    return p1
.end method

.method public load(Landroid/content/res/AssetFileDescriptor;IILBanks/SoundPoolSound$OnLoadCompleteCallback;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fd",
            "handle",
            "priority",
            "callback"
        }
    .end annotation

    .line 100
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToTime:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 101
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p3}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I

    move-result p1

    .line 102
    iget-object p3, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p3, p2, p1}, Landroid/util/SparseIntArray;->put(II)V

    if-eqz p4, :cond_0

    .line 104
    sget-object p3, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return p1
.end method

.method public pause(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamId"
        }
    .end annotation

    .line 118
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1}, Landroid/media/SoundPool;->pause(I)V

    return-void
.end method

.method public play(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 122
    invoke-virtual {p0, p1, v0, v1}, LBanks/SoundPoolSound;->play(IFI)I

    move-result p1

    return p1
.end method

.method public play(IFFIIF)I
    .locals 8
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
            "handle",
            "leftVolume",
            "rightVolume",
            "priority",
            "loop",
            "rate"
        }
    .end annotation

    .line 130
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    .line 131
    iget-object v0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 132
    iget-object v1, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public play(IFI)I
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "handle",
            "volume",
            "loop"
        }
    .end annotation

    const/4 v4, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p2

    move v5, p3

    .line 126
    invoke-virtual/range {v0 .. v6}, LBanks/SoundPoolSound;->play(IFFIIF)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 1

    .line 139
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    .line 143
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 144
    sget-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 145
    iget-object v0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public resume(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamId"
        }
    .end annotation

    .line 149
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1}, Landroid/media/SoundPool;->resume(I)V

    return-void
.end method

.method public setCompleteCallback(ILBanks/SoundPoolSound$OnLoadCompleteCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "callback"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 111
    sget-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 112
    sget-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    :cond_0
    sget-object v0, LBanks/SoundPoolSound;->mHandleToCallbackMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public setLoop(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "streamId",
            "loop"
        }
    .end annotation

    .line 153
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p2}, Landroid/media/SoundPool;->setLoop(II)V

    return-void
.end method

.method public setPriority(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "streamId",
            "priority"
        }
    .end annotation

    .line 161
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p2}, Landroid/media/SoundPool;->setPriority(II)V

    return-void
.end method

.method public setRate(IF)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "streamId",
            "rate"
        }
    .end annotation

    .line 157
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p2}, Landroid/media/SoundPool;->setRate(IF)V

    return-void
.end method

.method public setVolume(IFF)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "streamId",
            "leftVolume",
            "rightVolume"
        }
    .end annotation

    .line 165
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/SoundPool;->setVolume(IFF)V

    return-void
.end method

.method public stop(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamId"
        }
    .end annotation

    .line 169
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0, p1}, Landroid/media/SoundPool;->stop(I)V

    return-void
.end method

.method public unload(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 173
    iget-object v0, p0, LBanks/SoundPoolSound;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 174
    iget-object v1, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->unload(I)Z

    .line 175
    :cond_0
    iget-object v0, p0, LBanks/SoundPoolSound;->mHandleToSoundIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 176
    iget-object v0, p0, LBanks/SoundPoolSound;->mLoadedHandles:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
