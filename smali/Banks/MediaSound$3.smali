.class LBanks/MediaSound$3;
.super Ljava/lang/Object;
.source "MediaSound.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 537
    iput-object p1, p0, LBanks/MediaSound$3;->this$0:LBanks/MediaSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 1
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

    .line 541
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    const/4 p1, 0x1

    const-string v0, "NOT DEFINED"

    if-eq p2, p1, :cond_1

    const/16 p1, 0x64

    if-eq p2, p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    const-string p1, "MEDIA_ERROR_SERVER_DIED"

    goto :goto_0

    :cond_1
    const-string p1, "MEDIA_ERROR_UNKNOWN"

    :goto_0
    const/16 p2, -0x3f2

    if-eq p3, p2, :cond_5

    const/16 p2, -0x3ef

    if-eq p3, p2, :cond_4

    const/16 p2, -0x3ec

    if-eq p3, p2, :cond_3

    const/16 p2, -0x6e

    if-eq p3, p2, :cond_2

    goto :goto_1

    :cond_2
    const-string v0, "MEDIA_ERROR_TIMED_OUT"

    goto :goto_1

    :cond_3
    const-string v0, "MEDIA_ERROR_IO"

    goto :goto_1

    :cond_4
    const-string v0, "MEDIA_ERROR_MALFORMED"

    goto :goto_1

    :cond_5
    const-string v0, "MEDIA_ERROR_UNSUPPORTED"

    .line 573
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Error: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and handle "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, LBanks/MediaSound$3;->this$0:LBanks/MediaSound;

    invoke-static {p1}, LBanks/MediaSound;->access$500(LBanks/MediaSound;)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ..."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MediaSound"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method
