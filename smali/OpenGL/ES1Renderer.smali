.class public LOpenGL/ES1Renderer;
.super LOpenGL/GLRenderer;
.source "ES1Renderer.java"


# instance fields
.field didStretch:Z

.field public gl:Ljavax/microedition/khronos/opengles/GL11;

.field oldLimitX:I

.field oldLimitY:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, LOpenGL/GLRenderer;-><init>()V

    const-string v0, "ES1Renderer"

    .line 50
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 52
    invoke-direct {p0}, LOpenGL/ES1Renderer;->allocNative()V

    return-void
.end method

.method private native allocNative()V
.end method


# virtual methods
.method public addShaderFromFile(Ljava/lang/String;[Ljava/lang/String;ZZ)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "shaderName",
            "shaderVariables",
            "useTexCoord",
            "useColors"
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method

.method public addShaderFromString(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ZZ)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "vertexShader",
            "fragmentShader",
            "shaderVariables",
            "useTexCoord",
            "useColors"
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method

.method public beginWholeScreenDraw()V
    .locals 12

    .line 66
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0x1700

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    .line 67
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    .line 69
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v1, 0x1701

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    .line 70
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    .line 72
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 74
    iget-object v1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget v2, v0, LRuntime/MMFRuntime;->currentWidth:I

    iget v3, v0, LRuntime/MMFRuntime;->currentHeight:I

    const/4 v4, 0x0

    invoke-interface {v1, v4, v4, v2, v3}, Ljavax/microedition/khronos/opengles/GL11;->glViewport(IIII)V

    .line 76
    iget-object v5, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget v1, v0, LRuntime/MMFRuntime;->currentWidth:I

    int-to-float v7, v1

    iget v1, v0, LRuntime/MMFRuntime;->currentHeight:I

    int-to-float v8, v1

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-interface/range {v5 .. v11}, Ljavax/microedition/khronos/opengles/GL11;->glOrthof(FFFFFF)V

    .line 78
    sget v1, LOpenGL/GLRenderer;->limitX:I

    iput v1, p0, LOpenGL/ES1Renderer;->oldLimitX:I

    .line 79
    iget v1, v0, LRuntime/MMFRuntime;->currentWidth:I

    sput v1, LOpenGL/GLRenderer;->limitX:I

    .line 80
    sget v1, LOpenGL/GLRenderer;->limitX:I

    invoke-virtual {p0, v1}, LOpenGL/ES1Renderer;->setLimitX(I)V

    .line 82
    sget v1, LOpenGL/GLRenderer;->limitY:I

    iput v1, p0, LOpenGL/ES1Renderer;->oldLimitY:I

    .line 83
    iget v0, v0, LRuntime/MMFRuntime;->currentHeight:I

    sput v0, LOpenGL/GLRenderer;->limitY:I

    .line 84
    sget v0, LOpenGL/GLRenderer;->limitY:I

    invoke-virtual {p0, v0}, LOpenGL/ES1Renderer;->setLimitY(I)V

    return-void
.end method

.method public native clear(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation
.end method

.method public native destroy()V
.end method

.method public drawBitmap(IIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "config"
        }
    .end annotation

    move v0, p1

    int-to-float v0, v0

    .line 431
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    move/from16 v2, p2

    int-to-float v2, v2

    .line 432
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleY:F

    mul-float v2, v2, v3

    add-float/2addr v2, v1

    float-to-int v2, v2

    move/from16 v3, p3

    int-to-float v3, v3

    .line 434
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->scaleX:F

    mul-float v3, v3, v4

    add-float/2addr v3, v1

    float-to-int v3, v3

    move/from16 v4, p4

    int-to-float v4, v4

    .line 435
    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v5, v5, LRuntime/MMFRuntime;->scaleY:F

    mul-float v4, v4, v5

    add-float/2addr v4, v1

    float-to-int v1, v4

    .line 437
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportX:I

    add-int/2addr v0, v4

    .line 438
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr v2, v4

    .line 440
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->currentWidth:I

    .line 441
    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v12, v5, LRuntime/MMFRuntime;->currentHeight:I

    mul-int v5, v4, v12

    mul-int/lit8 v5, v5, 0x4

    .line 445
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 446
    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 447
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 449
    invoke-static {}, Landroid/opengl/GLES11;->glGetError()I

    .line 450
    invoke-static {}, Landroid/opengl/GLES11;->glFinish()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v9, 0x1908

    const/16 v10, 0x1401

    move v7, v4

    move v8, v12

    move-object v11, v13

    .line 451
    invoke-static/range {v5 .. v11}, Landroid/opengl/GLES11;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 452
    invoke-static {}, Landroid/opengl/GLES11;->glGetError()I

    move-result v5

    if-eqz v5, :cond_0

    .line 454
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 455
    :cond_0
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-object/from16 v5, p5

    .line 456
    invoke-static {v4, v12, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 457
    invoke-virtual {v4, v13}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 458
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    .line 459
    invoke-virtual {v10, v5, v6}, Landroid/graphics/Matrix;->preScale(FF)Z

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 460
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x0

    move-object v5, v4

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 462
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    invoke-static {v3, v1, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 463
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v2, v2

    int-to-float v2, v2

    const/4 v6, 0x0

    .line 464
    invoke-virtual {v3, v5, v0, v2, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 465
    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 467
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 469
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1
.end method

.method public endWholeScreenDraw()V
    .locals 1

    .line 90
    iget-boolean v0, p0, LOpenGL/ES1Renderer;->didStretch:Z

    invoke-virtual {p0, v0}, LOpenGL/ES1Renderer;->updateViewport(Z)V

    .line 92
    iget v0, p0, LOpenGL/ES1Renderer;->oldLimitX:I

    sput v0, LOpenGL/GLRenderer;->limitX:I

    .line 93
    iget v0, p0, LOpenGL/ES1Renderer;->oldLimitX:I

    invoke-virtual {p0, v0}, LOpenGL/ES1Renderer;->setLimitX(I)V

    .line 95
    iget v0, p0, LOpenGL/ES1Renderer;->oldLimitY:I

    sput v0, LOpenGL/GLRenderer;->limitY:I

    .line 96
    iget v0, p0, LOpenGL/ES1Renderer;->oldLimitY:I

    invoke-virtual {p0, v0}, LOpenGL/ES1Renderer;->setLimitY(I)V

    return-void
.end method

.method public fillZone(IIIII)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "color"
        }
    .end annotation

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 247
    invoke-virtual/range {v0 .. v7}, LOpenGL/ES1Renderer;->fillZone(IIIIIII)V

    return-void
.end method

.method public native fillZone(IIIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "color",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method protected native getBaseX()I
.end method

.method protected native getBaseY()I
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL11;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "gl",
            "config"
        }
    .end annotation

    .line 137
    iput-object p1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const-string p2, "ES1Renderer/onSurfaceCreated"

    .line 139
    invoke-static {p2}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 141
    sget-object p2, LOpenGL/ES1Renderer;->inst:LOpenGL/GLRenderer;

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 143
    :goto_0
    sput-object p0, LOpenGL/ES1Renderer;->inst:LOpenGL/GLRenderer;

    .line 145
    invoke-static {}, LRuntime/MMFRuntime;->installCrashReporter()V

    .line 147
    sget v0, LRuntime/MMFRuntime;->debugLevel:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    const/4 v0, 0x5

    .line 149
    iget-object v1, p0, LOpenGL/ES1Renderer;->debugWriter:LRuntime/Log;

    invoke-static {p1, v0, v1}, Landroid/opengl/GLDebugHelper;->wrap(Ljavax/microedition/khronos/opengles/GL;ILjava/io/Writer;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/opengles/GL11;

    iput-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    :cond_1
    const/16 v0, 0x1f01

    .line 153
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LOpenGL/ES1Renderer;->gpu:Ljava/lang/String;

    const/16 v0, 0x1f00

    .line 154
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LOpenGL/ES1Renderer;->gpuVendor:Ljava/lang/String;

    const/16 v0, 0x1f02

    .line 155
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LOpenGL/ES1Renderer;->glVersion:Ljava/lang/String;

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ES1Renderer : Started - GPU "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LOpenGL/ES1Renderer;->gpu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", vendor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LOpenGL/ES1Renderer;->gpuVendor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, LOpenGL/ES1Renderer;->gpu:Ljava/lang/String;

    const-string v1, "GPU"

    invoke-static {v1, v0}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, LOpenGL/ES1Renderer;->gpuVendor:Ljava/lang/String;

    const-string v1, "GPU Vendor"

    invoke-static {v1, v0}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_2

    .line 164
    iget-object v0, p0, LOpenGL/ES1Renderer;->gpu:Ljava/lang/String;

    const-string v1, "PixelFlinger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 166
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p2, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 p2, p2, -0x401

    iput p2, p1, LApplication/CRunApp;->hdr2Options:I

    .line 167
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, LRuntime/MainView;->setVisibility(I)V

    .line 171
    new-instance p1, Landroid/app/AlertDialog$Builder;

    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    const-string p2, "No GPU detected"

    .line 172
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p2, -0x3

    .line 174
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, LOpenGL/ES1Renderer$1;

    invoke-direct {v1, p0}, LOpenGL/ES1Renderer$1;-><init>(LOpenGL/ES1Renderer;)V

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    const-string v1, "Close"

    invoke-virtual {p1, p2, v1, v0}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/os/Message;)V

    const-string p2, "This application requires a GPU, but none was detected."

    .line 181
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 183
    new-instance p2, LOpenGL/ES1Renderer$2;

    invoke-direct {p2, p0}, LOpenGL/ES1Renderer$2;-><init>(LOpenGL/ES1Renderer;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 190
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void

    :cond_2
    const/16 v0, 0xbe2

    .line 197
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    const/16 v0, 0x302

    const/16 v1, 0x303

    .line 198
    invoke-interface {p1, v0, v1}, Ljavax/microedition/khronos/opengles/GL11;->glBlendFunc(II)V

    const/16 v0, 0xde1

    .line 200
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    const v0, 0x8074

    .line 202
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    const v0, 0x8078

    .line 203
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnableClientState(I)V

    const v0, 0x8076

    .line 204
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisableClientState(I)V

    const/16 v0, 0xb44

    .line 206
    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    if-nez p2, :cond_3

    .line 212
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz p1, :cond_3

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz p1, :cond_3

    .line 215
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->reinitDisplay()V

    .line 216
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->resume()V

    .line 220
    :cond_3
    iget-boolean p1, p0, LOpenGL/ES1Renderer;->didStretch:Z

    invoke-virtual {p0, p1}, LOpenGL/ES1Renderer;->updateViewport(Z)V

    .line 221
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p2, p2, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p2, p2, LApplication/CRunApp;->gaFrameRate:I

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->setFrameRate(I)V

    return-void
.end method

.method public readFramePixels([IIIIILandroid/graphics/Bitmap$Config;)Z
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pixels",
            "x",
            "y",
            "width",
            "height",
            "config"
        }
    .end annotation

    move/from16 v6, p4

    move/from16 v7, p5

    int-to-float v0, v6

    .line 477
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-int v14, v0

    int-to-float v0, v7

    .line 478
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-int v15, v0

    mul-int v0, v14, v15

    mul-int/lit8 v1, v0, 0x4

    .line 481
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 482
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move/from16 v2, p2

    int-to-float v2, v2

    .line 484
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleX:F

    mul-float v2, v2, v3

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    float-to-int v9, v2

    .line 485
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportHeight:I

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    add-int v3, p3, v7

    int-to-float v3, v3

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->scaleY:F

    mul-float v3, v3, v4

    sub-float/2addr v2, v3

    float-to-int v10, v2

    move-object/from16 v8, p0

    move v11, v14

    move v12, v15

    move-object v13, v1

    .line 487
    invoke-virtual/range {v8 .. v13}, LOpenGL/ES1Renderer;->readScreenPixels(IIIILjava/nio/ByteBuffer;)V

    .line 489
    new-array v9, v0, [I

    .line 490
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/nio/IntBuffer;->get([I)Ljava/nio/IntBuffer;

    move-object/from16 v1, p6

    .line 493
    invoke-static {v14, v15, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    sub-int v10, v0, v14

    neg-int v11, v14

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v8, v1

    .line 494
    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    const/4 v8, 0x1

    .line 496
    invoke-static {v1, v6, v7, v8}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 497
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    if-nez p1, :cond_0

    mul-int v0, v6, v7

    .line 500
    new-array v0, v0, [I

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v9

    move/from16 v3, p4

    move/from16 v6, p4

    move/from16 v7, p5

    .line 502
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 503
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    return v8
.end method

.method public readFrameToTexture(LOpenGL/ITexture;IIII)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "width",
            "height"
        }
    .end annotation

    int-to-float v0, p4

    .line 511
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-int v5, v0

    int-to-float v0, p5

    .line 512
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleY:F

    mul-float v0, v0, v1

    float-to-int v6, v0

    int-to-float p2, p2

    .line 514
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p2, p2, v0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    int-to-float v0, v0

    add-float/2addr p2, v0

    float-to-int v3, p2

    .line 515
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p2, LRuntime/MMFRuntime;->viewportHeight:I

    int-to-float p2, p2

    add-int/2addr p3, p5

    int-to-float p3, p3

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p3, p3, v0

    sub-float/2addr p2, p3

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p3, p3, LRuntime/MMFRuntime;->viewportY:I

    int-to-float p3, p3

    add-float/2addr p2, p3

    float-to-int v4, p2

    move-object v1, p0

    move-object v2, p1

    move v7, p4

    move v8, p5

    .line 517
    invoke-virtual/range {v1 .. v8}, LOpenGL/ES1Renderer;->readScreenToTexture(LOpenGL/ITexture;IIIIII)V

    return-void
.end method

.method public native readScreenPixels(IIIILjava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "width",
            "height",
            "bb"
        }
    .end annotation
.end method

.method public readScreenToTexture(LOpenGL/ITexture;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h"
        }
    .end annotation

    return-void
.end method

.method public readScreenToTexture(LOpenGL/ITexture;IIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "width",
            "height"
        }
    .end annotation

    return-void
.end method

.method public removeEffectShader()V
    .locals 0

    return-void
.end method

.method public removeShader(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation

    return-void
.end method

.method public renderBlit(LOpenGL/ITexture;IIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "xDst",
            "yDst",
            "xSrc",
            "ySrc",
            "width",
            "height"
        }
    .end annotation

    return-void
.end method

.method public renderBlitFull(LOpenGL/ITexture;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "image",
            "useResampling"
        }
    .end annotation

    .line 527
    invoke-virtual {p1}, LOpenGL/ITexture;->getWidth()I

    move-result v5

    invoke-virtual {p1}, LOpenGL/ITexture;->getHeight()I

    move-result v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v8}, LOpenGL/ES1Renderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    return-void
.end method

.method public renderFlush()V
    .locals 1

    .line 522
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0}, Ljavax/microedition/khronos/opengles/GL11;->glFlush()V

    return-void
.end method

.method public native renderGradient(IIIIIIZII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "color1",
            "color2",
            "vertical",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public renderGradientEllipse(IIIIIIZII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "color1",
            "color2",
            "vertical",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation

    .line 418
    invoke-virtual/range {p0 .. p9}, LOpenGL/ES1Renderer;->renderGradient(IIIIIIZII)V

    return-void
.end method

.method public native renderImage(LOpenGL/ITexture;ZIIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "resampling",
            "x",
            "y",
            "w",
            "h",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public renderImagewithShader(LOpenGL/ITexture;IIIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "nshader",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation

    return-void
.end method

.method public native renderLine(IIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "xA",
            "yA",
            "xB",
            "yB",
            "color",
            "thickness"
        }
    .end annotation
.end method

.method public native renderPattern(LOpenGL/ITexture;IIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public renderPatternEllipse(LOpenGL/ITexture;IIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation

    .line 425
    invoke-virtual/range {p0 .. p7}, LOpenGL/ES1Renderer;->renderPattern(LOpenGL/ITexture;IIIIII)V

    return-void
.end method

.method public renderPerspective(LOpenGL/ITexture;IIIIFFIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "fA",
            "fB",
            "pDir",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation

    return-void
.end method

.method public native renderPoint(LOpenGL/ITexture;IIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public native renderRect(IIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "w",
            "h",
            "color",
            "thickness"
        }
    .end annotation
.end method

.method public native renderScaledRotatedImage(LOpenGL/ITexture;ZFFFIIIIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "resampling",
            "angle",
            "sX",
            "sY",
            "hX",
            "hY",
            "x",
            "y",
            "w",
            "h",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public native renderScaledRotatedImage2(LOpenGL/ITexture;ZFFFIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "resampling",
            "angle",
            "sX",
            "sY",
            "bHotSpot",
            "x",
            "y",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation
.end method

.method public native renderScaledRotatedImageWrapAndFlip(LOpenGL/ITexture;FFFIIIIIIIIIIIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "angle",
            "sX",
            "sY",
            "hX",
            "hY",
            "x",
            "y",
            "w",
            "h",
            "inkEffect",
            "inkEffectParam",
            "offsetX",
            "offsetY",
            "wrap",
            "flipH",
            "flipV",
            "resample",
            "transp"
        }
    .end annotation
.end method

.method public renderSinewave(LOpenGL/ITexture;IIIIFFFIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "x",
            "y",
            "w",
            "h",
            "Zoom",
            "WaveIncrement",
            "Offset",
            "pDir",
            "inkEffect",
            "inkEffectParam"
        }
    .end annotation

    return-void
.end method

.method public resetTransformation()V
    .locals 0

    return-void
.end method

.method protected scissor(IIII)V
    .locals 1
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

    .line 262
    iget-object v0, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v0, p1, p2, p3, p4}, Ljavax/microedition/khronos/opengles/GL11;->glScissor(IIII)V

    return-void
.end method

.method protected scissor(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    const/16 v0, 0xc11

    if-eqz p1, :cond_0

    .line 254
    iget-object p1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    goto :goto_0

    .line 256
    :cond_0
    iget-object p1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDisable(I)V

    :goto_0
    return-void
.end method

.method protected native setBase(II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation
.end method

.method public setEffectShader(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation

    return-void
.end method

.method public native setInkEffect(II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "effect",
            "effectParam"
        }
    .end annotation
.end method

.method public native setLimitX(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation
.end method

.method public native setLimitY(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation
.end method

.method public setSurfaceTextureAtIndex(LOpenGL/ITexture;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "var_name",
            "index"
        }
    .end annotation

    return-void
.end method

.method public setTransformation(FFIIIIF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "scalex",
            "scaley",
            "posx",
            "posy",
            "hotspotx",
            "hotspoty",
            "angle"
        }
    .end annotation

    return-void
.end method

.method public setTransformationMatrix([F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation

    return-void
.end method

.method public updateSurfaceTexture()V
    .locals 0

    return-void
.end method

.method public updateVariable1f(Ljava/lang/String;F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varName",
            "value"
        }
    .end annotation

    return-void
.end method

.method public updateVariable1fbyIndex(IF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value"
        }
    .end annotation

    return-void
.end method

.method public updateVariable1i(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varName",
            "value"
        }
    .end annotation

    return-void
.end method

.method public updateVariable1ibyIndex(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value"
        }
    .end annotation

    return-void
.end method

.method public updateVariable2f(Ljava/lang/String;FF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1"
        }
    .end annotation

    return-void
.end method

.method public updateVariable2fbyIndex(IFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1"
        }
    .end annotation

    return-void
.end method

.method public updateVariable2i(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1"
        }
    .end annotation

    return-void
.end method

.method public updateVariable2ibyIndex(III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1"
        }
    .end annotation

    return-void
.end method

.method public updateVariable3f(Ljava/lang/String;FFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1",
            "value2"
        }
    .end annotation

    return-void
.end method

.method public updateVariable3fbyIndex(IFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1",
            "value2"
        }
    .end annotation

    return-void
.end method

.method public updateVariable3i(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1",
            "value2"
        }
    .end annotation

    return-void
.end method

.method public updateVariable3ibyIndex(IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1",
            "value2"
        }
    .end annotation

    return-void
.end method

.method public updateVariable4f(Ljava/lang/String;FFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1",
            "value2",
            "value3"
        }
    .end annotation

    return-void
.end method

.method public updateVariable4fbyIndex(IFFFF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1",
            "value2",
            "value3"
        }
    .end annotation

    return-void
.end method

.method public updateVariable4i(Ljava/lang/String;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0",
            "value1",
            "value2",
            "value3"
        }
    .end annotation

    return-void
.end method

.method public updateVariable4ibyIndex(IIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0",
            "value1",
            "value2",
            "value3"
        }
    .end annotation

    return-void
.end method

.method public updateVariableMat4f(Ljava/lang/String;[F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varName",
            "value0"
        }
    .end annotation

    return-void
.end method

.method public updateVariableMat4fbyIndex(I[F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "varIndex",
            "value0"
        }
    .end annotation

    return-void
.end method

.method public updateViewport(Z)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "stretchWindowToViewport"
        }
    .end annotation

    .line 102
    iput-boolean p1, p0, LOpenGL/ES1Renderer;->didStretch:Z

    .line 108
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v0, :cond_0

    .line 109
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {v0}, LApplication/CJoystick;->setPositions()V

    .line 111
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 113
    iget-object v1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1700

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    .line 114
    iget-object v1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    .line 116
    iget-object v1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/16 v2, 0x1701

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL11;->glMatrixMode(I)V

    .line 117
    iget-object v1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    invoke-interface {v1}, Ljavax/microedition/khronos/opengles/GL11;->glLoadIdentity()V

    if-eqz p1, :cond_1

    .line 121
    iget-object p1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget v1, v0, LRuntime/MMFRuntime;->viewportX:I

    iget v2, v0, LRuntime/MMFRuntime;->viewportY:I

    iget v3, v0, LRuntime/MMFRuntime;->viewportWidth:I

    iget v0, v0, LRuntime/MMFRuntime;->viewportHeight:I

    invoke-interface {p1, v1, v2, v3, v0}, Ljavax/microedition/khronos/opengles/GL11;->glViewport(IIII)V

    .line 124
    iget-object v4, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v5, 0x0

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->gaCxWin:I

    int-to-float v6, p1

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->gaCyWin:I

    int-to-float v7, p1

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, -0x40800000    # -1.0f

    invoke-interface/range {v4 .. v10}, Ljavax/microedition/khronos/opengles/GL11;->glOrthof(FFFFFF)V

    goto :goto_0

    .line 128
    :cond_1
    iget-object p1, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    iget v1, v0, LRuntime/MMFRuntime;->viewportX:I

    iget v2, v0, LRuntime/MMFRuntime;->viewportY:I

    iget v3, v0, LRuntime/MMFRuntime;->viewportWidth:I

    iget v4, v0, LRuntime/MMFRuntime;->viewportHeight:I

    invoke-interface {p1, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL11;->glViewport(IIII)V

    .line 131
    iget-object v5, p0, LOpenGL/ES1Renderer;->gl:Ljavax/microedition/khronos/opengles/GL11;

    const/4 v6, 0x0

    iget p1, v0, LRuntime/MMFRuntime;->viewportWidth:I

    int-to-float v7, p1

    iget p1, v0, LRuntime/MMFRuntime;->viewportHeight:I

    int-to-float v8, p1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, -0x40800000    # -1.0f

    invoke-interface/range {v5 .. v11}, Ljavax/microedition/khronos/opengles/GL11;->glOrthof(FFFFFF)V

    :goto_0
    return-void
.end method
