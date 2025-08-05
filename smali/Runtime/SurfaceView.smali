.class public LRuntime/SurfaceView;
.super Landroid/view/SurfaceView;
.source "SurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LRuntime/SurfaceView$ComponentSizeChooser;,
        LRuntime/SurfaceView$CTEGLConfigChooser;,
        LRuntime/SurfaceView$BaseConfigChooser;,
        LRuntime/SurfaceView$EGLConfigChooser;
    }
.end annotation


# static fields
.field public static ES:I = 0x1

.field private static eglInit:Z = false

.field public static hasEnded:Z = false

.field public static hasSurface:Z = false

.field public static inst:LRuntime/SurfaceView;

.field public static maxSize:I


# instance fields
.field public LOG_THREADS:Z

.field public MODE_444:I

.field public MODE_565:I

.field public MODE_888:I

.field private OuyaPlayer:I

.field protected egl:Ljavax/microedition/khronos/egl/EGL10;

.field public eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field public eglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field public eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field public eglError:I

.field public eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private firePlayer:I

.field hasType:Z

.field hasUiContext:Z

.field private images:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LBanks/CImage;",
            ">;"
        }
    .end annotation
.end field

.field private initFireTV:Z

.field private initNexusTV:Z

.field private initOUYA:Z

.field private joyPI:D

.field private joyanglezone:D

.field match:Z

.field private nexusPlayer:I

.field public pixelFormat:I

.field preserve:Z

.field reinit:Z

.field public renderer:LOpenGL/GLRenderer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 73
    iput p1, p0, LRuntime/SurfaceView;->pixelFormat:I

    const/4 v0, 0x2

    .line 75
    iput v0, p0, LRuntime/SurfaceView;->MODE_888:I

    .line 76
    iput p1, p0, LRuntime/SurfaceView;->MODE_565:I

    const/4 v1, 0x0

    .line 77
    iput v1, p0, LRuntime/SurfaceView;->MODE_444:I

    .line 79
    iput-boolean p1, p0, LRuntime/SurfaceView;->match:Z

    .line 93
    iput-boolean p1, p0, LRuntime/SurfaceView;->LOG_THREADS:Z

    .line 98
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, LRuntime/SurfaceView;->images:Ljava/util/Set;

    const/4 v2, -0x1

    .line 100
    iput v2, p0, LRuntime/SurfaceView;->OuyaPlayer:I

    .line 101
    iput v2, p0, LRuntime/SurfaceView;->nexusPlayer:I

    .line 102
    iput v2, p0, LRuntime/SurfaceView;->firePlayer:I

    .line 103
    iput-boolean v1, p0, LRuntime/SurfaceView;->initOUYA:Z

    .line 104
    iput-boolean v1, p0, LRuntime/SurfaceView;->initFireTV:Z

    .line 105
    iput-boolean v1, p0, LRuntime/SurfaceView;->initNexusTV:Z

    .line 174
    iput-boolean v1, p0, LRuntime/SurfaceView;->preserve:Z

    .line 175
    iput-boolean v1, p0, LRuntime/SurfaceView;->reinit:Z

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 869
    iput-wide v2, p0, LRuntime/SurfaceView;->joyPI:D

    const-wide v2, 0x3ff0c152382d7365L    # 1.0471975511965976

    .line 870
    iput-wide v2, p0, LRuntime/SurfaceView;->joyanglezone:D

    .line 112
    sput-object p0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    .line 114
    invoke-virtual {p0}, LRuntime/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 115
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x11

    if-ge v2, v3, :cond_0

    .line 116
    invoke-virtual {p0}, LRuntime/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v0}, Landroid/view/SurfaceHolder;->setType(I)V

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p0}, LRuntime/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v2, -0x3

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 120
    :goto_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getPixelFormat()I

    move-result v0

    iput v0, p0, LRuntime/SurfaceView;->pixelFormat:I

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pixel Format from display: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, LRuntime/SurfaceView;->pixelFormat:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 124
    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, LRuntime/SurfaceView;->initFireTV:Z

    if-nez v0, :cond_1

    .line 125
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, LExtensions/CRunFIRETV;->init(Landroid/content/Context;)V

    .line 126
    iput-boolean p1, p0, LRuntime/SurfaceView;->initFireTV:Z

    .line 129
    :cond_1
    sget-boolean v0, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, LRuntime/SurfaceView;->initNexusTV:Z

    if-nez v0, :cond_2

    .line 130
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, LExtensions/CRunNEXUSTV;->init(Landroid/content/Context;)V

    .line 131
    iput-boolean p1, p0, LRuntime/SurfaceView;->initNexusTV:Z

    .line 134
    :cond_2
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, LRuntime/SurfaceView;->initOUYA:Z

    if-nez v0, :cond_3

    .line 135
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v0}, LExtensions/CRunOUYA;->init(Landroid/content/Context;)V

    .line 136
    iput-boolean p1, p0, LRuntime/SurfaceView;->initOUYA:Z

    :cond_3
    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    .line 141
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v3, :cond_4

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, LRuntime/SurfaceView;->hasType:Z

    .line 143
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hasType: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, LRuntime/SurfaceView;->hasType:Z

    if-eqz v0, :cond_5

    const-string v0, "latest"

    goto :goto_2

    :cond_5
    const-string v0, "oldest"

    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 144
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OpenGL2.0: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, LRuntime/SurfaceView;->detectOpenGLES20()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "yes"

    goto :goto_3

    :cond_6
    const-string v0, "no"

    :goto_3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method private InsideZone(DDD)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "angle",
            "angle_ref",
            "gap"
        }
    .end annotation

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    div-double/2addr p5, v0

    sub-double v0, p3, p5

    cmpl-double v2, p1, v0

    if-lez v2, :cond_0

    add-double/2addr p3, p5

    cmpg-double p5, p1, p3

    if-gez p5, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic access$000(LRuntime/SurfaceView;Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3}, LRuntime/SurfaceView;->printEGL(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)V

    return-void
