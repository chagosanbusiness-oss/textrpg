.class public LObjects/CEffectEx;
.super Ljava/lang/Object;
.source "CEffectEx.java"


# static fields
.field public static final EFFECTPARAM_FLOAT:I = 0x1

.field public static final EFFECTPARAM_INT:I = 0x0

.field public static final EFFECTPARAM_INTFLOAT4:I = 0x2

.field public static final EFFECTPARAM_SURFACE:I = 0x3


# instance fields
.field app:LApplication/CRunApp;

.field blendColor:I

.field eParams:[LBanks/CEffectParam;

.field fragData:Ljava/lang/String;

.field handle:I

.field hasExtras:Z

.field indexShader:I

.field nParams:I

.field name:Ljava/lang/String;

.field vertexData:Ljava/lang/String;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ap"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    const/4 p1, -0x1

    .line 40
    iput p1, p0, LObjects/CEffectEx;->indexShader:I

    .line 41
    iput p1, p0, LObjects/CEffectEx;->blendColor:I

    const/4 p1, 0x0

    .line 42
    iput p1, p0, LObjects/CEffectEx;->nParams:I

    .line 43
    iput-boolean p1, p0, LObjects/CEffectEx;->hasExtras:Z

    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, LObjects/CEffectEx;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 3

    .line 49
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 51
    :goto_0
    iget v1, p0, LObjects/CEffectEx;->nParams:I

    if-ge v0, v1, :cond_0

    .line 53
    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v1, v1, v0

    iget-object v2, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    invoke-virtual {v1, v2}, LBanks/CEffectParam;->destroy(LApplication/CRunApp;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    :cond_0
    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 58
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v1, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v0, v1}, LOpenGL/GLRenderer;->removeShader(I)V

    :cond_1
    return-void
.end method

.method public destroyShader()Z
    .locals 3

    .line 164
    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 166
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v2, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v0, v2}, LOpenGL/GLRenderer;->removeShader(I)V

    .line 167
    iput v1, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getIndexShader()I
    .locals 1

    .line 190
    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, LObjects/CEffectEx;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getParamFloat(I)F
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "paramIdx"
        }
    .end annotation

    .line 245
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 247
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 249
    aget-object p1, v0, p1

    iget p1, p1, LBanks/CEffectParam;->fValue:F

    return p1

    :cond_0
    const/high16 p1, -0x40800000    # -1.0f

    return p1
.end method

