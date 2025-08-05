.class LOpenGL/ES3Renderer$1;
.super Ljava/lang/Object;
.source "ES3Renderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LOpenGL/ES3Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LOpenGL/ES3Renderer;


# direct methods
.method constructor <init>(LOpenGL/ES3Renderer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 185
    iput-object p1, p0, LOpenGL/ES3Renderer$1;->this$0:LOpenGL/ES3Renderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 187
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
