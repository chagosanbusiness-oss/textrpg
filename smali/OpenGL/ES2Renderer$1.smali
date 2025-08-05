.class LOpenGL/ES2Renderer$1;
.super Ljava/lang/Object;
.source "ES2Renderer.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 190
    iput-object p1, p0, LOpenGL/ES2Renderer$1;->this$0:LOpenGL/ES2Renderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 192
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