.method public getParamIndex(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    const/4 v0, 0x0

    .line 208
    :goto_0
    iget v1, p0, LObjects/CEffectEx;->nParams:I

    if-ge v0, v1, :cond_1

    .line 210
    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v1, v1, v0

    iget-object v1, v1, LBanks/CEffectParam;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method public getParamInt(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "paramIdx"
        }
    .end annotation

    .line 233
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 235
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 237
    aget-object p1, v0, p1

    iget p1, p1, LBanks/CEffectParam;->nValue:I

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public getParamName(I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "paramIdx"
        }
    .end annotation

    .line 221
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 223
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 225
    aget-object p1, v0, p1

    iget-object p1, p1, LBanks/CEffectParam;->name:Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getParamType(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "paramIdx"
        }
    .end annotation

    .line 195
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 197
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 199
    aget-object p1, v0, p1

    iget p1, p1, LBanks/CEffectParam;->nValueType:I

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public getRGBA()I
    .locals 1

    .line 180
    iget v0, p0, LObjects/CEffectEx;->blendColor:I

    return v0
.end method

.method public initialize(II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "rgba"
        }
    .end annotation

    .line 65
    iget-object v0, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    invoke-virtual {v0, p1}, LBanks/CEffectBank;->getEffectFromIndex(I)LBanks/CEffect;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    iput p1, p0, LObjects/CEffectEx;->handle:I

    .line 68
    iput p2, p0, LObjects/CEffectEx;->blendColor:I

    .line 70
    iget-object p1, v0, LBanks/CEffect;->name:Ljava/lang/String;

    iput-object p1, p0, LObjects/CEffectEx;->name:Ljava/lang/String;

    .line 71
    iget p1, v0, LBanks/CEffect;->nParams:I

    iput p1, p0, LObjects/CEffectEx;->nParams:I

    .line 72
    iget-object p1, v0, LBanks/CEffect;->vertexData:Ljava/lang/String;

    iput-object p1, p0, LObjects/CEffectEx;->vertexData:Ljava/lang/String;

    .line 73
    iget-object p1, v0, LBanks/CEffect;->fragData:Ljava/lang/String;

    iput-object p1, p0, LObjects/CEffectEx;->fragData:Ljava/lang/String;

    .line 74
    invoke-virtual {v0}, LBanks/CEffect;->copyParams()[LBanks/CEffectParam;

    move-result-object p1

    iput-object p1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    .line 76
    invoke-virtual {p0}, LObjects/CEffectEx;->initializeShader()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public initialize(Ljava/lang/String;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "effectName",
            "rgba"
        }
    .end annotation

    .line 83
    iget-object v0, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->effectBank:LBanks/CEffectBank;

    invoke-virtual {v0, p1}, LBanks/CEffectBank;->getEffectByName(Ljava/lang/String;)LBanks/CEffect;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 85
    iget v0, p1, LBanks/CEffect;->handle:I

    iput v0, p0, LObjects/CEffectEx;->handle:I

    .line 86
    iput p2, p0, LObjects/CEffectEx;->blendColor:I

    .line 88
    iget-object p2, p1, LBanks/CEffect;->name:Ljava/lang/String;

    iput-object p2, p0, LObjects/CEffectEx;->name:Ljava/lang/String;

    .line 89
    iget p2, p1, LBanks/CEffect;->nParams:I

    iput p2, p0, LObjects/CEffectEx;->nParams:I

    .line 90
    iget-object p2, p1, LBanks/CEffect;->vertexData:Ljava/lang/String;

    iput-object p2, p0, LObjects/CEffectEx;->vertexData:Ljava/lang/String;

    .line 91
    iget-object p2, p1, LBanks/CEffect;->fragData:Ljava/lang/String;

    iput-object p2, p0, LObjects/CEffectEx;->fragData:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, LBanks/CEffect;->copyParams()[LBanks/CEffectParam;

    move-result-object p1

    iput-object p1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    .line 94
    invoke-virtual {p0}, LObjects/CEffectEx;->initializeShader()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public initializeShader()Z
    .locals 8

    .line 102
    iget v0, p0, LObjects/CEffectEx;->nParams:I

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 103
    :goto_0
    iget v2, p0, LObjects/CEffectEx;->nParams:I

    if-ge v1, v2, :cond_0

    .line 105
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CEffectParam;->name:Ljava/lang/String;

    .line 106
    aput-object v2, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 109
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shader name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LObjects/CEffectEx;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MMFRuntime"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget v1, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v7, -0x1

    if-eq v1, v7, :cond_1

    .line 112
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v2, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v1, v2}, LOpenGL/GLRenderer;->removeShader(I)V

    .line 113
    :cond_1
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v2, p0, LObjects/CEffectEx;->vertexData:Ljava/lang/String;

    iget-object v3, p0, LObjects/CEffectEx;->fragData:Ljava/lang/String;

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, LOpenGL/GLRenderer;->addShaderFromString(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ZZ)I

    move-result v1

    iput v1, p0, LObjects/CEffectEx;->indexShader:I

    if-eq v1, v7, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public refreshParamSurface()Z
    .locals 6

    .line 424
    iget v0, p0, LObjects/CEffectEx;->nParams:I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, LObjects/CEffectEx;->hasExtras:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 426
    :cond_0
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_3

    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3

    .line 428
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v3, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v0, v3}, LOpenGL/GLRenderer;->setEffectShader(I)V

    const/4 v0, 0x0

    .line 431
    :goto_0
    iget v3, p0, LObjects/CEffectEx;->nParams:I

    if-ge v1, v3, :cond_2

    .line 432
    iget-object v3, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v3, v3, v1

    iget v3, v3, LBanks/CEffectParam;->nValueType:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    .line 434
    iget-object v3, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v3, v3, v1

    iget-short v3, v3, LBanks/CEffectParam;->img_handle:S

    if-eq v3, v2, :cond_1

    .line 435
    iget-object v3, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v4, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v4, v4, v1

    iget-short v4, v4, LBanks/CEffectParam;->img_handle:S

    invoke-virtual {v3, v4}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 437
    sget-object v4, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v5, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v1

    iget-object v5, v5, LBanks/CEffectParam;->name:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v4, v3, v5, v0}, LOpenGL/GLRenderer;->setSurfaceTextureAtIndex(LOpenGL/ITexture;Ljava/lang/String;I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 443
    :cond_2
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v0}, LOpenGL/GLRenderer;->removeEffectShader()V

    const/4 v0, 0x1

    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public removeShader()Z
    .locals 2

    .line 152
    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 154
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v1, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v0, v1}, LOpenGL/GLRenderer;->removeShader(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setEffectData([I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "values"
        }
    .end annotation

    .line 122
    array-length v0, p1

    iget v1, p0, LObjects/CEffectEx;->nParams:I

    if-ne v0, v1, :cond_5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 124
    :goto_0
    iget v2, p0, LObjects/CEffectEx;->nParams:I

    if-ge v1, v2, :cond_4

    .line 126
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    iget v2, v2, LBanks/CEffectParam;->nValueType:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v4, 0x3

    if-eq v2, v4, :cond_0

    .line 140
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    aget v3, p1, v1

    iput v3, v2, LBanks/CEffectParam;->nValue:I

    goto :goto_2

    .line 129
    :cond_0
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    iget-object v4, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v4, v4, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    aget v5, p1, v1

    int-to-short v5, v5

    invoke-virtual {v4, v5}, LBanks/CImageBank;->enumerate(S)S

    move-result v4

    iput-short v4, v2, LBanks/CEffectParam;->img_handle:S

    .line 130
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    iget-short v2, v2, LBanks/CEffectParam;->img_handle:S

    const/4 v4, -0x1

    if-eq v2, v4, :cond_3

    .line 132
    iget-boolean v2, p0, LObjects/CEffectEx;->hasExtras:Z

    or-int/2addr v2, v3

    iput-boolean v2, p0, LObjects/CEffectEx;->hasExtras:Z

    .line 133
    iget-object v2, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v4, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v4, v4, v1

    iget-short v4, v4, LBanks/CEffectParam;->img_handle:S

    iget-object v5, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget v5, v5, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v5, v5, 0x1000

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v4, v3}, LBanks/CImageBank;->loadImageByHandle(SZ)V

    goto :goto_2

    .line 137
    :cond_2
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, v1

    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    iput v3, v2, LBanks/CEffectParam;->fValue:F

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 144
    :cond_4
    invoke-virtual {p0}, LObjects/CEffectEx;->updateShader()Z

    :cond_5
    return-void
.end method

.method public setParamFloat(IF)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "paramIdx",
            "value"
        }
    .end annotation

    .line 308
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 310
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 312
    aget-object v0, v0, p1

    iput p2, v0, LBanks/CEffectParam;->fValue:F

    .line 313
    iget p2, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 315
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {p2, v0}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 316
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, v1, p1

    iget p1, p1, LBanks/CEffectParam;->fValue:F

    invoke-virtual {p2, v0, p1}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 317
    sget-object p1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {p1}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_0
    return-void
