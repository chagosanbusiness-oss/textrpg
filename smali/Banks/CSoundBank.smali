.class public LBanks/CSoundBank;
.super Ljava/lang/Object;
.source "CSoundBank.java"

# interfaces
.implements LBanks/IEnum;


# static fields
.field public static sPlayer:LApplication/CSoundPlayer;


# instance fields
.field public handleIsReady:[Z

.field public handleTime:[J

.field public handleToFlags:[S

.field public handleToFrequency:[I

.field public handleToLength:[I

.field public handleToSoundID:[I

.field public handleToSoundName:[Ljava/lang/String;

.field public nHandlesReel:I

.field public nHandlesTotal:I

.field public nSounds:I

.field public sounds:[LBanks/CSound;

.field useCount:[S


# direct methods
.method public constructor <init>(LApplication/CSoundPlayer;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    .line 54
    sput-object p1, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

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

    .line 152
    invoke-virtual {p0, p1}, LBanks/CSoundBank;->setToLoad(S)V

    const/4 p1, -0x1

    return p1
.end method

.method public getSoundHandleFromName(Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "soundName"
        }
    .end annotation

    .line 119
    iget-object v0, p0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 122
    :goto_0
    iget v1, p0, LBanks/CSoundBank;->nHandlesReel:I

    if-ge v0, v1, :cond_1

    .line 124
    iget-object v1, p0, LBanks/CSoundBank;->handleToSoundName:[Ljava/lang/String;

    aget-object v2, v1, v0

    if-eqz v2, :cond_0

    .line 126
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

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

.method public load(LApplication/CRunApp;)V
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "app"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 160
    iput v1, v0, LBanks/CSoundBank;->nSounds:I

    const/4 v2, 0x0

    .line 161
    :goto_0
    iget v3, v0, LBanks/CSoundBank;->nHandlesReel:I

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ge v2, v3, :cond_3

    .line 162
    iget-object v3, v0, LBanks/CSoundBank;->useCount:[S

    aget-short v3, v3, v2

    if-eqz v3, :cond_0

    .line 163
    iget v3, v0, LBanks/CSoundBank;->nSounds:I

    add-int/2addr v3, v5

    iput v3, v0, LBanks/CSoundBank;->nSounds:I

    goto :goto_1

    .line 165
    :cond_0
    iget-object v3, v0, LBanks/CSoundBank;->handleToSoundID:[I

    aget v3, v3, v2

    if-eq v3, v4, :cond_1

    .line 166
    sget-object v3, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iget-object v3, v3, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    invoke-virtual {v3, v2}, LBanks/SoundPoolSound;->unload(I)V

    .line 167
    iget-object v3, v0, LBanks/CSoundBank;->handleToSoundID:[I

    aput v4, v3, v2

    .line 170
    :cond_1
    iget-object v3, v0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    if-eqz v3, :cond_2

    aget-object v4, v3, v2

    if-eqz v4, :cond_2

    .line 171
    aget-object v3, v3, v2

    invoke-virtual {v3}, LBanks/CSound;->release()V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 175
    :cond_3
    sget-object v2, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iput v1, v2, LApplication/CSoundPlayer;->maxMediaSound:I

    .line 176
    sget-object v2, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iput v1, v2, LApplication/CSoundPlayer;->maxSoundPool:I

    .line 178
    sget-object v2, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iput v1, v2, LApplication/CSoundPlayer;->actMediaSound:I

    .line 179
    sget-object v2, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iput v1, v2, LApplication/CSoundPlayer;->actSoundPool:I

    .line 182
    iget v2, v0, LBanks/CSoundBank;->nHandlesReel:I

    new-array v2, v2, [LBanks/CSound;

    const/4 v3, 0x0

    .line 184
    :goto_2
    iget v6, v0, LBanks/CSoundBank;->nHandlesReel:I

    if-ge v3, v6, :cond_c

    .line 185
    iget-object v6, v0, LBanks/CSoundBank;->useCount:[S

    aget-short v6, v6, v3

    if-eqz v6, :cond_b

    .line 186
    iget-object v6, v0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    if-eqz v6, :cond_4

    aget-object v7, v6, v3

    if-eqz v7, :cond_4

    .line 187
    aget-object v6, v6, v3

    aput-object v6, v2, v3

    goto/16 :goto_5

    .line 190
    :cond_4
    iget-object v6, v0, LBanks/CSoundBank;->handleToSoundID:[I

    aget v6, v6, v3

    const-string v7, "s%04d"

    if-ne v6, v4, :cond_8

    iget-object v6, v0, LBanks/CSoundBank;->handleToFlags:[S

    aget-short v6, v6, v3

    and-int/lit8 v6, v6, 0x30

    if-nez v6, :cond_8

    const/4 v6, 0x0

    .line 195
    :try_start_0
    sget-object v8, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v8, v8, LRuntime/MMFRuntime;->assetsAvailable:Z

    if-eqz v8, :cond_5

    .line 196
    sget-object v6, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v9, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v1

    invoke-static {v8, v7, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, LRuntime/MMFRuntime;->getSoundFromAssets(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    goto :goto_3

    .line 197
    :cond_5
    sget-object v8, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v8, v8, LRuntime/MMFRuntime;->obbAvailable:Z

    if-eqz v8, :cond_6

    .line 198
    sget-object v6, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "res/raw/s%04d"

    new-array v10, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v1

    invoke-static {v8, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, LRuntime/MMFRuntime;->getSoundFromOBB(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    :cond_6
    :goto_3
    if-nez v6, :cond_7

    .line 201
    sget-object v6, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v6}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget-object v8, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "raw/s%04d"

    new-array v11, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v11, v1

    invoke-static {v9, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    .line 203
    :cond_7
    iget-object v8, v0, LBanks/CSoundBank;->handleToSoundID:[I

    sget-object v9, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iget-object v9, v9, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    invoke-virtual {v9, v6, v3, v5}, LBanks/SoundPoolSound;->load(Landroid/content/res/AssetFileDescriptor;II)I

    move-result v6

    aput v6, v8, v3

    .line 206
    iget-object v6, v0, LBanks/CSoundBank;->handleIsReady:[Z

    aput-boolean v1, v6, v3

    .line 207
    iget-object v6, v0, LBanks/CSoundBank;->handleTime:[J

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v8

    aput-wide v8, v6, v3

    .line 208
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SoundPool load handle: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    const-string v6, "Error during load ..."

    .line 210
    invoke-static {v6}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 214
    :cond_8
    :goto_4
    iget-object v6, v0, LBanks/CSoundBank;->handleToSoundName:[Ljava/lang/String;

    aget-object v6, v6, v3

    if-eqz v6, :cond_9

    const-string v8, ""

    .line 215
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 216
    :cond_9
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v8, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v1

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :cond_a
    move-object v9, v6

    .line 218
    new-instance v6, LBanks/CSound;

    sget-object v8, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    int-to-short v15, v3

    iget-object v7, v0, LBanks/CSoundBank;->handleToSoundID:[I

    aget v11, v7, v3

    iget-object v7, v0, LBanks/CSoundBank;->handleToFrequency:[I

    aget v12, v7, v3

    iget-object v7, v0, LBanks/CSoundBank;->handleToLength:[I

    aget v13, v7, v3

    iget-object v7, v0, LBanks/CSoundBank;->handleToFlags:[S

    aget-short v14, v7, v3

    move-object v7, v6

    move v10, v15

    invoke-direct/range {v7 .. v14}, LBanks/CSound;-><init>(LApplication/CSoundPlayer;Ljava/lang/String;SIIII)V

    aput-object v6, v2, v3

    .line 221
    iget-object v6, v0, LBanks/CSoundBank;->handleToSoundID:[I

    aget v6, v6, v3

    if-ne v6, v4, :cond_b

    .line 222
    aget-object v6, v2, v3

    move-object/from16 v7, p1

    invoke-virtual {v6, v15, v7}, LBanks/CSound;->load(SLApplication/CRunApp;)V

    goto :goto_6

    :cond_b
    :goto_5
    move-object/from16 v7, p1

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 227
    :cond_c
    invoke-virtual {v2}, [LBanks/CSound;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [LBanks/CSound;

    iput-object v1, v0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    .line 229
    iget v1, v0, LBanks/CSoundBank;->nHandlesReel:I

    iput v1, v0, LBanks/CSoundBank;->nHandlesTotal:I

    .line 232
    invoke-virtual/range {p0 .. p0}, LBanks/CSoundBank;->resetToLoad()V

    .line 233
    sget-object v1, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iget-object v1, v1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    if-eqz v1, :cond_d

    .line 234
    sget-object v1, LBanks/CSoundBank;->sPlayer:LApplication/CSoundPlayer;

    iget-object v1, v1, LApplication/CSoundPlayer;->soundPoolSound:LBanks/SoundPoolSound;

    invoke-virtual {v1}, LBanks/SoundPoolSound;->autoResume()V

    :cond_d
    return-void
.end method

.method public newSoundFromHandle(S)LBanks/CSound;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 102
    iget-object v0, p0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 104
    iget v1, p0, LBanks/CSoundBank;->nHandlesReel:I

    if-ge p1, v1, :cond_0

    .line 106
    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 108
    aget-object p1, v0, p1

    .line 109
    new-instance v0, LBanks/CSound;

    invoke-direct {v0, p1}, LBanks/CSound;-><init>(LBanks/CSound;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public preLoad(LServices/CFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 60
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput v0, p0, LBanks/CSoundBank;->nHandlesReel:I

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nHandlesReel: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LBanks/CSoundBank;->nHandlesReel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 65
    iget v0, p0, LBanks/CSoundBank;->nHandlesReel:I

    new-array v1, v0, [I

    iput-object v1, p0, LBanks/CSoundBank;->handleToLength:[I

    .line 66
    new-array v1, v0, [I

    iput-object v1, p0, LBanks/CSoundBank;->handleToFrequency:[I

    .line 67
    new-array v1, v0, [S

    iput-object v1, p0, LBanks/CSoundBank;->handleToFlags:[S

    .line 68
    new-array v1, v0, [I

    iput-object v1, p0, LBanks/CSoundBank;->handleToSoundID:[I

    .line 69
    new-array v1, v0, [Z

    iput-object v1, p0, LBanks/CSoundBank;->handleIsReady:[Z

    .line 70
    new-array v1, v0, [J

    iput-object v1, p0, LBanks/CSoundBank;->handleTime:[J

    .line 71
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, LBanks/CSoundBank;->handleToSoundName:[Ljava/lang/String;

    .line 73
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "numberOfSounds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 79
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v3

    .line 81
    iget-object v4, p0, LBanks/CSoundBank;->handleToFlags:[S

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v5

    aput-short v5, v4, v3

    .line 82
    iget-object v4, p0, LBanks/CSoundBank;->handleToLength:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v5

    aput v5, v4, v3

    .line 83
    iget-object v4, p0, LBanks/CSoundBank;->handleToFrequency:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v5

    aput v5, v4, v3

    .line 84
    iget-object v4, p0, LBanks/CSoundBank;->handleToFlags:[S

    aget-short v4, v4, v3

    and-int/lit16 v4, v4, 0x100

    if-eqz v4, :cond_0

    .line 86
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v4

    .line 87
    iget-object v5, p0, LBanks/CSoundBank;->handleToSoundName:[Ljava/lang/String;

    invoke-virtual {p1, v4}, LServices/CFile;->readAString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v3

    .line 90
    :cond_0
    iget-object v4, p0, LBanks/CSoundBank;->handleToSoundID:[I

    const/4 v5, -0x1

    aput v5, v4, v3

    .line 91
    iget-object v4, p0, LBanks/CSoundBank;->handleIsReady:[Z

    aput-boolean v1, v4, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 94
    :cond_1
    iget p1, p0, LBanks/CSoundBank;->nHandlesReel:I

    new-array p1, p1, [S

    iput-object p1, p0, LBanks/CSoundBank;->useCount:[S

    .line 95
    invoke-virtual {p0}, LBanks/CSoundBank;->resetToLoad()V

    .line 96
    iput v1, p0, LBanks/CSoundBank;->nSounds:I

    const/4 p1, 0x0

    .line 97
    iput-object p1, p0, LBanks/CSoundBank;->sounds:[LBanks/CSound;

    return-void
.end method

.method public resetToLoad()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 137
    :goto_0
    iget v2, p0, LBanks/CSoundBank;->nHandlesReel:I

    if-ge v1, v2, :cond_0

    .line 139
    iget-object v2, p0, LBanks/CSoundBank;->useCount:[S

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

    .line 145
    iget-object v0, p0, LBanks/CSoundBank;->useCount:[S

    aget-short v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    aput-short v1, v0, p1

    return-void
.end method
