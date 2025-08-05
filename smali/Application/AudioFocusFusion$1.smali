.class LApplication/AudioFocusFusion$1;
.super Ljava/lang/Object;
.source "AudioFocusFusion.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LApplication/AudioFocusFusion;->onAudioFocusChange(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LApplication/AudioFocusFusion;


# direct methods
.method constructor <init>(LApplication/AudioFocusFusion;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 165
    iput-object p1, p0, LApplication/AudioFocusFusion$1;->this$0:LApplication/AudioFocusFusion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 168
    iget-object v0, p0, LApplication/AudioFocusFusion$1;->this$0:LApplication/AudioFocusFusion;

    invoke-static {v0}, LApplication/AudioFocusFusion;->access$000(LApplication/AudioFocusFusion;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->stop()V

    return-void
.end method
