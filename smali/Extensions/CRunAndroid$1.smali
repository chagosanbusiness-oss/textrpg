.class LExtensions/CRunAndroid$1;
.super Ljava/lang/Object;
.source "CRunAndroid.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunAndroid;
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

    .line 109
    iput-object p1, p0, LExtensions/CRunAndroid$1;->this$0:LExtensions/CRunAndroid;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInputDeviceAdded(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 112
    iget-object v0, p0, LExtensions/CRunAndroid$1;->this$0:LExtensions/CRunAndroid;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, LExtensions/CRunAndroid;->access$000(LExtensions/CRunAndroid;II)V

    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 122
    iget-object v0, p0, LExtensions/CRunAndroid$1;->this$0:LExtensions/CRunAndroid;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, LExtensions/CRunAndroid;->access$000(LExtensions/CRunAndroid;II)V

    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    .line 117
    iget-object v0, p0, LExtensions/CRunAndroid$1;->this$0:LExtensions/CRunAndroid;

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, LExtensions/CRunAndroid;->access$000(LExtensions/CRunAndroid;II)V

    return-void
.end method
