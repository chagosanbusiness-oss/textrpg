.class LBanks/SoundPoolSound$1;
.super Ljava/lang/Object;
.source "SoundPoolSound.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LBanks/SoundPoolSound;-><init>(Landroid/media/AudioAttributes;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LBanks/SoundPoolSound;


# direct methods
.method constructor <init>(LBanks/SoundPoolSound;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 52
    iput-object p1, p0, LBanks/SoundPoolSound$1;->this$0:LBanks/SoundPoolSound;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "soundPool",
            "soundId",
            "status"
        }
    .end annotation

    .line 55
    iget-object p1, p0, LBanks/SoundPoolSound$1;->this$0:LBanks/SoundPoolSound;

    invoke-static {p1, p2}, LBanks/SoundPoolSound;->access$000(LBanks/SoundPoolSound;I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    if-nez p3, :cond_1

    .line 59
    iget-object p2, p0, LBanks/SoundPoolSound$1;->this$0:LBanks/SoundPoolSound;

    invoke-static {p2}, LBanks/SoundPoolSound;->access$100(LBanks/SoundPoolSound;)Ljava/util/List;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    :cond_1
    invoke-static {}, LBanks/SoundPoolSound;->access$200()Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LBanks/SoundPoolSound$OnLoadCompleteCallback;

    if-eqz p2, :cond_3

    if-nez p3, :cond_2

    const/4 p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    .line 62
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, LBanks/SoundPoolSound$1;->this$0:LBanks/SoundPoolSound;

    invoke-static {v2}, LBanks/SoundPoolSound;->access$300(LBanks/SoundPoolSound;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-interface {p2, p3, v0, v1}, LBanks/SoundPoolSound$OnLoadCompleteCallback;->onLoadComplete(ZJ)V

    .line 63
    invoke-static {}, LBanks/SoundPoolSound;->access$200()Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method
