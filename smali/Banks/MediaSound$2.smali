.class LBanks/MediaSound$2;
.super Ljava/lang/Object;
.source "MediaSound.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LBanks/MediaSound;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LBanks/MediaSound;


# direct methods
.method constructor <init>(LBanks/MediaSound;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 449
    iput-object p1, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "curmp"
        }
    .end annotation

    .line 456
    iget-object v0, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v0}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    const/4 v0, 0x2

    goto :goto_1

    .line 460
    :cond_0
    iget-object v0, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v0}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v0

    aget-object v0, v0, v3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    .line 464
    :cond_1
    iget-object v0, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v0}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v0

    aget-object v0, v0, v2

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    .line 470
    :goto_1
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$600(LBanks/MediaSound;)I

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$606(LBanks/MediaSound;)I

    move-result v4

    if-nez v4, :cond_3

    .line 471
    iget-object p1, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {p1}, LBanks/MediaSound;->access$700(LBanks/MediaSound;)LBanks/MediaSound$MediaSoundListener;

    move-result-object p1

    invoke-interface {p1}, LBanks/MediaSound$MediaSoundListener;->OnMediaSoundCompletion()V

    return-void

    .line 475
    :cond_3
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4, p1}, LBanks/MediaSound;->access$202(LBanks/MediaSound;I)I

    .line 478
    :try_start_0
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    if-eqz v4, :cond_4

    .line 479
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->release()V

    .line 480
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v5, v4, v0

    .line 483
    :cond_4
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$800(LBanks/MediaSound;)I

    move-result v4

    if-eq v4, v3, :cond_c

    const-wide/16 v5, 0x0

    const/16 v7, 0x15

    const/4 v8, 0x3

    if-eq v4, v2, :cond_8

    if-eq v4, v8, :cond_5

    goto/16 :goto_6

    .line 489
    :cond_5
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    new-instance v4, Landroid/media/MediaPlayer;

    invoke-direct {v4}, Landroid/media/MediaPlayer;-><init>()V

    aput-object v4, v2, v0

    .line 490
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$1100(LBanks/MediaSound;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 491
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v7, :cond_6

    .line 492
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$1200(LBanks/MediaSound;)Landroid/media/AudioAttributes;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    goto :goto_2

    .line 494
    :cond_6
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v2, v8}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 495
    :goto_2
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-gez v2, :cond_7

    .line 496
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_3

    .line 498
    :cond_7
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v4, v2, v0

    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v6

    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$1300(LBanks/MediaSound;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v8

    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 500
    :goto_3
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepare()V

    goto/16 :goto_6

    .line 503
    :cond_8
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$900(LBanks/MediaSound;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$1400(LBanks/MediaSound;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    if-nez v2, :cond_9

    return-void

    .line 506
    :cond_9
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    new-instance v9, Landroid/media/MediaPlayer;

    invoke-direct {v9}, Landroid/media/MediaPlayer;-><init>()V

    aput-object v9, v4, v0

    .line 507
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    iget-object v9, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v9}, LBanks/MediaSound;->access$1100(LBanks/MediaSound;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 508
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v7, :cond_a

    .line 509
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    iget-object v7, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v7}, LBanks/MediaSound;->access$1200(LBanks/MediaSound;)Landroid/media/AudioAttributes;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    goto :goto_4

    .line 511
    :cond_a
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    invoke-virtual {v4, v8}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 512
    :goto_4
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-gez v4, :cond_b

    .line 513
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v4, v4, v0

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_5

    .line 515
    :cond_b
    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v5, v4, v0

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v7

    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 517
    :goto_5
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 518
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepare()V

    goto :goto_6

    .line 485
    :cond_c
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$900(LBanks/MediaSound;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v5}, LBanks/MediaSound;->access$1000(LBanks/MediaSound;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v4

    aput-object v4, v2, v0

    .line 486
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$1100(LBanks/MediaSound;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 523
    :goto_6
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 525
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, v0

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v4

    aget v4, v4, v1

    iget-object v5, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v5}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v5

    aget v5, v5, v3

    invoke-virtual {v2, v4, v5}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 527
    iget-object v2, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v2}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v2

    aget-object v2, v2, p1

    iget-object v4, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v4

    aget-object v0, v4, v0

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V

    .line 528
    iget-object v0, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v0}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v0

    aget-object p1, v0, p1

    iget-object v0, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v0}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v0

    aget v0, v0, v1

    iget-object v1, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {v1}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v1

    aget v1, v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 530
    iget-object p1, p0, LBanks/MediaSound$2;->this$0:LBanks/MediaSound;

    invoke-static {p1}, LBanks/MediaSound;->access$300(LBanks/MediaSound;)LApplication/AudioFocusFusion;

    move-result-object p1

    invoke-virtual {p1}, LApplication/AudioFocusFusion;->requestAudioFocus()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :catch_0
    move-exception p1

    .line 532
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaSound"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    return-void
.end method
