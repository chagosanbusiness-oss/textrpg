.class LApplication/CSoundPlayer$1;
.super Ljava/lang/Object;
.source "CSoundPlayer.java"

# interfaces
.implements LApplication/AudioFocusFusion$AudioFocusListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CSoundPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LApplication/CSoundPlayer;


# direct methods
.method constructor <init>(LApplication/CSoundPlayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 111
    iput-object p1, p0, LApplication/CSoundPlayer$1;->this$0:LApplication/CSoundPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public callback(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 114
    iget-object v0, p0, LApplication/CSoundPlayer$1;->this$0:LApplication/CSoundPlayer;

    invoke-static {v0, p1}, LApplication/CSoundPlayer;->access$002(LApplication/CSoundPlayer;Z)Z

    return-void
.end method
