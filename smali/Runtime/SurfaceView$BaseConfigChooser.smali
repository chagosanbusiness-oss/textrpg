.class abstract LRuntime/SurfaceView$BaseConfigChooser;
.super Ljava/lang/Object;
.source "SurfaceView.java"

# interfaces
.implements LRuntime/SurfaceView$EGLConfigChooser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LRuntime/SurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "BaseConfigChooser"
.end annotation


# instance fields
.field protected eglContextClientVersion:I

.field protected mConfigSpec:[I

.field final synthetic this$0:LRuntime/SurfaceView;


# direct methods
.method public constructor <init>(LRuntime/SurfaceView;I[I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "version",
            "configSpec"
        }
    .end annotation

    .line 968
    iput-object p1, p0, LRuntime/SurfaceView$BaseConfigChooser;->this$0:LRuntime/SurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 969
    iput p2, p0, LRuntime/SurfaceView$BaseConfigChooser;->eglContextClientVersion:I

    .line 970
    invoke-direct {p0, p3}, LRuntime/SurfaceView$BaseConfigChooser;->filterConfigSpec([I)[I

    move-result-object p1

    iput-object p1, p0, LRuntime/SurfaceView$BaseConfigChooser;->mConfigSpec:[I

    return-void
.end method

.method private better(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "a",
            "b",
            "egl",
            "display"
        }
    .end annotation

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/16 v1, 0x3025

    .line 1040
    invoke-interface {p3, p4, p1, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    const/4 v2, 0x0

    .line 1041
    aget v3, v0, v2

    .line 1043
    invoke-interface {p3, p4, p2, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1044
    aget v1, v0, v2

    if-le v3, v1, :cond_1

    goto :goto_1

    :cond_1
    if-ge v3, v1, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x3024

    .line 1052
    invoke-interface {p3, p4, p1, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1053
    aget v3, v0, v2

    .line 1055
    invoke-interface {p3, p4, p2, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1056
    aget p3, v0, v2

    if-le v3, p3, :cond_3

    goto :goto_1

    :cond_3
    if-ge v3, p3, :cond_4

    :goto_0
    move-object p1, p2

    :cond_4
    :goto_1
    return-object p1
.end method

.method private filterConfigSpec([I)[I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "configSpec"
        }
    .end annotation

    .line 1077
    iget v0, p0, LRuntime/SurfaceView$BaseConfigChooser;->eglContextClientVersion:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return-object p1

    .line 1083
    :cond_0
    array-length v0, p1

    add-int/lit8 v2, v0, 0x2

    .line 1084
    new-array v2, v2, [I

    add-int/lit8 v3, v0, -0x1

    const/4 v4, 0x0

    .line 1085
    invoke-static {p1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p1, 0x3040

    .line 1086
    aput p1, v2, v3

    .line 1087
    iget p1, p0, LRuntime/SurfaceView$BaseConfigChooser;->eglContextClientVersion:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x4

    .line 1088
    aput p1, v2, v0

    goto :goto_0

    :cond_1
    const/16 p1, 0x40

    .line 1090
    aput p1, v2, v0

    :goto_0
    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x3038

    .line 1092
    aput p1, v2, v0

    return-object v2
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "egl",
            "display"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 977
    iget-object v3, p0, LRuntime/SurfaceView$BaseConfigChooser;->mConfigSpec:[I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v6, v0

    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    .line 982
    aget v5, v0, v1

    if-gtz v5, :cond_0

    const-string p1, "No config present"

    .line 985
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 989
    :cond_0
    new-array v7, v5, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 991
    iget-object v3, p0, LRuntime/SurfaceView$BaseConfigChooser;->mConfigSpec:[I

    move-object v1, p1

    move-object v2, p2

    move-object v4, v7

    move-object v6, v0

    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 995
    invoke-virtual {p0, p1, p2, v7}, LRuntime/SurfaceView$BaseConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object p2

    if-nez p2, :cond_1

    const-string v0, "No config chosen"

    .line 998
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 1001
    iget-object v0, p0, LRuntime/SurfaceView$BaseConfigChooser;->this$0:LRuntime/SurfaceView;

    iget-object v1, v0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-static {v0, p1, v1, p2}, LRuntime/SurfaceView;->access$000(LRuntime/SurfaceView;Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)V

    :cond_2
    return-object p2

    .line 992
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "eglChooseConfig#2 failed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 979
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "eglChooseConfig failed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method abstract chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "egl",
            "display",
            "configs"
        }
    .end annotation
.end method

.method public secondaryConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "egl",
            "display"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1012
    invoke-interface {p1, p2, v1, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigs(Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1013
    aget v1, v0, v2

    .line 1016
    new-array v3, v1, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 1017
    invoke-interface {p1, p2, v3, v1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigs(Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1019
    invoke-virtual {p0, p1, p2, v3}, LRuntime/SurfaceView$BaseConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 1023
    aget-object v4, v3, v2

    invoke-direct {p0, v0, v4, p1, p2}, LRuntime/SurfaceView$BaseConfigChooser;->better(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v1, "EGLConfigChooser Chosen EGLConfig:"

    .line 1026
    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1027
    iget-object v1, p0, LRuntime/SurfaceView$BaseConfigChooser;->this$0:LRuntime/SurfaceView;

    invoke-static {v1, p1, p2, v0}, LRuntime/SurfaceView;->access$000(LRuntime/SurfaceView;Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)V

    return-object v0
.end method