.end method

.method public setParamFloat4(II)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "paramIdx",
            "value"
        }
    .end annotation

    .line 325
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 327
    array-length v1, v0

    if-ge p1, v1, :cond_1

    .line 329
    aget-object v0, v0, p1

    iput p2, v0, LBanks/CEffectParam;->nValue:I

    .line 330
    iget p2, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_1

    iget-object p2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p2, p2, p1

    iget p2, p2, LBanks/CEffectParam;->nValueType:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    const/4 p2, 0x4

    new-array v1, p2, [F

    .line 334
    iget-object v2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v2, v2, p1

    iget v2, v2, LBanks/CEffectParam;->nValue:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p2, :cond_0

    and-int/lit16 v5, v2, 0xff

    int-to-float v5, v5

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v5, v6

    .line 337
    aput v5, v1, v4

    shr-int/lit8 v2, v2, 0x8

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 340
    :cond_0
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v2, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {p2, v2}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 341
    sget-object v4, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object p2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, p2, p1

    iget-object v5, p1, LBanks/CEffectParam;->name:Ljava/lang/String;

    aget v6, v1, v3

    const/4 p1, 0x1

    aget v7, v1, p1

    aget v8, v1, v0

    const/4 p1, 0x3

    aget v9, v1, p1

    invoke-virtual/range {v4 .. v9}, LOpenGL/GLRenderer;->updateVariable4f(Ljava/lang/String;FFFF)V

    .line 342
    sget-object p1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {p1}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_1
    return-void
.end method

.method public setParamInt(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "paramIdx",
            "value"
        }
    .end annotation

    .line 291
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 293
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 295
    aget-object v0, v0, p1

    iput p2, v0, LBanks/CEffectParam;->nValue:I

    .line 296
    iget p2, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 298
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {p2, v0}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 299
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, v1, p1

    iget p1, p1, LBanks/CEffectParam;->nValue:I

    invoke-virtual {p2, v0, p1}, LOpenGL/GLRenderer;->updateVariable1i(Ljava/lang/String;I)V

    .line 300
    sget-object p1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {p1}, LOpenGL/GLRenderer;->removeEffectShader()V

    :cond_0
    return-void
.end method

.method public setParamValue(ILExpressions/CValue;)Z
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "value"
        }
    .end annotation

    .line 257
    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3

    if-ltz p1, :cond_3

    iget v0, p0, LObjects/CEffectEx;->nParams:I

    if-ge p1, v0, :cond_3

    .line 258
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v2, p0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v0, v2}, LOpenGL/GLRenderer;->setEffectShader(I)V

    .line 260
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget v0, v0, LBanks/CEffectParam;->nValueType:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    .line 277
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget p2, p2, LExpressions/CValue;->intValue:I

    iput p2, v0, LBanks/CEffectParam;->nValue:I

    .line 278
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, v1, p1

    iget p1, p1, LBanks/CEffectParam;->nValue:I

    invoke-virtual {p2, v0, p1}, LOpenGL/GLRenderer;->updateVariable1i(Ljava/lang/String;I)V

    goto :goto_1

    .line 266
    :cond_0
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget p2, p2, LExpressions/CValue;->intValue:I

    iput p2, v0, LBanks/CEffectParam;->nValue:I

    const/4 p2, 0x4

    new-array v0, p2, [F

    .line 268
    iget-object v4, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v4, v4, p1

    iget v4, v4, LBanks/CEffectParam;->nValue:I

    const/4 v5, 0x0

    :goto_0
    if-ge v5, p2, :cond_1

    and-int/lit16 v6, v4, 0xff

    int-to-float v6, v6

    const/high16 v7, 0x437f0000    # 255.0f

    div-float/2addr v6, v7

    .line 270
    aput v6, v0, v5

    shr-int/lit8 v4, v4, 0x8

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 273
    :cond_1
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object p2, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, p2, p1

    iget-object v7, p1, LBanks/CEffectParam;->name:Ljava/lang/String;

    aget v8, v0, v1

    aget v9, v0, v2

    aget v10, v0, v3

    const/4 p1, 0x3

    aget v11, v0, p1

    invoke-virtual/range {v6 .. v11}, LOpenGL/GLRenderer;->updateVariable4f(Ljava/lang/String;FFFF)V

    goto :goto_1

    .line 262
    :cond_2
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget-wide v3, p2, LExpressions/CValue;->doubleValue:D

    double-to-float p2, v3

    iput p2, v0, LBanks/CEffectParam;->fValue:F

    .line 263
    sget-object p2, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v0, v0, p1

    iget-object v0, v0, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v1, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object p1, v1, p1

    iget p1, p1, LBanks/CEffectParam;->fValue:F

    invoke-virtual {p2, v0, p1}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    .line 282
    :goto_1
    sget-object p1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {p1}, LOpenGL/GLRenderer;->removeEffectShader()V

    return v2

    :cond_3
    return v1
.end method

.method public setRGBA(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 185
    iput p1, p0, LObjects/CEffectEx;->blendColor:I

    return-void
.end method

.method public updateParamTexture()Z
    .locals 7

    .line 401
    iget v0, p0, LObjects/CEffectEx;->nParams:I

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, LObjects/CEffectEx;->hasExtras:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 403
    :cond_0
    iget-object v0, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    if-eqz v0, :cond_4

    iget v0, p0, LObjects/CEffectEx;->indexShader:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_4

    const/4 v0, 0x0

    .line 406
    :goto_0
    iget v3, p0, LObjects/CEffectEx;->nParams:I

    const/4 v4, 0x1

    if-ge v0, v3, :cond_3

    .line 407
    iget-object v3, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v3, v3, v0

    iget v3, v3, LBanks/CEffectParam;->nValueType:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_2

    .line 409
    iget-object v3, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v3, v3, v0

    iget-short v3, v3, LBanks/CEffectParam;->img_handle:S

    if-eq v3, v2, :cond_2

    .line 410
    iget-object v3, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v5, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v0

    iget-short v5, v5, LBanks/CEffectParam;->img_handle:S

    invoke-virtual {v3, v5}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v3

    if-nez v3, :cond_2

    .line 412
    iget-object v3, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v3, v3, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v5, p0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v0

    iget-short v5, v5, LBanks/CEffectParam;->img_handle:S

    iget-object v6, p0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget v6, v6, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v6, v6, 0x1000

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v3, v5, v4}, LBanks/CImageBank;->loadImageByHandle(SZ)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v4

    :cond_4
    :goto_2
    return v1
.end method

.method public updateShader()Z
    .locals 18

    move-object/from16 v0, p0

    .line 350
    iget-object v1, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    iget v1, v0, LObjects/CEffectEx;->indexShader:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_7

    .line 352
    iget v1, v0, LObjects/CEffectEx;->nParams:I

    if-nez v1, :cond_0

    return v2

    .line 355
    :cond_0
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v4, v0, LObjects/CEffectEx;->indexShader:I

    invoke-virtual {v1, v4}, LOpenGL/GLRenderer;->setEffectShader(I)V

    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 358
    :goto_0
    iget v5, v0, LObjects/CEffectEx;->nParams:I

    const/4 v6, 0x1

    if-ge v1, v5, :cond_6

    .line 359
    iget-object v5, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v1

    iget v5, v5, LBanks/CEffectParam;->nValueType:I

    if-eq v5, v6, :cond_4

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eq v5, v8, :cond_2

    if-eq v5, v7, :cond_1

    .line 388
    sget-object v5, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v6, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v6, v6, v1

    iget-object v6, v6, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v7, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v7, v7, v1

    iget v7, v7, LBanks/CEffectParam;->nValue:I

    invoke-virtual {v5, v6, v7}, LOpenGL/GLRenderer;->updateVariable1i(Ljava/lang/String;I)V

    goto :goto_2

    .line 363
    :cond_1
    iget-object v5, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v1

    iget-short v5, v5, LBanks/CEffectParam;->img_handle:S

    if-eq v5, v3, :cond_5

    .line 365
    iget-object v5, v0, LObjects/CEffectEx;->app:LApplication/CRunApp;

    iget-object v5, v5, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v6, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v6, v6, v1

    iget-short v6, v6, LBanks/CEffectParam;->img_handle:S

    invoke-virtual {v5, v6}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object v5

    .line 366
    sget-object v6, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v7, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v7, v7, v1

    iget-object v7, v7, LBanks/CEffectParam;->name:Ljava/lang/String;

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v6, v5, v7, v4}, LOpenGL/GLRenderer;->setSurfaceTextureAtIndex(LOpenGL/ITexture;Ljava/lang/String;I)V

    goto :goto_2

    :cond_2
    const/4 v5, 0x4

    new-array v9, v5, [F

    .line 378
    iget-object v10, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v10, v10, v1

    iget v10, v10, LBanks/CEffectParam;->nValue:I

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v5, :cond_3

    and-int/lit16 v12, v10, 0xff

    int-to-float v12, v12

    const/high16 v13, 0x437f0000    # 255.0f

    div-float/2addr v12, v13

    .line 381
    aput v12, v9, v11

    shr-int/lit8 v10, v10, 0x8

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 384
    :cond_3
    sget-object v12, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v5, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v5, v5, v1

    iget-object v13, v5, LBanks/CEffectParam;->name:Ljava/lang/String;

    aget v14, v9, v2

    aget v15, v9, v6

    aget v16, v9, v8

    aget v17, v9, v7

    invoke-virtual/range {v12 .. v17}, LOpenGL/GLRenderer;->updateVariable4f(Ljava/lang/String;FFFF)V

    goto :goto_2

    .line 372
    :cond_4
    sget-object v5, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget-object v6, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v6, v6, v1

    iget-object v6, v6, LBanks/CEffectParam;->name:Ljava/lang/String;

    iget-object v7, v0, LObjects/CEffectEx;->eParams:[LBanks/CEffectParam;

    aget-object v7, v7, v1

    iget v7, v7, LBanks/CEffectParam;->fValue:F

    invoke-virtual {v5, v6, v7}, LOpenGL/GLRenderer;->updateVariable1f(Ljava/lang/String;F)V

    :cond_5
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 393
    :cond_6
    sget-object v1, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    invoke-virtual {v1}, LOpenGL/GLRenderer;->removeEffectShader()V

    return v6

    :cond_7
    return v2
.end method
