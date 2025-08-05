.class public LExtensions/ScreenListener;
.super Landroid/content/BroadcastReceiver;
.source "ScreenListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/ScreenListener$OnScreenResultListener;
    }
.end annotation


# instance fields
.field private mListener:LExtensions/ScreenListener$OnScreenResultListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public constructor <init>(LExtensions/ScreenListener$OnScreenResultListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 15
    iput-object p1, p0, LExtensions/ScreenListener;->mListener:LExtensions/ScreenListener$OnScreenResultListener;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "arg0",
            "intent"
        }
    .end annotation

    .line 34
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 35
    iget-object p1, p0, LExtensions/ScreenListener;->mListener:LExtensions/ScreenListener$OnScreenResultListener;

    invoke-interface {p1}, LExtensions/ScreenListener$OnScreenResultListener;->onScreenOFF()V

    :cond_0
    return-void
.end method

.method public setOnScreenResultListener(LExtensions/ScreenListener$OnScreenResultListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 30
    iput-object p1, p0, LExtensions/ScreenListener;->mListener:LExtensions/ScreenListener$OnScreenResultListener;

    return-void
.end method
