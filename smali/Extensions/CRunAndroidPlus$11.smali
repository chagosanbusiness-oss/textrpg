.class LExtensions/CRunAndroidPlus$11;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->actBarColor(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;

.field final synthetic val$color:I


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$color"
        }
    .end annotation

    .line 1575
    iput-object p1, p0, LExtensions/CRunAndroidPlus$11;->this$0:LExtensions/CRunAndroidPlus;

    iput p2, p0, LExtensions/CRunAndroidPlus$11;->val$color:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1579
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    monitor-enter v0

    .line 1580
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, p0, LExtensions/CRunAndroidPlus$11;->val$color:I

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->setActionBarColor(I)V

    .line 1581
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
