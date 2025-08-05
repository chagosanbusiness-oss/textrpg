.class LApplication/AudioFocusFusion$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "AudioFocusFusion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LApplication/AudioFocusFusion;->animateAudio(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LApplication/AudioFocusFusion;

.field final synthetic val$from:I

.field final synthetic val$to:I


# direct methods
.method constructor <init>(LApplication/AudioFocusFusion;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$from",
            "val$to"
        }
    .end annotation

    .line 205
    iput-object p1, p0, LApplication/AudioFocusFusion$2;->this$0:LApplication/AudioFocusFusion;

    iput p2, p0, LApplication/AudioFocusFusion$2;->val$from:I

    iput p3, p0, LApplication/AudioFocusFusion$2;->val$to:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 213
    iget-object p1, p0, LApplication/AudioFocusFusion$2;->this$0:LApplication/AudioFocusFusion;

    iget v0, p0, LApplication/AudioFocusFusion$2;->val$to:I

    invoke-virtual {p1, v0}, LApplication/AudioFocusFusion;->setVolume(I)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 218
    iget-object p1, p0, LApplication/AudioFocusFusion$2;->this$0:LApplication/AudioFocusFusion;

    iget v0, p0, LApplication/AudioFocusFusion$2;->val$to:I

    invoke-virtual {p1, v0}, LApplication/AudioFocusFusion;->setVolume(I)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 208
    iget-object p1, p0, LApplication/AudioFocusFusion$2;->this$0:LApplication/AudioFocusFusion;

    iget v0, p0, LApplication/AudioFocusFusion$2;->val$from:I

    invoke-virtual {p1, v0}, LApplication/AudioFocusFusion;->setVolume(I)V

    return-void
.end method
