.class public LExtensions/CRunCalcRect;
.super LExtensions/CRunExtension;
.source "CRunCalcRect.java"


# static fields
.field public static final ACT_CalcRect:I = 0x3

.field public static final ACT_SetFont:I = 0x0

.field public static final ACT_SetMaxWidth:I = 0x2

.field public static final ACT_SetText:I = 0x1

.field public static final EXP_GetHeight:I = 0x1

.field public static final EXP_GetWidth:I = 0x0

.field public static final MAX_HEIGHTS:I = 0x28


# instance fields
.field calcHeight:I

.field calcWidth:I

.field private expRet:LExpressions/CValue;

.field fontBold:Z

.field fontHeight:I

.field fontItalic:Z

.field fontName:Ljava/lang/String;

.field fontUnderline:Z

.field heightNormalToLF:[I

.field maxWidth:I

.field text:Ljava/lang/String;

.field textPaint:Landroid/text/TextPaint;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 102
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    const/16 v0, 0x28

    new-array v0, v0, [I

    .line 40
    fill-array-data v0, :array_0

    iput-object v0, p0, LExtensions/CRunCalcRect;->heightNormalToLF:[I

    const-string v0, ""

    .line 89
    iput-object v0, p0, LExtensions/CRunCalcRect;->text:Ljava/lang/String;

    .line 90
    iput-object v0, p0, LExtensions/CRunCalcRect;->fontName:Ljava/lang/String;

    const/16 v0, 0xa

    .line 91
    iput v0, p0, LExtensions/CRunCalcRect;->fontHeight:I

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, LExtensions/CRunCalcRect;->fontBold:Z

    .line 93
    iput-boolean v0, p0, LExtensions/CRunCalcRect;->fontItalic:Z

    .line 94
    iput-boolean v0, p0, LExtensions/CRunCalcRect;->fontUnderline:Z

    const v1, 0x7fffffff

    .line 95
    iput v1, p0, LExtensions/CRunCalcRect;->maxWidth:I

    .line 96
    iput v0, p0, LExtensions/CRunCalcRect;->calcWidth:I

    .line 97
    iput v0, p0, LExtensions/CRunCalcRect;->calcHeight:I

    .line 103
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    iput-object v1, p0, LExtensions/CRunCalcRect;->expRet:LExpressions/CValue;

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x5
        0x7
        0x8
        0x9
        0xb
        0xc
        0xd
        0xf
        0x10
        0x11
        0x13
        0x14
        0x15
        0x17
        0x18
        0x19
        0x1b
        0x1c
        0x1d
        0x1f
        0x20
        0x21
        0x23
        0x24
        0x25
        0x27
        0x28
        0x29
        0x2b
        0x2c
        0x2d
        0x2f
        0x30
        0x31
        0x33
        0x34
    .end array-data
.end method

.method private CalcRect()V
    .locals 9

    .line 186
    new-instance v0, LServices/CFontInfo;

    invoke-direct {v0}, LServices/CFontInfo;-><init>()V

    .line 187
    iget-object v1, p0, LExtensions/CRunCalcRect;->fontName:Ljava/lang/String;

    iput-object v1, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    .line 188
    iget v1, p0, LExtensions/CRunCalcRect;->fontHeight:I

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    .line 189
    iget-boolean v1, p0, LExtensions/CRunCalcRect;->fontItalic:Z

    int-to-byte v1, v1

    iput-byte v1, v0, LServices/CFontInfo;->lfItalic:B

    .line 190
    iget-boolean v1, p0, LExtensions/CRunCalcRect;->fontUnderline:Z

    int-to-byte v1, v1

    iput-byte v1, v0, LServices/CFontInfo;->lfUnderline:B

    .line 192
    iget-object v1, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    if-nez v1, :cond_0

    .line 193
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1}, Landroid/text/TextPaint;-><init>()V

    iput-object v1, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    .line 195
    :cond_0
    iget-object v1, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 196
    iget-object v1, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    iget v0, v0, LServices/CFontInfo;->lfHeight:I

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 197
    iget-object v0, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 199
    iget-boolean v0, p0, LExtensions/CRunCalcRect;->fontUnderline:Z

    if-eqz v0, :cond_1

    .line 200
    iget-object v0, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 202
    :cond_1
    iget v4, p0, LExtensions/CRunCalcRect;->maxWidth:I

    const v0, 0x7fffffff

    const/4 v1, 0x0

    if-eq v4, v0, :cond_4

    .line 204
    iget-object v2, p0, LExtensions/CRunCalcRect;->text:Ljava/lang/String;

    iget-object v3, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    .line 205
    invoke-static {v2}, LServices/CServices;->containsRtlChars(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v1, v0}, LServices/CServices;->textAlignment(IZ)Landroid/text/Layout$Alignment;

    move-result-object v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 204
    invoke-static/range {v2 .. v8}, LServices/CServices;->FSStaticLayout(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)Landroid/text/StaticLayout;

    move-result-object v0

    .line 206
    iput v1, p0, LExtensions/CRunCalcRect;->calcWidth:I

    .line 207
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_3

    .line 209
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v3

    iget v4, p0, LExtensions/CRunCalcRect;->calcWidth:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    .line 210
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, LExtensions/CRunCalcRect;->calcWidth:I

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 213
    :cond_3
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v0

    iput v0, p0, LExtensions/CRunCalcRect;->calcHeight:I

    goto :goto_1

    .line 217
    :cond_4
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 218
    iget-object v2, p0, LExtensions/CRunCalcRect;->textPaint:Landroid/text/TextPaint;

    iget-object v3, p0, LExtensions/CRunCalcRect;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 220
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    iput v1, p0, LExtensions/CRunCalcRect;->calcWidth:I

    .line 221
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v0

    iput v1, p0, LExtensions/CRunCalcRect;->calcHeight:I

    :goto_1
    return-void
.end method

.method private GetHeight()LExpressions/CValue;
    .locals 2

    .line 228
    iget-object v0, p0, LExtensions/CRunCalcRect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunCalcRect;->calcHeight:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 229
    iget-object v0, p0, LExtensions/CRunCalcRect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private GetWidth()LExpressions/CValue;
    .locals 2

    .line 234
    iget-object v0, p0, LExtensions/CRunCalcRect;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunCalcRect;->calcWidth:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 235
    iget-object v0, p0, LExtensions/CRunCalcRect;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private SetFont(Ljava/lang/String;II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "name",
            "height",
            "style"
        }
    .end annotation

    .line 240
    iput-object p1, p0, LExtensions/CRunCalcRect;->fontName:Ljava/lang/String;

    .line 241
    invoke-virtual {p0, p2}, LExtensions/CRunCalcRect;->heightNormalToLF(I)I

    move-result p1

    iput p1, p0, LExtensions/CRunCalcRect;->fontHeight:I

    and-int/lit8 p1, p3, 0x1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 242
    :goto_0
    iput-boolean p1, p0, LExtensions/CRunCalcRect;->fontBold:Z

    and-int/lit8 p1, p3, 0x2

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 243
    :goto_1
    iput-boolean p1, p0, LExtensions/CRunCalcRect;->fontItalic:Z

    const/4 p1, 0x4

    and-int/2addr p3, p1

    if-ne p3, p1, :cond_2

    const/4 p2, 0x1

    .line 244
    :cond_2
    iput-boolean p2, p0, LExtensions/CRunCalcRect;->fontUnderline:Z

    return-void
.end method

.method private SetMaxWidth(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    if-gtz p1, :cond_0

    const p1, 0x7fffffff

    .line 251
    iput p1, p0, LExtensions/CRunCalcRect;->maxWidth:I

    goto :goto_0

    .line 255
    :cond_0
    iput p1, p0, LExtensions/CRunCalcRect;->maxWidth:I

    :goto_0
    return-void
.end method

.method private SetText(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 261
    iput-object p1, p0, LExtensions/CRunCalcRect;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 3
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

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 159
    :cond_0
    invoke-direct {p0}, LExtensions/CRunCalcRect;->CalcRect()V

    goto :goto_0

    .line 155
    :cond_1
    iget-object p1, p0, LExtensions/CRunCalcRect;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    invoke-direct {p0, p1}, LExtensions/CRunCalcRect;->SetMaxWidth(I)V

    goto :goto_0

    .line 151
    :cond_2
    iget-object p1, p0, LExtensions/CRunCalcRect;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunCalcRect;->SetText(Ljava/lang/String;)V

    goto :goto_0

    .line 145
    :cond_3
    iget-object p1, p0, LExtensions/CRunCalcRect;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, LExtensions/CRunCalcRect;->rh:LRunLoop/CRun;

    .line 146
    invoke-virtual {p2, v2, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v1

    iget-object v2, p0, LExtensions/CRunCalcRect;->rh:LRunLoop/CRun;

    .line 147
    invoke-virtual {p2, v2, v0}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    .line 145
    invoke-direct {p0, p1, v1, p2}, LExtensions/CRunCalcRect;->SetFont(Ljava/lang/String;II)V

    :goto_0
    return-void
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

    const/4 p1, 0x0

    return p1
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

    const/4 p1, 0x1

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

    .line 175
    :cond_0
    invoke-direct {p0}, LExtensions/CRunCalcRect;->GetHeight()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 172
    :cond_1
    invoke-direct {p0}, LExtensions/CRunCalcRect;->GetWidth()LExpressions/CValue;

    move-result-object p1

    return-object p1
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public handleRunObject()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method heightNormalToLF(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    const/16 v0, 0x28

    if-ge p1, v0, :cond_0

    .line 268
    iget-object v0, p0, LExtensions/CRunCalcRect;->heightNormalToLF:[I

    aget p1, v0, p1

    return p1

    :cond_0
    mul-int/lit8 p1, p1, 0x60

    .line 271
    div-int/lit8 p1, p1, 0x48

    return p1
.end method
