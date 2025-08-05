.class public LOpenGL/ES3Renderer;
.super LOpenGL/GLRenderer;
.source "ES3Renderer.java"


# static fields
.field public static inst:LOpenGL/ES3Renderer;


# instance fields
.field didStretch:Z

.field oldLimitX:I

.field oldLimitY:I

.field private ptr:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, LOpenGL/GLRenderer;-><init>()V

    const-string v0, "ES3Renderer"

    .line 53
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 55
    invoke-direct {p0}, LOpenGL/ES3Renderer;->allocNative()V

    return-void
.end method

.method private native allocNative()V
.end method


# virtual methods
.method public native addShaderFromFile(Ljava/lang/String;[Ljava/lang/String;ZZ)I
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
.end method

.method public native addShaderFromString(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ZZ)I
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
.end method

.method public beginWholeScreenDraw()V
    .locals 12

    .line 83
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 85
    iget v1, v0, LRuntime/MMFRuntime;->currentWidth:I

    iget v2, v0, LRuntime/MMFRuntime;->currentHeight:I

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v2}, LOpenGL/ES3Renderer;->setViewport(IIII)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v4, p0

    .line 86
    invoke-virtual/range {v4 .. v11}, LOpenGL/ES3Renderer;->setTransformation(FFIIIIF)V

    .line 87
    iget v1, v0, LRuntime/MMFRuntime;->currentWidth:I

    iget v2, v0, LRuntime/MMFRuntime;->currentHeight:I

    invoke-virtual {p0, v3, v3, v1, v2}, LOpenGL/ES3Renderer;->setProjectionMatrix(IIII)V

    .line 89
    sget v1, LOpenGL/GLRenderer;->limitX:I

    iput v1, p0, LOpenGL/ES3Renderer;->oldLimitX:I

    .line 90
    iget v1, v0, LRuntime/MMFRuntime;->currentWidth:I

    sput v1, LOpenGL/GLRenderer;->limitX:I

    .line 91
    sget v1, LOpenGL/GLRenderer;->limitX:I

    invoke-virtual {p0, v1}, LOpenGL/ES3Renderer;->setLimitX(I)V

    .line 93
    sget v1, LOpenGL/GLRenderer;->limitY:I

    iput v1, p0, LOpenGL/ES3Renderer;->oldLimitY:I

    .line 94
    iget v0, v0, LRuntime/MMFRuntime;->currentHeight:I

    sput v0, LOpenGL/GLRenderer;->limitY:I

    .line 95
    sget v0, LOpenGL/GLRenderer;->limitY:I

    invoke-virtual {p0, v0}, LOpenGL/ES3Renderer;->setLimitY(I)V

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

