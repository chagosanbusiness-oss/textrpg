.class LOpenGL/ES2Renderer$2;
.super Ljava/lang/Object;
.source "ES2Renderer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOpenGL/ES2Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LOpenGL/ES2Renderer;


# direct methods
.method constructor <init>(LOpenGL/ES2Renderer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 199
    iput-object p1, p0, LOpenGL/ES2Renderer$2;->this$0:LOpenGL/ES2Renderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    const/4 p1, 0x0

    .line 201
    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method
