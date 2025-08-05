.class LExtensions/CRunAndroidPlus$25;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements LExtensions/ScreenListener$OnScreenResultListener;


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

    .line 2226
    iput-object p1, p0, LExtensions/CRunAndroidPlus$25;->this$0:LExtensions/CRunAndroidPlus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenOFF()V
    .locals 1

    .line 2230
    iget-object v0, p0, LExtensions/CRunAndroidPlus$25;->this$0:LExtensions/CRunAndroidPlus;

    iget-object v0, v0, LExtensions/CRunAndroidPlus;->screenSync:LExtensions/CRunAndroidPlus$ScreenSynchronize;

    invoke-virtual {v0}, LExtensions/CRunAndroidPlus$ScreenSynchronize;->doNotify()V

    return-void
.end method
