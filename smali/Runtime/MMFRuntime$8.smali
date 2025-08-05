.class LRuntime/MMFRuntime$8;
.super Ljava/lang/Object;
.source "MMFRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LRuntime/MMFRuntime;->showSplashScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/MMFRuntime;


# direct methods
.method constructor <init>(LRuntime/MMFRuntime;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1985
    iput-object p1, p0, LRuntime/MMFRuntime$8;->this$0:LRuntime/MMFRuntime;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1988
    iget-object v0, p0, LRuntime/MMFRuntime$8;->this$0:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->removeSplashScreen()V

    return-void
.end method
