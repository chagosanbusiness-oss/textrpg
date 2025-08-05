.class LExtensions/CRunAndroidPlus$26;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunAndroidPlus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 2434
    iput-object p1, p0, LExtensions/CRunAndroidPlus$26;->this$0:LExtensions/CRunAndroidPlus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2437
    iget-object v0, p0, LExtensions/CRunAndroidPlus$26;->this$0:LExtensions/CRunAndroidPlus;

    invoke-virtual {v0}, LExtensions/CRunAndroidPlus;->getUsedMemorySize()J

    .line 2438
    iget-object v0, p0, LExtensions/CRunAndroidPlus$26;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v0}, LExtensions/CRunAndroidPlus;->access$500(LExtensions/CRunAndroidPlus;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunAndroidPlus$26;->this$0:LExtensions/CRunAndroidPlus;

    invoke-static {v1}, LExtensions/CRunAndroidPlus;->access$400(LExtensions/CRunAndroidPlus;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