.method public native doScissor(IIII)V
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

    .line 425
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    move/from16 v2, p2

    int-to-float v2, v2

    .line 426
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleY:F

    mul-float v2, v2, v3

    add-float/2addr v2, v1

    float-to-int v2, v2

    move/from16 v3, p3

    int-to-float v3, v3

    .line 428
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->scaleX:F

    mul-float v3, v3, v4

    add-float/2addr v3, v1

    float-to-int v3, v3

    move/from16 v4, p4

    int-to-float v4, v4

    .line 429
    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v5, v5, LRuntime/MMFRuntime;->scaleY:F

    mul-float v4, v4, v5

    add-float/2addr v4, v1

    float-to-int v1, v4

    .line 431
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportX:I

    add-int/2addr v0, v4

    .line 432
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr v2, v4

    .line 434
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->currentWidth:I

    .line 435
    sget-object v5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v12, v5, LRuntime/MMFRuntime;->currentHeight:I

    mul-int v5, v4, v12

    mul-int/lit8 v5, v5, 0x4

    .line 439
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 440
    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 441
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 443
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    .line 444
    invoke-static {}, Landroid/opengl/GLES30;->glFinish()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v9, 0x1908

    const/16 v10, 0x1401

    move v7, v4

    move v8, v12

    move-object v11, v13

    .line 445
    invoke-static/range {v5 .. v11}, Landroid/opengl/GLES30;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 446
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v5

    if-eqz v5, :cond_0

    .line 448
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

    .line 449
    :cond_0
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-object/from16 v5, p5

    .line 450
    invoke-static {v4, v12, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 451
    invoke-virtual {v4, v13}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 452
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    .line 453
    invoke-virtual {v10, v5, v6}, Landroid/graphics/Matrix;->preScale(FF)Z

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 454
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x0

    move-object v5, v4

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 456
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    invoke-static {v3, v1, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 457
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v2, v2

    int-to-float v2, v2

    const/4 v6, 0x0

    .line 458
    invoke-virtual {v3, v5, v0, v2, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 459
    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 461
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 463
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1
.end method

.method public endWholeScreenDraw()V
    .locals 1

    .line 101
    iget-boolean v0, p0, LOpenGL/ES3Renderer;->didStretch:Z

    invoke-virtual {p0, v0}, LOpenGL/ES3Renderer;->updateViewport(Z)V

    .line 103
    iget v0, p0, LOpenGL/ES3Renderer;->oldLimitX:I

    sput v0, LOpenGL/GLRenderer;->limitX:I

    .line 104
    iget v0, p0, LOpenGL/ES3Renderer;->oldLimitX:I

    invoke-virtual {p0, v0}, LOpenGL/ES3Renderer;->setLimitX(I)V

    .line 106
    iget v0, p0, LOpenGL/ES3Renderer;->oldLimitY:I

    sput v0, LOpenGL/GLRenderer;->limitY:I

    .line 107
    iget v0, p0, LOpenGL/ES3Renderer;->oldLimitY:I

    invoke-virtual {p0, v0}, LOpenGL/ES3Renderer;->setLimitY(I)V

    return-void
.end method

.method public fillZone(IIIII)V
    .locals 10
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

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p5

    .line 225
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    return-void
.end method

.method public fillZone(IIIIIII)V
    .locals 10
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

    const/4 v7, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p5

    move/from16 v8, p6

    move/from16 v9, p7

    .line 252
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    return-void
.end method

.method protected native getBaseX()I
.end method

.method protected native getBaseY()I
.end method

.method public loadShader(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 408
    :try_start_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 409
    invoke-virtual {v0}, LRuntime/MMFRuntime;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "raw/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 410
    invoke-virtual {v1, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    .line 412
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v0

    new-array v0, v0, [B

    .line 413
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    .line 414
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const-string p1, ""

    return-object p1
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "config"
        }
    .end annotation

    const-string p1, "ES3Renderer/onSurfaceCreated"

    .line 152
    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 154
    sget-object p1, LOpenGL/ES3Renderer;->inst:LOpenGL/ES3Renderer;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 156
    :goto_0
    sput-object p0, LOpenGL/ES3Renderer;->inst:LOpenGL/ES3Renderer;

    .line 158
    invoke-static {}, LRuntime/MMFRuntime;->installCrashReporter()V

    const/16 v0, 0x1f01

    .line 161
    invoke-static {v0}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LOpenGL/ES3Renderer;->gpu:Ljava/lang/String;

    const/16 v0, 0x1f00

    .line 162
    invoke-static {v0}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LOpenGL/ES3Renderer;->gpuVendor:Ljava/lang/String;

    const/16 v0, 0x1f02

    .line 163
    invoke-static {v0}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, LOpenGL/ES3Renderer;->glVersion:Ljava/lang/String;

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GL version: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ES3Renderer : Started - GPU "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LOpenGL/ES3Renderer;->gpu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", vendor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LOpenGL/ES3Renderer;->gpuVendor:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, LOpenGL/ES3Renderer;->gpu:Ljava/lang/String;

    const-string v1, "GPU"

    invoke-static {v1, v0}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget-object v0, p0, LOpenGL/ES3Renderer;->gpuVendor:Ljava/lang/String;

    const-string v1, "GPU Vendor"

    invoke-static {v1, v0}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_1

    .line 174
    iget-object v0, p0, LOpenGL/ES3Renderer;->gpu:Ljava/lang/String;

    const-string v1, "PixelFlinger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 176
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, -0x401

    iput v0, p1, LApplication/CRunApp;->hdr2Options:I

    .line 177
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->mainView:LRuntime/MainView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, LRuntime/MainView;->setVisibility(I)V

    .line 181
    new-instance p1, Landroid/app/AlertDialog$Builder;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    const-string v0, "No GPU detected"

    .line 182
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v0, -0x3

    .line 184
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, LOpenGL/ES3Renderer$1;

    invoke-direct {v2, p0}, LOpenGL/ES3Renderer$1;-><init>(LOpenGL/ES3Renderer;)V

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v1

    const-string v2, "Close"

    invoke-virtual {p1, v0, v2, v1}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/os/Message;)V

    const-string v0, "This application requires a GPU, but none was detected."

    .line 191
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 193
    new-instance v0, LOpenGL/ES3Renderer$2;

    invoke-direct {v0, p0}, LOpenGL/ES3Renderer$2;-><init>(LOpenGL/ES3Renderer;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 200
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 206
    :cond_1
    invoke-virtual {p0}, LOpenGL/ES3Renderer;->setInitialSettings()V

    if-nez p1, :cond_2

    .line 210
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz p1, :cond_2

    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    if-eqz p1, :cond_2

    .line 213
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->reinitDisplay()V

    .line 214
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object p1, p1, LApplication/CRunApp;->run:LRunLoop/CRun;

    invoke-virtual {p1}, LRunLoop/CRun;->resume()V

    .line 218
    :cond_2
    iget-boolean p1, p0, LOpenGL/ES3Renderer;->didStretch:Z

    invoke-virtual {p0, p1}, LOpenGL/ES3Renderer;->updateViewport(Z)V

    .line 219
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->gaFrameRate:I

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->setFrameRate(I)V

    return-void
.end method

.method public readFramePixels([IIIIILandroid/graphics/Bitmap$Config;)Z
    .locals 19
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

    move/from16 v0, p2

    int-to-float v0, v0

    .line 474
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    move/from16 v1, p3

    int-to-float v1, v1

    .line 475
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    move/from16 v2, p4

    int-to-float v2, v2

    .line 477
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleX:F

    mul-float v3, v3, v2

    float-to-int v3, v3

    move/from16 v4, p5

    int-to-float v10, v4

    .line 478
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->scaleY:F

    mul-float v4, v4, v10

    float-to-int v11, v4

    .line 480
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->viewportX:I

    add-int v5, v0, v4

    .line 481
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr v1, v0

    mul-int v0, v3, v11

    mul-int/lit8 v0, v0, 0x4

    .line 485
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 486
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 488
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 490
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v4, v4, LRuntime/MMFRuntime;->currentHeight:I

    sub-int/2addr v4, v1

    sub-int v6, v4, v11

    move-object/from16 v4, p0

    move v7, v3

    move v8, v11

    move-object v9, v0

    invoke-virtual/range {v4 .. v9}, LOpenGL/ES3Renderer;->readScreenPixels(IIIILjava/nio/ByteBuffer;)V

    .line 492
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-object/from16 v1, p6

    .line 494
    invoke-static {v3, v11, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 495
    invoke-virtual {v1, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 500
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 501
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    const/high16 v3, -0x40800000    # -1.0f

    mul-float v10, v10, v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v10, v3

    invoke-virtual {v0, v2, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 502
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    const/16 v18, 0x0

    move-object v12, v1

    move-object/from16 v17, v0

    invoke-static/range {v12 .. v18}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez p1, :cond_1

    .line 505
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int v2, v2, v3

    new-array v2, v2, [I

    move-object v3, v2

    goto :goto_0

    :cond_1
    move-object/from16 v3, p1

    :goto_0
    const/4 v4, 0x0

    .line 507
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    move-object v2, v0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 509
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 510
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x1

    return v0
.end method

.method public readFrameToTexture(LOpenGL/ITexture;IIII)V
    .locals 6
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

    int-to-float p2, p2

    .line 519
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    int-to-float p3, p3

    .line 520
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p3, p3, v0

    float-to-int p3, p3

    int-to-float p4, p4

    .line 522
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p4, p4, v0

    float-to-int v4, p4

    int-to-float p4, p5

    .line 523
    sget-object p5, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p5, p5, LRuntime/MMFRuntime;->scaleY:F

    mul-float p4, p4, p5

    float-to-int v5, p4

    .line 525
    sget-object p4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p4, p4, LRuntime/MMFRuntime;->viewportX:I

    add-int v2, p2, p4

    .line 526
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p2, LRuntime/MMFRuntime;->viewportY:I

    add-int/2addr p3, p2

    .line 528
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p2, p2, LRuntime/MMFRuntime;->currentHeight:I

    sub-int/2addr p2, p3

    sub-int v3, p2, v5

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, LOpenGL/ES3Renderer;->readScreenToTexture(LOpenGL/ITexture;IIII)V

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

.method public native readScreenToTexture(LOpenGL/ITexture;IIII)V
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
.end method

.method public native removeEffectShader()V
.end method

.method public native removeShader(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation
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
            "resampling"
        }
    .end annotation

    .line 538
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

    invoke-virtual/range {v0 .. v8}, LOpenGL/ES3Renderer;->renderImage(LOpenGL/ITexture;ZIIIIII)V

    return-void
.end method

.method public renderFlush()V
    .locals 0

    .line 533
    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V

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

.method public native renderGradientEllipse(IIIIIIZII)V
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

.method public native renderPatternEllipse(LOpenGL/ITexture;IIIIII)V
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

.method public native renderPerspective(LOpenGL/ITexture;IIIIFFIII)V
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

.method public renderRect(IIIIII)V
    .locals 11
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

    sub-int v10, p3, p6

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, v10

    move/from16 v4, p6

    move/from16 v5, p5

    move/from16 v6, p5

    .line 298
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    sub-int v4, p4, p6

    move/from16 v3, p6

    .line 299
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    add-int v0, p2, p4

    sub-int v2, v0, p6

    move-object v0, p0

    move v3, v10

    move/from16 v4, p6

    .line 300
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    add-int v0, p1, p3

    sub-int v1, v0, p6

    move-object v0, p0

    move v2, p2

    move/from16 v3, p6

    move v4, p4

    .line 301
    invoke-virtual/range {v0 .. v9}, LOpenGL/ES3Renderer;->renderGradient(IIIIIIZII)V

    return-void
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

.method public native renderSinewave(LOpenGL/ITexture;IIIIFFFIII)V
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
.end method

.method public native resetTransformation()V
.end method

.method protected scissor(IIII)V
    .locals 0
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

    .line 146
    invoke-virtual {p0, p1, p2, p3, p4}, LOpenGL/ES3Renderer;->doScissor(IIII)V

    return-void
.end method

.method protected scissor(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 139
    invoke-virtual {p0, p1}, LOpenGL/ES3Renderer;->setScissor(Z)V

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

.method public native setEffectShader(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation
.end method

.method public native setInitialSettings()V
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

.method public native setProjectionMatrix(IIII)V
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
.end method

.method public native setScissor(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bEnable"
        }
    .end annotation
.end method

.method public native setSurfaceTextureAtIndex(LOpenGL/ITexture;Ljava/lang/String;I)V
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
.end method

.method public native setTransformation(FFIIIIF)V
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
.end method

.method public native setTransformationMatrix([F)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation
.end method

.method public native setViewport(IIII)V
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
.end method

.method public native updateSurfaceTexture()V
.end method

.method public native updateVariable1f(Ljava/lang/String;F)V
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
.end method

.method public native updateVariable1fbyIndex(IF)V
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
.end method

.method public native updateVariable1i(Ljava/lang/String;I)V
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
.end method

.method public native updateVariable1ibyIndex(II)V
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
.end method

.method public native updateVariable2f(Ljava/lang/String;FF)V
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
.end method

.method public native updateVariable2fbyIndex(IFF)V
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
.end method

.method public native updateVariable2i(Ljava/lang/String;II)V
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
.end method

.method public native updateVariable2ibyIndex(III)V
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
.end method

.method public native updateVariable3f(Ljava/lang/String;FFF)V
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
.end method

.method public native updateVariable3fbyIndex(IFFF)V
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
.end method

.method public native updateVariable3i(Ljava/lang/String;III)V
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
.end method

.method public native updateVariable3ibyIndex(IIII)V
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
.end method

.method public native updateVariable4f(Ljava/lang/String;FFFF)V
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
.end method

.method public native updateVariable4fbyIndex(IFFFF)V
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
.end method

.method public native updateVariable4i(Ljava/lang/String;IIII)V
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
.end method

.method public native updateVariable4ibyIndex(IIIII)V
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
.end method

.method public native updateVariableMat4f(Ljava/lang/String;[F)V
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
.end method

.method public native updateVariableMat4fbyIndex(I[F)V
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
.end method

.method public updateViewport(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "stretchWindowToViewport"
        }
    .end annotation

    .line 114
    iput-boolean p1, p0, LOpenGL/ES3Renderer;->didStretch:Z

    .line 120
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v0, :cond_0

    .line 121
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {v0}, LApplication/CJoystick;->setPositions()V

    .line 123
    :cond_0
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->viewportY:I

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->viewportWidth:I

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->viewportHeight:I

    invoke-virtual {p0, v0, v1, v2, v3}, LOpenGL/ES3Renderer;->setViewport(IIII)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 128
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object p1, p1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->gaCxWin:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->gaCyWin:I

    invoke-virtual {p0, v0, v0, p1, v1}, LOpenGL/ES3Renderer;->setProjectionMatrix(IIII)V

    goto :goto_0

    .line 132
    :cond_1
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->viewportWidth:I

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->viewportHeight:I

    invoke-virtual {p0, v0, v0, p1, v1}, LOpenGL/ES3Renderer;->setProjectionMatrix(IIII)V

    :goto_0
    return-void
.end method
