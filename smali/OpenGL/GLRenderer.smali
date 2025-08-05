.class public abstract LOpenGL/GLRenderer;
.super Ljava/lang/Object;
.source "GLRenderer.java"


# static fields
.field public static final BOP_ADD:I = 0x9

.field public static final BOP_AND:I = 0x4

.field public static final BOP_ANDNOT:I = 0x8

.field public static final BOP_BLEND:I = 0x1

.field public static final BOP_BLEND_DONTREPLACECOLOR:I = 0xc

.field public static final BOP_BLEND_REPLACETRANSP:I = 0x6

.field public static final BOP_COPY:I = 0x0

.field public static final BOP_DWROP:I = 0x7

.field public static final BOP_EFFECTEX:I = 0xd

.field public static final BOP_INVERT:I = 0x2

.field public static final BOP_MASK:I = 0xfff

.field public static final BOP_MAX:I = 0xf

.field public static final BOP_MONO:I = 0xa

.field public static final BOP_OR:I = 0x5

.field public static final BOP_RGBAFILTER:I = 0x1000

.field public static final BOP_SUB:I = 0xb

.field public static final BOP_TEXT:I = 0xe

.field public static final BOP_XOR:I = 0x3

.field public static final EFFECTFLAG_ANTIALIAS:I = 0x20000000

.field public static final EFFECTFLAG_TRANSPARENT:I = 0x10000000

.field public static final EFFECT_MASK:I = 0xffff

.field public static inst:LOpenGL/GLRenderer;

.field public static limitX:I

.field public static limitY:I


# instance fields
.field bases:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field

.field clips:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field

.field public debugWriter:LRuntime/Log;

.field public glVersion:Ljava/lang/String;

.field public gpu:Ljava/lang/String;

.field public gpuVendor:Ljava/lang/String;

.field private ptr:J

.field protected textures:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LOpenGL/ITexture;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    .line 68
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LOpenGL/GLRenderer;->textures:Ljava/util/Set;

    .line 69
    new-instance v0, LRuntime/Log;

    invoke-direct {v0}, LRuntime/Log;-><init>()V

    iput-object v0, p0, LOpenGL/GLRenderer;->debugWriter:LRuntime/Log;

    return-void
.end method


