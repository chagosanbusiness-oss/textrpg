.class LRuntime/SurfaceView$1;
.super Ljava/lang/Object;
.source "SurfaceView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/SurfaceView;->onWindowFocusChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/SurfaceView;


# direct methods
.method constructor <init>(LRuntime/SurfaceView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 834
    iput-object p1, p0, LRuntime/SurfaceView$1;->this$0:LRuntime/SurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 838
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/16 v1, 0x5dc

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->VisibilityUiChange(I)V

    return-void
.end method
