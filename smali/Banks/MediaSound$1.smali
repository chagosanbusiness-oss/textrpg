.class LBanks/MediaSound$1;
.super Ljava/lang/Object;
.source "MediaSound.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LBanks/MediaSound;->play()V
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

    .line 232
    iput-object p1, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "MediaSound"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    .line 239
    :try_start_0
    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3}, LBanks/MediaSound;->access$000(LBanks/MediaSound;)I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v3, v4, :cond_0

    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3}, LBanks/MediaSound;->access$000(LBanks/MediaSound;)I

    move-result v3

    if-ne v3, v5, :cond_1

    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    .line 240
    invoke-static {v3}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v3

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$200(LBanks/MediaSound;)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 241
    :cond_0
    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3}, LBanks/MediaSound;->access$300(LBanks/MediaSound;)LApplication/AudioFocusFusion;

    move-result-object v3

    invoke-virtual {v3}, LApplication/AudioFocusFusion;->requestAudioFocus()Z

    .line 242
    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v3

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$200(LBanks/MediaSound;)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->start()V

    .line 243
    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3}, LBanks/MediaSound;->access$100(LBanks/MediaSound;)[Landroid/media/MediaPlayer;

    move-result-object v3

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$200(LBanks/MediaSound;)I

    move-result v4

    aget-object v3, v3, v4

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v4

    aget v4, v4, v1

    iget-object v6, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v6}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v6

    aget v6, v6, v5

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 244
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Playing - handle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$500(LBanks/MediaSound;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " with volume "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v4

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v4}, LBanks/MediaSound;->access$400(LBanks/MediaSound;)[F

    move-result-object v4

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    iget-object v3, p0, LBanks/MediaSound$1;->this$0:LBanks/MediaSound;

    invoke-static {v3, v5}, LBanks/MediaSound;->access$002(LBanks/MediaSound;I)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :catch_0
    const-string v3, "illegal state when about to play"

    .line 249
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v2, v2, 0x1

    const-wide/16 v3, 0x9

    .line 251
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_0

    :catch_1
    :cond_1
    :goto_1
    return-void
.end method