# virtual methods
.method public abstract addShaderFromFile(Ljava/lang/String;[Ljava/lang/String;ZZ)I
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

.method public abstract addShaderFromString(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ZZ)I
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

.method public abstract beginWholeScreenDraw()V
.end method

.method public abstract clear(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation
.end method

.method public abstract destroy()V
.end method

.method public abstract drawBitmap(IIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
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
            "config"
        }
    .end annotation
.end method

.method public drawJoystick()V
    .locals 2

    .line 104
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    if-eqz v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->appRunningState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 107
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->joystick:LApplication/CJoystick;

    invoke-virtual {v0}, LApplication/CJoystick;->draw()V

    :cond_0
    return-void
.end method

.method public abstract endWholeScreenDraw()V
.end method

.method public abstract fillZone(IIIII)V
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
.end method

.method public abstract fillZone(IIIIIII)V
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

.method protected abstract getBaseX()I
.end method

.method protected abstract getBaseY()I
.end method

.method public popBase()V
    .locals 4

    .line 200
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 202
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {p0, v1, v1}, LOpenGL/GLRenderer;->setBase(II)V

    goto :goto_0

    .line 208
    :cond_0
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 209
    aget v1, v0, v1

    aget v0, v0, v2

    invoke-virtual {p0, v1, v0}, LOpenGL/GLRenderer;->setBase(II)V

    :goto_0
    return-void
.end method

.method public popClip()V
    .locals 5

    .line 142
    iget-object v0, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 144
    iget-object v0, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {p0, v1}, LOpenGL/GLRenderer;->scissor(Z)V

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 151
    aget v1, v0, v1

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v3, v0, v3

    const/4 v4, 0x3

    aget v0, v0, v4

    invoke-virtual {p0, v1, v2, v3, v0}, LOpenGL/GLRenderer;->scissor(IIII)V

    :goto_0
    return-void
.end method

.method public popClipAndBase()V
    .locals 4

    .line 172
    invoke-virtual {p0}, LOpenGL/GLRenderer;->popClip()V

    .line 174
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 176
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {p0, v1, v1}, LOpenGL/GLRenderer;->setBase(II)V

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 183
    aget v1, v0, v1

    aget v0, v0, v2

    invoke-virtual {p0, v1, v0}, LOpenGL/GLRenderer;->setBase(II)V

    :goto_0
    return-void
.end method

.method public pushBase(IIII)V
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

    .line 189
    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseX()I

    move-result p3

    add-int/2addr p1, p3

    .line 190
    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseY()I

    move-result p3

    add-int/2addr p2, p3

    const/4 p3, 0x2

    new-array p3, p3, [I

    const/4 p4, 0x0

    aput p1, p3, p4

    const/4 p4, 0x1

    aput p2, p3, p4

    .line 193
    iget-object p4, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-virtual {p0, p1, p2}, LOpenGL/GLRenderer;->setBase(II)V

    return-void
.end method

.method public pushClip(IIII)V
    .locals 3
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

    int-to-float p1, p1

    .line 120
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    int-to-float p2, p2

    .line 121
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    int-to-float p3, p3

    .line 125
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleX:F

    mul-float p3, p3, v0

    float-to-int p3, p3

    int-to-float p4, p4

    .line 126
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p4, p4, v0

    float-to-int p4, p4

    .line 128
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportX:I

    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseX()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr p1, v0

    .line 129
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->viewportY:I

    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseY()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr p2, v0

    .line 131
    iget-object v0, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0, v1}, LOpenGL/GLRenderer;->scissor(Z)V

    :cond_0
    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v2, 0x0

    aput p1, v0, v2

    .line 134
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p1, p1, LRuntime/MMFRuntime;->currentHeight:I

    sub-int/2addr p1, p2

    sub-int/2addr p1, p4

    aput p1, v0, v1

    const/4 p1, 0x2

    aput p3, v0, p1

    const/4 p2, 0x3

    aput p4, v0, p2

    .line 135
    iget-object p3, p0, LOpenGL/GLRenderer;->clips:Ljava/util/ArrayList;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    aget p3, v0, v2

    aget p4, v0, v1

    aget p1, v0, p1

    aget p2, v0, p2

    invoke-virtual {p0, p3, p4, p1, p2}, LOpenGL/GLRenderer;->scissor(IIII)V

    return-void
.end method

.method public pushClipAndBase(IIII)V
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

    .line 159
    invoke-virtual {p0, p1, p2, p3, p4}, LOpenGL/GLRenderer;->pushClip(IIII)V

    .line 161
    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseX()I

    move-result p3

    add-int/2addr p1, p3

    .line 162
    invoke-virtual {p0}, LOpenGL/GLRenderer;->getBaseY()I

    move-result p3

    add-int/2addr p2, p3

    const/4 p3, 0x2

    new-array p3, p3, [I

    const/4 p4, 0x0

    aput p1, p3, p4

    const/4 p4, 0x1

    aput p2, p3, p4

    .line 165
    iget-object p4, p0, LOpenGL/GLRenderer;->bases:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    invoke-virtual {p0, p1, p2}, LOpenGL/GLRenderer;->setBase(II)V

    return-void
.end method

.method public abstract readFramePixels([IIIIILandroid/graphics/Bitmap$Config;)Z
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
.end method

.method public abstract readFrameToTexture(LOpenGL/ITexture;IIII)V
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
.end method

.method public abstract readScreenToTexture(LOpenGL/ITexture;IIII)V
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

.method public abstract removeEffectShader()V
.end method

.method public abstract removeShader(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation
.end method

.method public abstract renderBlit(LOpenGL/ITexture;IIIIII)V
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
.end method

.method public abstract renderBlitFull(LOpenGL/ITexture;Z)V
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
.end method

.method public abstract renderFlush()V
.end method

.method public abstract renderGradient(IIIIIIZII)V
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

.method public abstract renderGradientEllipse(IIIIIIZII)V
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

.method public abstract renderImage(LOpenGL/ITexture;ZIIIIII)V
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

.method public abstract renderLine(IIIIII)V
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

.method public abstract renderPattern(LOpenGL/ITexture;IIIIII)V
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

.method public abstract renderPatternEllipse(LOpenGL/ITexture;IIIIII)V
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

.method public abstract renderPerspective(LOpenGL/ITexture;IIIIFFIII)V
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

.method public abstract renderPoint(LOpenGL/ITexture;IIII)V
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

.method public abstract renderRect(IIIIII)V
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

.method public abstract renderScaledRotatedImage(LOpenGL/ITexture;ZFFFIIIIIIII)V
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

.method public abstract renderScaledRotatedImage2(LOpenGL/ITexture;ZFFFIIIII)V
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

.method public abstract renderScaledRotatedImageWrapAndFlip(LOpenGL/ITexture;FFFIIIIIIIIIIIIIII)V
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

.method public abstract renderSinewave(LOpenGL/ITexture;IIIIFFFIII)V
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

.method public abstract resetTransformation()V
.end method

.method protected abstract scissor(IIII)V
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

.method protected abstract scissor(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation
.end method

.method protected abstract setBase(II)V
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

.method public abstract setEffectShader(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "shaderIndex"
        }
    .end annotation
.end method

.method public abstract setInkEffect(II)V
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

.method public abstract setLimitX(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation
.end method

.method public abstract setLimitY(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation
.end method

.method public abstract setSurfaceTextureAtIndex(LOpenGL/ITexture;Ljava/lang/String;I)V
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

.method public abstract setTransformation(FFIIIIF)V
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

.method public abstract setTransformationMatrix([F)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation
.end method

.method public abstract updateSurfaceTexture()V
.end method

.method public abstract updateVariable1f(Ljava/lang/String;F)V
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

.method public abstract updateVariable1fbyIndex(IF)V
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

.method public abstract updateVariable1i(Ljava/lang/String;I)V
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

.method public abstract updateVariable1ibyIndex(II)V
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

.method public abstract updateVariable2f(Ljava/lang/String;FF)V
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

.method public abstract updateVariable2fbyIndex(IFF)V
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

.method public abstract updateVariable2i(Ljava/lang/String;II)V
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

.method public abstract updateVariable2ibyIndex(III)V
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

.method public abstract updateVariable3f(Ljava/lang/String;FFF)V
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

.method public abstract updateVariable3fbyIndex(IFFF)V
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

.method public abstract updateVariable3i(Ljava/lang/String;III)V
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

.method public abstract updateVariable3ibyIndex(IIII)V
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

.method public abstract updateVariable4f(Ljava/lang/String;FFFF)V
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

.method public abstract updateVariable4fbyIndex(IFFFF)V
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

.method public abstract updateVariable4i(Ljava/lang/String;IIII)V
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

.method public abstract updateVariable4ibyIndex(IIIII)V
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

.method public abstract updateVariableMat4f(Ljava/lang/String;[F)V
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

.method public abstract updateVariableMat4fbyIndex(I[F)V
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

.method public abstract updateViewport(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "stretchWindowToViewport"
        }
    .end annotation
.end method
