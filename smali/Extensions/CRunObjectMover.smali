.class public LExtensions/CRunObjectMover;
.super LExtensions/CRunExtension;
.source "CRunObjectMover.java"


# instance fields
.field enabled:S

.field previousX:I

.field previousY:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    return-void
.end method


# virtual methods
.method actDisable(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const/4 p1, 0x0

    .line 244
    iput-short p1, p0, LExtensions/CRunObjectMover;->enabled:S

    return-void
.end method

.method actEnable(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    const/4 p1, 0x1

    .line 239
    iput-short p1, p0, LExtensions/CRunObjectMover;->enabled:S

    return-void
.end method

.method actSetHeight(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 258
    iget-object v0, p0, LExtensions/CRunObjectMover;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-lez p1, :cond_0

    .line 261
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoImgHeight:I

    :cond_0
    return-void
.end method

.method actSetWidth(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 249
    iget-object v0, p0, LExtensions/CRunObjectMover;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-lez p1, :cond_0

    .line 252
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoImgWidth:I

    :cond_0
    return-void
.end method

.method public action(ILActions/CActExtension;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    invoke-virtual {p0, p2}, LExtensions/CRunObjectMover;->actDisable(LActions/CActExtension;)V

    goto :goto_0

    .line 229
    :cond_1
    invoke-virtual {p0, p2}, LExtensions/CRunObjectMover;->actEnable(LActions/CActExtension;)V

    goto :goto_0

    .line 226
    :cond_2
    invoke-virtual {p0, p2}, LExtensions/CRunObjectMover;->actSetHeight(LActions/CActExtension;)V

    goto :goto_0

    .line 223
    :cond_3
    invoke-virtual {p0, p2}, LExtensions/CRunObjectMover;->actSetWidth(LActions/CActExtension;)V

    :goto_0
    return-void
.end method

.method cndEnabled(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 212
    iget-short p1, p0, LExtensions/CRunObjectMover;->enabled:S

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 205
    :cond_0
    invoke-virtual {p0, p2}, LExtensions/CRunObjectMover;->cndEnabled(LConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public continueRunObject()V
    .locals 0

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 58
    iget-object p2, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result p3

    iput p3, p2, LObjects/CExtension;->hoImgWidth:I

    .line 59
    iget-object p2, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result p3

    iput p3, p2, LObjects/CExtension;->hoImgHeight:I

    .line 60
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p1

    iput-short p1, p0, LExtensions/CRunObjectMover;->enabled:S

    .line 61
    iget-object p1, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoX:I

    iput p1, p0, LExtensions/CRunObjectMover;->previousX:I

    .line 62
    iget-object p1, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoY:I

    iput p1, p0, LExtensions/CRunObjectMover;->previousY:I

    const/4 p1, 0x0

    return p1
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    return-void
.end method

.method public displayRunObject(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "c",
            "p"
        }
    .end annotation

    return-void
.end method

.method expGetHeight()LExpressions/CValue;
    .locals 2

    .line 287
    new-instance v0, LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    return-object v0
.end method

.method expGetWidth()LExpressions/CValue;
    .locals 2

    .line 282
    new-instance v0, LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgWidth:I

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    return-object v0
.end method

.method public expression(I)LExpressions/CValue;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 275
    :cond_0
    invoke-virtual {p0}, LExtensions/CRunObjectMover;->expGetHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 273
    :cond_1
    invoke-virtual {p0}, LExtensions/CRunObjectMover;->expGetWidth()LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getRunObjectCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRunObjectSurface()Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRunObjectTextColor()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getZoneInfos()V
    .locals 0

    return-void
.end method

.method public handleRunObject()I
    .locals 13

    .line 75
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    iget v1, p0, LExtensions/CRunObjectMover;->previousX:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoY:I

    iget v1, p0, LExtensions/CRunObjectMover;->previousY:I

    if-eq v0, v1, :cond_4

    .line 77
    :cond_0
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    iget v1, p0, LExtensions/CRunObjectMover;->previousX:I

    sub-int/2addr v0, v1

    .line 78
    iget-object v1, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoY:I

    iget v3, p0, LExtensions/CRunObjectMover;->previousY:I

    sub-int/2addr v1, v3

    .line 79
    iget-short v4, p0, LExtensions/CRunObjectMover;->enabled:S

    if-eqz v4, :cond_3

    .line 82
    iget v4, p0, LExtensions/CRunObjectMover;->previousX:I

    .line 84
    iget-object v5, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v5, v5, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr v5, v4

    .line 85
    iget v6, p0, LExtensions/CRunObjectMover;->previousY:I

    iget-object v7, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v7, v7, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr v6, v7

    .line 86
    iget-object v7, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget-object v7, v7, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 88
    :goto_0
    iget v10, v7, LRunLoop/CRun;->rhNObjects:I

    if-ge v8, v10, :cond_3

    .line 90
    :goto_1
    iget-object v10, v7, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v10, v10, v9

    if-nez v10, :cond_1

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 94
    :cond_1
    iget-object v10, v7, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    aget-object v10, v10, v9

    add-int/lit8 v9, v9, 0x1

    .line 96
    iget-object v11, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    if-eq v10, v11, :cond_2

    .line 98
    iget v11, v10, LObjects/CObject;->hoX:I

    if-lt v11, v4, :cond_2

    iget v11, v10, LObjects/CObject;->hoX:I

    iget v12, v10, LObjects/CObject;->hoImgWidth:I

    add-int/2addr v11, v12

    if-ge v11, v5, :cond_2

    .line 100
    iget v11, v10, LObjects/CObject;->hoY:I

    if-lt v11, v3, :cond_2

    iget v11, v10, LObjects/CObject;->hoY:I

    iget v12, v10, LObjects/CObject;->hoImgHeight:I

    add-int/2addr v11, v12

    if-ge v11, v6, :cond_2

    .line 102
    iget v11, v10, LObjects/CObject;->hoX:I

    add-int/2addr v11, v0

    iget v12, v10, LObjects/CObject;->hoY:I

    add-int/2addr v12, v1

    invoke-virtual {p0, v10, v11, v12}, LExtensions/CRunObjectMover;->setPosition(LObjects/CObject;II)V

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 108
    :cond_3
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    iput v0, p0, LExtensions/CRunObjectMover;->previousX:I

    .line 109
    iget-object v0, p0, LExtensions/CRunObjectMover;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoY:I

    iput v0, p0, LExtensions/CRunObjectMover;->previousY:I

    :cond_4
    return v2
.end method

.method public killBackground()V
    .locals 0

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method public restoreBackground(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "c",
            "p"
        }
    .end annotation

    return-void
.end method

.method public saveBackground(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "img"
        }
    .end annotation

    return-void
.end method

.method setPosition(LObjects/CObject;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pHo",
            "x",
            "y"
        }
    .end annotation

    .line 116
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object v0, v0, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {v0, p2}, LMovements/CMove;->setXPosition(I)V

    .line 119
    iget-object p1, p1, LObjects/CObject;->rom:LMovements/CRMvt;

    iget-object p1, p1, LMovements/CRMvt;->rmMovement:LMovements/CMove;

    invoke-virtual {p1, p3}, LMovements/CMove;->setYPosition(I)V

    goto :goto_0

    .line 123
    :cond_0
    iput p2, p1, LObjects/CObject;->hoX:I

    .line 124
    iput p3, p1, LObjects/CObject;->hoY:I

    .line 125
    iget-object p2, p1, LObjects/CObject;->roc:LObjects/CRCom;

    if-eqz p2, :cond_1

    .line 127
    iget-object p2, p1, LObjects/CObject;->roc:LObjects/CRCom;

    const/4 p3, 0x1

    iput-boolean p3, p2, LObjects/CRCom;->rcChanged:Z

    .line 128
    iget-object p1, p1, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean p3, p1, LObjects/CRCom;->rcCheckCollides:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "fi",
            "rc"
        }
    .end annotation

    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    return-void
.end method
