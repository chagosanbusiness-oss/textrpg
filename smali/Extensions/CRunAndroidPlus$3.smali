.class LExtensions/CRunAndroidPlus$3;
.super Ljava/lang/Object;
.source "CRunAndroidPlus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunAndroidPlus;->actSetLocalBright(LActions/CActExtension;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunAndroidPlus;

.field final synthetic val$param0:F


# direct methods
.method constructor <init>(LExtensions/CRunAndroidPlus;F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$param0"
        }
    .end annotation

    .line 1194
    iput-object p1, p0, LExtensions/CRunAndroidPlus$3;->this$0:LExtensions/CRunAndroidPlus;

    iput p2, p0, LExtensions/CRunAndroidPlus$3;->val$param0:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1197
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1198
    iget v1, p0, LExtensions/CRunAndroidPlus$3;->val$param0:F

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 1199
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1200
    iget-object v1, p0, LExtensions/CRunAndroidPlus$3;->this$0:LExtensions/CRunAndroidPlus;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {v1, v0}, LExtensions/CRunAndroidPlus;->access$002(LExtensions/CRunAndroidPlus;F)F

    return-void
.end method
