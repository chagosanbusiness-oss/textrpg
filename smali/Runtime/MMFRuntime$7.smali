.class LRuntime/MMFRuntime$7;
.super Ljava/lang/Object;
.source "MMFRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/MMFRuntime;

.field final synthetic val$keyCode:I


# direct methods
.method constructor <init>(LRuntime/MMFRuntime;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$keyCode"
        }
    .end annotation

    .line 1619
    iput-object p1, p0, LRuntime/MMFRuntime$7;->this$0:LRuntime/MMFRuntime;

    iput p2, p0, LRuntime/MMFRuntime$7;->val$keyCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1623
    iget-object v0, p0, LRuntime/MMFRuntime$7;->this$0:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, p0, LRuntime/MMFRuntime$7;->val$keyCode:I

    invoke-virtual {v0, v1}, LApplication/CRunApp;->keyDown(I)V

    return-void
.end method
