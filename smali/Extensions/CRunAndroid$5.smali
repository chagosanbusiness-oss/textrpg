.class LExtensions/CRunAndroid$5;
.super Landroid/content/BroadcastReceiver;
.source "CRunAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroid;->action(ILActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroid;


# direct methods
.method constructor <init>(LExtensions/CRunAndroid;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 685
    iput-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "intent"
        }
    .end annotation

    .line 689
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    iput-object p2, p1, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    .line 691
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    iget-object p2, p1, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p2}, LObjects/CExtension;->getEventCount()I

    move-result p2

    iput p2, p1, LExtensions/CRunAndroid;->intentEvent:I

    .line 692
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    iget-object p1, p1, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0x12

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->generateEvent(II)V

    .line 694
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    iget-object p2, p1, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p2}, LObjects/CExtension;->getEventCount()I

    move-result p2

    iput p2, p1, LExtensions/CRunAndroid;->anyIntentEvent:I

    .line 695
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    iget-object p1, p1, LExtensions/CRunAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0x13

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->generateEvent(II)V

    .line 697
    iget-object p1, p0, LExtensions/CRunAndroid$5;->this$0:LExtensions/CRunAndroid;

    const/4 p2, 0x0

    iput-object p2, p1, LExtensions/CRunAndroid;->intentIn:Landroid/content/Intent;

    return-void
.end method