.end method

.method private detectOpenGLES20()Z
    .locals 3

    .line 939
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 940
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getDeviceConfigurationInfo()Landroid/content/pm/ConfigurationInfo;

    move-result-object v0

    .line 941
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "asked OpenGL2 detected version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/content/pm/ConfigurationInfo;->getGlEsVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 942
    iget v0, v0, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    const/high16 v1, 0x20000

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private detectOpenGLES30()Z
    .locals 3

    .line 947
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 948
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getDeviceConfigurationInfo()Landroid/content/pm/ConfigurationInfo;

    move-result-object v0

    .line 949
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "asked OpenGL3 detected version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/content/pm/ConfigurationInfo;->getGlEsVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 950
    iget v0, v0, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    const/high16 v1, 0x30000

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getErrorString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "error"
        }
    .end annotation

    packed-switch p0, :pswitch_data_0

    .line 1265
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "EGL_CONTEXT_LOST"

    return-object p0

    :pswitch_1
    const-string p0, "EGL_BAD_SURFACE"

    return-object p0

    :pswitch_2
    const-string p0, "EGL_BAD_PARAMETER"

    return-object p0

    :pswitch_3
    const-string p0, "EGL_BAD_NATIVE_WINDOW"

    return-object p0

    :pswitch_4
    const-string p0, "EGL_BAD_NATIVE_PIXMAP"

    return-object p0

    :pswitch_5
    const-string p0, "EGL_BAD_MATCH"

    return-object p0

    :pswitch_6
    const-string p0, "EGL_BAD_DISPLAY"

    return-object p0

    :pswitch_7
    const-string p0, "EGL_BAD_CURRENT_SURFACE"

    return-object p0

    :pswitch_8
    const-string p0, "EGL_BAD_CONTEXT"

    return-object p0

    :pswitch_9
    const-string p0, "EGL_BAD_CONFIG"

    return-object p0

    :pswitch_a
    const-string p0, "EGL_BAD_ATTRIBUTE"

    return-object p0

    :pswitch_b
    const-string p0, "EGL_BAD_ALLOC"

    return-object p0

    :pswitch_c
    const-string p0, "EGL_BAD_ACCESS"

    return-object p0

    :pswitch_d
    const-string p0, "EGL_NOT_INITIALIZED"

    return-object p0

    :pswitch_e
    const-string p0, "EGL_SUCCESS"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x3000
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private joystickResult(D)I
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_8

    const-wide/16 v6, 0x0

    .line 885
    iget-wide v8, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v3, p0

    move-wide v4, p1

    invoke-direct/range {v3 .. v9}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-nez v0, :cond_7

    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v7, v0, v2

    iget-wide v9, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v4 .. v10}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 890
    :cond_0
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    div-double v7, v0, v2

    iget-wide v9, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v4 .. v10}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto/16 :goto_1

    .line 895
    :cond_1
    iget-wide v3, p0, LRuntime/SurfaceView;->joyPI:D

    iget-wide v5, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v0, p0

    move-wide v1, p1

    invoke-direct/range {v0 .. v6}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x4

    goto/16 :goto_1

    .line 900
    :cond_2
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v0, v2

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    mul-double v9, v0, v4

    iget-wide v11, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v6, p0

    move-wide v7, p1

    invoke-direct/range {v6 .. v12}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x2

    goto :goto_1

    .line 905
    :cond_3
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    div-double v7, v0, v2

    iget-wide v9, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v4 .. v10}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 p1, 0x9

    goto :goto_1

    .line 910
    :cond_4
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    div-double/2addr v0, v2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double v9, v0, v4

    iget-wide v11, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v6, p0

    move-wide v7, p1

    invoke-direct/range {v6 .. v12}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p1, 0x5

    goto :goto_1

    .line 915
    :cond_5
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    div-double/2addr v0, v2

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    mul-double v9, v0, v4

    iget-wide v11, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v6, p0

    move-wide v7, p1

    invoke-direct/range {v6 .. v12}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p1, 0x6

    goto :goto_1

    .line 920
    :cond_6
    iget-wide v0, p0, LRuntime/SurfaceView;->joyPI:D

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x401c000000000000L    # 7.0

    mul-double v7, v0, v2

    iget-wide v9, p0, LRuntime/SurfaceView;->joyanglezone:D

    move-object v4, p0

    move-wide v5, p1

    invoke-direct/range {v4 .. v10}, LRuntime/SurfaceView;->InsideZone(DDD)Z

    move-result p1

    if-eqz p1, :cond_8

    const/16 p1, 0xa

    goto :goto_1

    :cond_7
    :goto_0
    const/16 p1, 0x8

    goto :goto_1

    :cond_8
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method private printEGL(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "egl",
            "display",
            "conf"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [I

    if-eqz p3, :cond_0

    .line 1193
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "conf = %s"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x3024

    .line 1195
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1196
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    aget v4, v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "EGL_RED_SIZE  = %d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x3022

    .line 1198
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1199
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    aget v4, v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "EGL_BLUE_SIZE  = %d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x3023

    .line 1201
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1202
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    aget v4, v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "EGL_GREEN_SIZE  = %d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x3021

    .line 1204
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1205
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    aget v4, v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "EGL_ALPHA_SIZE  = %d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x3025

    .line 1207
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1208
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v0, [Ljava/lang/Object;

    aget v4, v1, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "EGL_DEPTH_SIZE  = %d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v2, 0x303e

    .line 1213
    invoke-interface {p1, p2, p3, v2, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    .line 1214
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p2, v0, [Ljava/lang/Object;

    aget p3, v1, v5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v5

    const-string p3, "EGL_ALPHA_MASK_SIZE  = %d"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private setRenderer(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "EGLCLientVersion"
        }
    .end annotation

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 224
    new-instance p1, LOpenGL/ES1Renderer;

    invoke-direct {p1}, LOpenGL/ES1Renderer;-><init>()V

    iput-object p1, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    .line 225
    check-cast p1, LOpenGL/ES1Renderer;

    iget-object v0, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v0}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    iget-object v1, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-virtual {p1, v0, v1}, LOpenGL/ES1Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL11;Ljavax/microedition/khronos/egl/EGLConfig;)V

    goto :goto_0

    .line 213
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x11

    if-le p1, v0, :cond_1

    invoke-direct {p0}, LRuntime/SurfaceView;->detectOpenGLES30()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 214
    new-instance p1, LOpenGL/ES3Renderer;

    invoke-direct {p1}, LOpenGL/ES3Renderer;-><init>()V

    iput-object p1, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    .line 215
    check-cast p1, LOpenGL/ES3Renderer;

    iget-object v0, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-virtual {p1, v0}, LOpenGL/ES3Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V

    goto :goto_0

    .line 218
    :cond_1
    new-instance p1, LOpenGL/ES2Renderer;

    invoke-direct {p1}, LOpenGL/ES2Renderer;-><init>()V

    iput-object p1, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    .line 219
    check-cast p1, LOpenGL/ES2Renderer;

    iget-object v0, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-virtual {p1, v0}, LOpenGL/ES2Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V

    goto :goto_0

    .line 208
    :cond_2
    new-instance p1, LOpenGL/ES2Renderer;

    invoke-direct {p1}, LOpenGL/ES2Renderer;-><init>()V

    iput-object p1, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    .line 209
    check-cast p1, LOpenGL/ES2Renderer;

    iget-object v0, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-virtual {p1, v0}, LOpenGL/ES2Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V

    :goto_0
    return-void
.end method

.method private throwEglException(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "function"
        }
    .end annotation

    .line 1221
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    invoke-direct {p0, p1, v0}, LRuntime/SurfaceView;->throwEglException(Ljava/lang/String;I)V

    return-void
.end method

.method private throwEglException(Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "function",
            "error"
        }
    .end annotation

    .line 1225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, LRuntime/SurfaceView;->getErrorString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1226
    iget-boolean p2, p0, LRuntime/SurfaceView;->LOG_THREADS:Z

    if-eqz p2, :cond_0

    .line 1227
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "throwEglException tid="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 1229
    :cond_0
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public createSurface(Landroid/view/SurfaceHolder;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "holder"
        }
    .end annotation

    .line 286
    iget-object v0, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_0

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v0, v1, :cond_0

    const-string v0, "createSurface: Making current..."

    .line 288
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 290
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 291
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 294
    :cond_0
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, p1, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz p1, :cond_1

    .line 296
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-ne p1, v0, :cond_2

    :cond_1
    const-string p1, "createWindowSurface"

    .line 297
    invoke-direct {p0, p1}, LRuntime/SurfaceView;->throwEglException(Ljava/lang/String;)V

    .line 300
    :cond_2
    iget-object p1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v0, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v1, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v2, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {p1, v0, v1, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "eglMakeCurrent"

    .line 301
    invoke-direct {p0, p1}, LRuntime/SurfaceView;->throwEglException(Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x1

    .line 304
    sput-boolean p1, LRuntime/SurfaceView;->hasSurface:Z

    new-array p1, p1, [I

    const/16 v0, 0xd33

    const/4 v1, 0x0

    .line 307
    invoke-static {v0, p1, v1}, Landroid/opengl/GLES10;->glGetIntegerv(I[II)V

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Max texture size = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 309
    aget p1, p1, v1

    sput p1, LRuntime/SurfaceView;->maxSize:I

    return-void
.end method

.method public destroySurface()V
    .locals 5

    .line 426
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v0, :cond_0

    .line 427
    iget-object v0, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_0

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 428
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 429
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    const/4 v0, 0x0

    .line 430
    iput-object v0, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    const/4 v0, 0x0

    .line 431
    sput-boolean v0, LRuntime/SurfaceView;->hasSurface:Z

    const-string v0, "No Surface"

    .line 432
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public drawBitmap()Landroid/graphics/Bitmap;
    .locals 3

    .line 346
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->currentWidth:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->viewportX:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 347
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->currentHeight:I

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportY:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    .line 349
    invoke-virtual {p0, v2, v2, v0, v1}, LRuntime/SurfaceView;->drawBitmap(IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public drawBitmap(IIII)Landroid/graphics/Bitmap;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h"
        }
    .end annotation

    .line 355
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-ge v0, v1, :cond_0

    .line 356
    invoke-virtual {p0}, LRuntime/SurfaceView;->makeCurrentIfNecessary()V

    .line 358
    :cond_0
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    monitor-enter v0

    .line 360
    :try_start_0
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    if-eqz v1, :cond_2

    .line 361
    sget-object v2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v1, p0, LRuntime/SurfaceView;->pixelFormat:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_1
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    :goto_0
    move-object v7, v1

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v2 .. v7}, LOpenGL/GLRenderer;->drawBitmap(IIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 362
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "the bitmap returned "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_3

    const-string p3, "full"

    goto :goto_2

    :cond_3
    const-string p3, "empty"

    :goto_2
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 363
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public firstWait()V
    .locals 1

    .line 152
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglWaitGL()Z

    return-void
.end method

.method getPlayerBits(I)B
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyCode"
        }
    .end annotation

    const/16 v0, 0x60

    if-eq p1, v0, :cond_1

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    :pswitch_0
    const/16 p1, 0x8

    return p1

    :pswitch_1
    const/4 p1, 0x4

    return p1

    :pswitch_2
    const/4 p1, 0x2

    return p1

    :pswitch_3
    const/4 p1, 0x1

    return p1

    :cond_0
    const/16 p1, 0x20

    return p1

    :cond_1
    :pswitch_4
    const/16 p1, 0x10

    return p1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public makeCurrent()Z
    .locals 4

    .line 321
    iget-object v0, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_1

    iget-object v0, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_1

    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 323
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "!!! eglMakeCurrent FAILED : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 327
    :cond_0
    iget-object v0, p0, LRuntime/SurfaceView;->renderer:LOpenGL/GLRenderer;

    sput-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    .line 332
    sput-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    const-string v0, "Can\'t make current"

    .line 334
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public makeCurrentIfNecessary()V
    .locals 1

    .line 341
    iget-boolean v0, p0, LRuntime/SurfaceView;->hasUiContext:Z

    if-eqz v0, :cond_0

    .line 342
    invoke-virtual {p0}, LRuntime/SurfaceView;->makeCurrent()Z

    :cond_0
    return-void
.end method

.method public makeSurface()Z
    .locals 1

    .line 170
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {p0, v0}, LRuntime/SurfaceView;->createSurface(Landroid/view/SurfaceHolder;)V

    .line 171
    sget-boolean v0, LRuntime/SurfaceView;->hasSurface:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 384
    invoke-super {p0}, Landroid/view/SurfaceView;->onDetachedFromWindow()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    const-string p1, "Surface onDraw"

    .line 390
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 689
    sget-boolean v2, LRuntime/MMFRuntime;->OUYA:Z

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/16 v6, 0xb

    const/4 v7, 0x0

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    if-eqz v2, :cond_2

    .line 690
    invoke-static/range {p1 .. p1}, LExtensions/CRunOUYA;->onMotionEvent(Landroid/view/MotionEvent;)I

    move-result v2

    iput v2, v0, LRuntime/SurfaceView;->OuyaPlayer:I

    .line 695
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v2, v6, :cond_0

    iget v2, v0, LRuntime/SurfaceView;->OuyaPlayer:I

    sget-object v10, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v10, v10, LRuntime/MMFRuntime;->OuyaTouchPad:I

    if-ne v2, v10, :cond_0

    .line 697
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    and-int/2addr v2, v4

    if-eqz v2, :cond_0

    .line 698
    invoke-virtual/range {p0 .. p1}, LRuntime/SurfaceView;->onTouchPad(Landroid/view/MotionEvent;)V

    .line 702
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v2, v6, :cond_2

    iget v2, v0, LRuntime/SurfaceView;->OuyaPlayer:I

    if-le v2, v5, :cond_2

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    .line 704
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 708
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_2

    .line 710
    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    .line 711
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v10

    mul-float v11, v2, v2

    mul-float v12, v10, v10

    add-float/2addr v11, v12

    const v12, 0x3d23d70b    # 0.040000003f

    cmpl-float v11, v11, v12

    if-lez v11, :cond_1

    .line 726
    iget-wide v11, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v11, v11, v8

    neg-float v10, v10

    float-to-double v13, v10

    float-to-double v3, v2

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    add-double/2addr v11, v2

    iget-wide v2, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v2, v2, v8

    rem-double/2addr v11, v2

    .line 728
    invoke-direct {v0, v11, v12}, LRuntime/SurfaceView;->joystickResult(D)I

    move-result v2

    .line 729
    sget-object v3, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v4, v0, LRuntime/SurfaceView;->OuyaPlayer:I

    aget-byte v11, v3, v4

    int-to-byte v2, v2

    or-int/2addr v2, v11

    int-to-byte v2, v2

    aput-byte v2, v3, v4

    goto :goto_0

    .line 733
    :cond_1
    sget-object v2, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v3, v0, LRuntime/SurfaceView;->OuyaPlayer:I

    aget-byte v4, v2, v3

    and-int/lit16 v4, v4, 0xf0

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 739
    :cond_2
    :goto_0
    sget-boolean v2, LRuntime/MMFRuntime;->NEXUSTV:Z

    const v3, 0x3cb851ec    # 0.0225f

    const v4, 0x1000010

    if-eqz v2, :cond_4

    .line 740
    invoke-static/range {p1 .. p1}, LExtensions/CRunNEXUSTV;->onMotionEvent(Landroid/view/MotionEvent;)I

    move-result v2

    iput v2, v0, LRuntime/SurfaceView;->nexusPlayer:I

    .line 743
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v2, v6, :cond_4

    iget v2, v0, LRuntime/SurfaceView;->nexusPlayer:I

    if-le v2, v5, :cond_4

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    .line 745
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 749
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_4

    .line 751
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v11, 0x2

    if-ne v2, v11, :cond_4

    .line 753
    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/4 v10, 0x1

    .line 754
    invoke-virtual {v1, v10}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v11

    mul-float v12, v2, v2

    mul-float v13, v11, v11

    add-float/2addr v12, v13

    cmpl-float v12, v12, v3

    if-lez v12, :cond_3

    .line 758
    iget-wide v12, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v12, v12, v8

    neg-float v11, v11

    float-to-double v10, v11

    float-to-double v14, v2

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v10

    add-double/2addr v12, v10

    iget-wide v10, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v10, v10, v8

    rem-double/2addr v12, v10

    .line 760
    invoke-direct {v0, v12, v13}, LRuntime/SurfaceView;->joystickResult(D)I

    move-result v2

    .line 761
    sget-object v10, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v11, v0, LRuntime/SurfaceView;->nexusPlayer:I

    aget-byte v12, v10, v11

    int-to-byte v2, v2

    or-int/2addr v2, v12

    int-to-byte v2, v2

    aput-byte v2, v10, v11

    goto :goto_1

    .line 765
    :cond_3
    sget-object v2, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v10, v0, LRuntime/SurfaceView;->nexusPlayer:I

    aget-byte v11, v2, v10

    and-int/lit16 v11, v11, 0xf0

    int-to-byte v11, v11

    aput-byte v11, v2, v10

    .line 772
    :cond_4
    :goto_1
    sget-boolean v2, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v2, :cond_6

    .line 773
    invoke-static/range {p1 .. p1}, LExtensions/CRunFIRETV;->onMotionEvent(Landroid/view/MotionEvent;)I

    move-result v2

    iput v2, v0, LRuntime/SurfaceView;->firePlayer:I

    .line 776
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v2, v6, :cond_6

    iget v2, v0, LRuntime/SurfaceView;->firePlayer:I

    if-le v2, v5, :cond_6

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    .line 778
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 782
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_6

    .line 784
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_6

    .line 786
    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    const/4 v4, 0x1

    .line 787
    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    mul-float v4, v2, v2

    mul-float v5, v1, v1

    add-float/2addr v4, v5

    cmpl-float v3, v4, v3

    if-lez v3, :cond_5

    .line 790
    iget-wide v3, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v3, v3, v8

    neg-float v1, v1

    float-to-double v5, v1

    float-to-double v1, v2

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    add-double/2addr v3, v1

    iget-wide v1, v0, LRuntime/SurfaceView;->joyPI:D

    mul-double v1, v1, v8

    rem-double/2addr v3, v1

    .line 792
    invoke-direct {v0, v3, v4}, LRuntime/SurfaceView;->joystickResult(D)I

    move-result v1

    .line 793
    sget-object v2, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v3, v0, LRuntime/SurfaceView;->firePlayer:I

    aget-byte v4, v2, v3

    int-to-byte v1, v1

    or-int/2addr v1, v4

    int-to-byte v1, v1

    aput-byte v1, v2, v3

    goto :goto_2

    .line 797
    :cond_5
    sget-object v1, LApplication/CJoystickFIRETV;->rhPlayer:[B

    iget v2, v0, LRuntime/SurfaceView;->firePlayer:I

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xf0

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    :cond_6
    :goto_2
    return v7
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    .line 500
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "No App detected"

    .line 501
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v1

    .line 505
    :cond_0
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    const/4 v2, -0x1

    if-eqz v0, :cond_1

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 509
    invoke-static {p1, p2}, LExtensions/CRunOUYA;->keyDownAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 511
    sget-object v3, LApplication/CJoystickOUYA;->rhPlayer:[B

    .line 512
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v4

    .line 513
    aget-byte v5, v3, v0

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 515
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 516
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    .line 517
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 519
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunOUYA;

    invoke-virtual {v3, p1, p2}, LExtensions/CRunOUYA;->keyDown(ILandroid/view/KeyEvent;)Z

    goto :goto_0

    .line 525
    :cond_1
    sget-boolean v0, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-eqz v0, :cond_2

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 529
    invoke-static {p1, p2}, LExtensions/CRunNEXUSTV;->keyDownAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_2

    .line 533
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v3

    .line 535
    sget-object v4, LApplication/CJoystickNEXUSTV;->rhPlayer:[B

    aget-byte v5, v4, v0

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v4, v0

    .line 542
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 543
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    .line 544
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 546
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunNEXUSTV;

    invoke-virtual {v3, p1, p2}, LExtensions/CRunNEXUSTV;->keyDown(ILandroid/view/KeyEvent;)Z

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    .line 552
    :cond_3
    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_4

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_4

    .line 556
    invoke-static {p1, p2}, LExtensions/CRunFIRETV;->keyDownAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_4

    .line 558
    sget-object v2, LApplication/CJoystickFIRETV;->rhPlayer:[B

    .line 559
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v4

    .line 560
    aget-byte v5, v2, v0

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v2, v0

    .line 562
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 563
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 565
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunFIRETV;

    invoke-virtual {v2, p1, p2}, LExtensions/CRunFIRETV;->keyDown(ILandroid/view/KeyEvent;)Z

    goto :goto_2

    :cond_4
    if-nez v3, :cond_5

    if-eqz p2, :cond_5

    .line 573
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v0, v2}, LApplication/CRunApp;->keyDown(I)V

    :cond_5
    if-nez v3, :cond_6

    .line 576
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    const/4 v1, 0x1

    :cond_7
    return v1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "keyCode",
            "msg"
        }
    .end annotation

    .line 585
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "No App detected"

    .line 586
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return v1

    .line 590
    :cond_0
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    const/4 v2, -0x1

    if-eqz v0, :cond_1

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 594
    invoke-static {p1, p2}, LExtensions/CRunOUYA;->keyUpAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 596
    sget-object v3, LApplication/CJoystickOUYA;->rhPlayer:[B

    .line 597
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v4

    xor-int/2addr v4, v2

    int-to-byte v4, v4

    .line 598
    aget-byte v5, v3, v0

    and-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 600
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 601
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->ouyaObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 603
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunOUYA;

    invoke-virtual {v3, p1, p2}, LExtensions/CRunOUYA;->keyUp(ILandroid/view/KeyEvent;)Z

    goto :goto_0

    .line 609
    :cond_1
    sget-boolean v0, LRuntime/MMFRuntime;->NEXUSTV:Z

    if-eqz v0, :cond_3

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_3

    .line 613
    invoke-static {p1, p2}, LExtensions/CRunNEXUSTV;->keyUpAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_2

    .line 617
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v3

    xor-int/2addr v3, v2

    int-to-byte v3, v3

    .line 619
    sget-object v4, LApplication/CJoystickNEXUSTV;->rhPlayer:[B

    aget-byte v5, v4, v0

    and-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v4, v0

    .line 625
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 626
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->nexustvObjects:Ljava/util/Set;

    .line 627
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 629
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunNEXUSTV;

    invoke-virtual {v3, p1, p2}, LExtensions/CRunNEXUSTV;->keyUp(ILandroid/view/KeyEvent;)Z

    goto :goto_1

    :cond_2
    const-string v0, "Player incorrectly detected ..."

    .line 635
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 639
    :cond_3
    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_4

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_4

    .line 643
    invoke-static {p1, p2}, LExtensions/CRunFIRETV;->keyUpAtPlayerNumber(ILandroid/view/KeyEvent;)I

    move-result v0

    if-eq v0, v2, :cond_4

    .line 645
    sget-object v3, LApplication/CJoystickFIRETV;->rhPlayer:[B

    .line 646
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->getPlayerBits(I)B

    move-result v4

    xor-int/2addr v2, v4

    int-to-byte v2, v2

    .line 647
    aget-byte v4, v3, v0

    and-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    .line 649
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 650
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->firetvObjects:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 652
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunFIRETV;

    invoke-virtual {v2, p1, p2}, LExtensions/CRunFIRETV;->keyUp(ILandroid/view/KeyEvent;)Z

    goto :goto_2

    :cond_4
    if-eqz p2, :cond_5

    .line 660
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v0, v2}, LApplication/CRunApp;->keyUp(I)V

    .line 663
    :cond_5
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "event"
        }
    .end annotation

    .line 850
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_4

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    if-eqz v0, :cond_4

    .line 851
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v0, :cond_0

    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_2

    :cond_0
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_1

    iget v0, p0, LRuntime/SurfaceView;->OuyaPlayer:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->OuyaTouchPad:I

    if-eq v0, v1, :cond_2

    :cond_1
    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_4

    .line 854
    :cond_2
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->appRunningState:I

    if-lez v0, :cond_3

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->appRunningState:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_3

    .line 855
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    invoke-virtual {v0, p1}, LRuntime/CTouchManager;->process(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 857
    :cond_3
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchPad(Landroid/view/MotionEvent;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "event"
        }
    .end annotation

    .line 667
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_0

    .line 668
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 669
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 671
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 672
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->viewportY:I

    int-to-float v1, v1

    sub-float/2addr p1, v1

    .line 674
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    div-float/2addr v0, v1

    .line 675
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleY:F

    div-float/2addr p1, v1

    .line 677
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    float-to-int v0, v0

    float-to-int p1, p1

    invoke-virtual {v1, v0, p1}, LApplication/CRunApp;->setCursorPos(II)V

    :cond_0
    return-void
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "event"
        }
    .end annotation

    .line 812
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_4

    .line 813
    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-nez v0, :cond_0

    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_2

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-le v0, v1, :cond_1

    sget-boolean v0, LRuntime/MMFRuntime;->OUYA:Z

    if-eqz v0, :cond_1

    iget v0, p0, LRuntime/SurfaceView;->OuyaPlayer:I

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->OuyaTouchPad:I

    if-eq v0, v2, :cond_2

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v1, :cond_3

    sget-boolean v0, LRuntime/MMFRuntime;->FIRETV:Z

    if-eqz v0, :cond_3

    .line 818
    :cond_2
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, LApplication/CRunApp;->trackballMove(II)V

    .line 819
    :cond_3
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->touchManager:LRuntime/CTouchManager;

    invoke-virtual {v0, p1}, LRuntime/CTouchManager;->process(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hasWindowFocus"
        }
    .end annotation

    .line 828
    invoke-super {p0, p1}, Landroid/view/SurfaceView;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 829
    sget-boolean v0, LRuntime/SurfaceView;->hasSurface:Z

    if-eqz v0, :cond_0

    .line 830
    invoke-virtual {p0}, LRuntime/SurfaceView;->makeCurrentIfNecessary()V

    :cond_0
    if-eqz p1, :cond_1

    .line 834
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v0, LRuntime/SurfaceView$1;

    invoke-direct {v0, p0}, LRuntime/SurfaceView$1;-><init>(LRuntime/SurfaceView;)V

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    const-string p1, "Surface Windows focus change ..."

    .line 843
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public preCleaning()V
    .locals 3

    .line 396
    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    if-eqz v0, :cond_2

    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 398
    invoke-virtual {p0}, LRuntime/SurfaceView;->makeCurrentIfNecessary()V

    .line 400
    iget-object v0, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    monitor-enter v0

    .line 402
    :try_start_0
    iget-object v1, p0, LRuntime/SurfaceView;->images:Ljava/util/Set;

    sget-object v2, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 404
    iget-object v1, p0, LRuntime/SurfaceView;->images:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 406
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 407
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LBanks/CImage;

    if-eqz v2, :cond_0

    .line 410
    invoke-virtual {v2}, LBanks/CImage;->destroy()V

    goto :goto_0

    .line 414
    :cond_1
    sget-object v1, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 416
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "Finish to clear Textures"

    .line 417
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 416
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_2
    :goto_1
    const-wide/16 v0, 0x32

    .line 421
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    return-void
.end method

.method public setPreserveContextOnPause(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bflag"
        }
    .end annotation

    .line 148
    iput-boolean p1, p0, LRuntime/SurfaceView;->preserve:Z

    return-void
.end method

.method public shutdown()V
    .locals 0

    .line 459
    invoke-virtual {p0}, LRuntime/SurfaceView;->preCleaning()V

    .line 460
    invoke-virtual {p0}, LRuntime/SurfaceView;->destroySurface()V

    .line 462
    invoke-virtual {p0}, LRuntime/SurfaceView;->terminateContext()V

    return-void
.end method

.method public startEGLContext(Landroid/view/SurfaceHolder;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "holder"
        }
    .end annotation

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " creating surface w/ holder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 235
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object p1

    check-cast p1, Ljavax/microedition/khronos/egl/EGL10;

    iput-object p1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    .line 237
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object p1

    iput-object p1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 239
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Got eglDisplay : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 241
    iget-object p1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-ne p1, v0, :cond_0

    const-string p1, "eglGetDisplay failed"

    .line 242
    invoke-direct {p0, p1}, LRuntime/SurfaceView;->throwEglException(Ljava/lang/String;)V

    .line 245
    :cond_0
    sget-boolean p1, LRuntime/SurfaceView;->eglInit:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 246
    iget-object p1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {p1, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    move-result p1

    xor-int/2addr p1, v0

    sput-boolean p1, LRuntime/SurfaceView;->eglInit:Z

    :cond_1
    const/4 p1, 0x2

    new-array v1, p1, [I

    .line 250
    iget-object v2, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v2, v3, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v1

    sput-boolean v1, LRuntime/SurfaceView;->eglInit:Z

    if-nez v1, :cond_2

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not Initialized due to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v2

    invoke-static {v2}, LRuntime/SurfaceView;->getErrorString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, LRuntime/SurfaceView;->throwEglException(Ljava/lang/String;)V

    :cond_2
    const-string v1, "eglInitialize called"

    .line 255
    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 257
    sget v1, LRuntime/SurfaceView;->ES:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    invoke-direct {p0}, LRuntime/SurfaceView;->detectOpenGLES30()Z

    move-result v1

    if-nez v1, :cond_3

    .line 258
    sput p1, LRuntime/SurfaceView;->ES:I

    .line 260
    :cond_3
    new-instance v1, LRuntime/SurfaceView$CTEGLConfigChooser;

    iget-boolean v3, p0, LRuntime/SurfaceView;->hasType:Z

    if-eqz v3, :cond_4

    iget v3, p0, LRuntime/SurfaceView;->MODE_888:I

    goto :goto_0

    :cond_4
    iget v3, p0, LRuntime/SurfaceView;->MODE_565:I

    :goto_0
    sget v4, LRuntime/SurfaceView;->ES:I

    invoke-direct {v1, p0, v3, v4, v0}, LRuntime/SurfaceView$CTEGLConfigChooser;-><init>(LRuntime/SurfaceView;IIZ)V

    iget-object v3, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v4, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-virtual {v1, v3, v4}, LRuntime/SurfaceView$CTEGLConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    iput-object v1, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    if-nez v1, :cond_6

    const-string v1, "Choose Secondary Context ..."

    .line 264
    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 265
    new-instance v1, LRuntime/SurfaceView$CTEGLConfigChooser;

    iget-boolean v3, p0, LRuntime/SurfaceView;->hasType:Z

    if-eqz v3, :cond_5

    iget v3, p0, LRuntime/SurfaceView;->MODE_888:I

    goto :goto_1

    :cond_5
    iget v3, p0, LRuntime/SurfaceView;->MODE_565:I

    :goto_1
    sget v4, LRuntime/SurfaceView;->ES:I

    invoke-direct {v1, p0, v3, v4, v0}, LRuntime/SurfaceView$CTEGLConfigChooser;-><init>(LRuntime/SurfaceView;IIZ)V

    iget-object v3, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v4, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-virtual {v1, v3, v4}, LRuntime/SurfaceView$CTEGLConfigChooser;->secondaryConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    iput-object v1, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 268
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Got eglConfig : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 270
    iget-object v1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    new-array v2, v2, [I

    const/4 v6, 0x0

    const/16 v7, 0x3098

    aput v7, v2, v6

    sget v6, LRuntime/SurfaceView;->ES:I

    aput v6, v2, v0

    const/16 v6, 0x3038

    aput v6, v2, p1

    .line 271
    invoke-interface {v1, v3, v4, v5, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object p1

    iput-object p1, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 275
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Result from Context : "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v1

    invoke-static {v1}, LRuntime/SurfaceView;->getErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 277
    iget-object p1, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    iput-boolean p1, p0, LRuntime/SurfaceView;->hasUiContext:Z

    .line 279
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "hasUiContext: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, LRuntime/SurfaceView;->hasUiContext:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 280
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Context: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, LRuntime/SurfaceView;->verifyContext()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "valid"

    goto :goto_2

    :cond_7
    const-string v0, "lost"

    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "holder",
            "format",
            "w",
            "h"
        }
    .end annotation

    const-string p1, "Surface Changed"

    .line 371
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "holder"
        }
    .end annotation

    .line 180
    iget-boolean v0, p0, LRuntime/SurfaceView;->reinit:Z

    if-nez v0, :cond_0

    .line 181
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->startEGLContext(Landroid/view/SurfaceHolder;)V

    .line 183
    :cond_0
    invoke-virtual {p0, p1}, LRuntime/SurfaceView;->createSurface(Landroid/view/SurfaceHolder;)V

    .line 185
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Shader info: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x8b8c

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 187
    sget-boolean p1, LRuntime/SurfaceView;->hasSurface:Z

    if-eqz p1, :cond_1

    .line 188
    invoke-virtual {p0}, LRuntime/SurfaceView;->makeCurrent()Z

    .line 190
    :cond_1
    iget-boolean p1, p0, LRuntime/SurfaceView;->reinit:Z

    if-nez p1, :cond_2

    .line 191
    sget p1, LRuntime/SurfaceView;->ES:I

    invoke-direct {p0, p1}, LRuntime/SurfaceView;->setRenderer(I)V

    .line 193
    :cond_2
    iget-boolean p1, p0, LRuntime/SurfaceView;->reinit:Z

    if-eqz p1, :cond_3

    .line 194
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1}, LRuntime/MMFRuntime;->updateViewport()V

    :cond_3
    const/4 p1, 0x1

    .line 196
    iput-boolean p1, p0, LRuntime/SurfaceView;->reinit:Z

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "holder"
        }
    .end annotation

    const-string p1, "Surface Destroyed"

    .line 378
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 379
    invoke-virtual {p0}, LRuntime/SurfaceView;->shutdown()V

    return-void
.end method

.method public swapBuffers()Z
    .locals 3

    const/16 v0, 0x3038

    .line 157
    iput v0, p0, LRuntime/SurfaceView;->eglError:I

    .line 159
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, LRuntime/SurfaceView;->eglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    iput v0, p0, LRuntime/SurfaceView;->eglError:I

    const/16 v1, 0x300d

    if-ne v0, v1, :cond_0

    .line 162
    sget-object v0, LRuntime/SurfaceView;->inst:LRuntime/SurfaceView;

    invoke-virtual {v0}, LRuntime/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {p0, v0}, LRuntime/SurfaceView;->createSurface(Landroid/view/SurfaceHolder;)V

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public terminateContext()V
    .locals 5

    .line 438
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-boolean v0, v0, LRuntime/MMFRuntime;->askToDie:Z

    if-eqz v0, :cond_2

    .line 439
    iget-object v0, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 440
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0}, LOpenGL/GLRenderer;->destroy()V

    .line 441
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 442
    iput-object v2, p0, LRuntime/SurfaceView;->eglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 443
    iput-object v2, p0, LRuntime/SurfaceView;->eglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 444
    iput-boolean v1, p0, LRuntime/SurfaceView;->reinit:Z

    .line 446
    :cond_0
    iget-object v0, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_1

    .line 447
    iget-object v3, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v3, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 448
    iput-object v2, p0, LRuntime/SurfaceView;->eglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    const-string v0, "Finishing EGL"

    .line 449
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 451
    :cond_1
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->die()V

    .line 452
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iput-boolean v1, v0, LRuntime/MMFRuntime;->askToDie:Z

    :cond_2
    return-void
.end method

.method public verifyContext()Z
    .locals 2

    .line 314
    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetCurrentContext()Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v0

    .line 315
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, LRuntime/SurfaceView;->egl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    const/16 v1, 0x300e

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
