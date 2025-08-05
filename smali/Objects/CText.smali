.class public LObjects/CText;
.super LObjects/CObject;
.source "CText.java"


# instance fields
.field public deltaY:I

.field public rsBoxCx:I

.field public rsBoxCy:I

.field public rsFlag:S

.field public rsFont:S

.field public rsHidden:B

.field public rsMaxi:I

.field public rsMini:I

.field public rsTextBuffer:Ljava/lang/String;

.field private rsTextChange:Z

.field public rsTextColor:I

.field public textSurface:LOpenGL/CTextSurface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, LObjects/CObject;-><init>()V

    return-void
.end method

.method private calcTextBounds(Ljava/lang/String;)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 352
    :cond_0
    iget-object v1, p0, LObjects/CText;->hoCommon:LOI/CObjectCommon;

    iget-object v1, v1, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v1, LOI/CDefTexts;

    .line 353
    iget-object v2, v1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v2, v2, v0

    iget-short v2, v2, LOI/CDefText;->tsFlags:S

    .line 357
    iget-short v3, p0, LObjects/CText;->rsFont:S

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 360
    iget-object v4, v1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    array-length v4, v4

    if-lez v4, :cond_1

    .line 362
    iget-object v1, v1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v1, v1, v0

    iget-short v3, v1, LOI/CDefText;->tsFont:S

    .line 365
    :cond_1
    iget-object v1, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v3}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v1

    .line 368
    sget-short v3, LServices/CServices;->DT_LEFT:S

    sget-short v4, LServices/CServices;->DT_CENTER:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_RIGHT:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_TOP:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_BOTTOM:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v3, v4

    sget-short v4, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v3, v4

    and-int/2addr v3, v2

    int-to-short v6, v3

    .line 372
    sget-short v3, LServices/CServices;->DT_BOTTOM:S

    sget-short v4, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v3, v4

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    return v0

    .line 375
    :cond_2
    new-instance v2, LServices/CRect;

    invoke-direct {v2}, LServices/CRect;-><init>()V

    .line 376
    iget-object v4, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v7

    iget v9, p0, LObjects/CText;->rsBoxCx:I

    move-object v5, p1

    move-object v8, v2

    invoke-virtual/range {v4 .. v9}, LOpenGL/CTextSurface;->measureText(Ljava/lang/String;SLServices/CFontInfo;LServices/CRect;I)V

    .line 378
    iget p1, p0, LObjects/CText;->rsBoxCy:I

    iget v1, v2, LServices/CRect;->bottom:I

    iget v3, v2, LServices/CRect;->top:I

    sub-int/2addr v1, v3

    if-lt p1, v1, :cond_4

    iget p1, p0, LObjects/CText;->rsBoxCx:I

    iget v1, v2, LServices/CRect;->right:I

    iget v3, v2, LServices/CRect;->left:I

    sub-int/2addr v1, v3

    if-ge p1, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    goto :goto_1

    .line 380
    :cond_4
    :goto_0
    iget p1, v2, LServices/CRect;->right:I

    iget v1, v2, LServices/CRect;->left:I

    sub-int/2addr p1, v1

    iput p1, p0, LObjects/CText;->rsBoxCx:I

    .line 381
    iget p1, v2, LServices/CRect;->bottom:I

    iget v1, v2, LServices/CRect;->top:I

    sub-int/2addr p1, v1

    iget v1, p0, LObjects/CText;->deltaY:I

    add-int/2addr p1, v1

    iput p1, p0, LObjects/CText;->rsBoxCy:I

    const/4 p1, 0x1

    .line 384
    :goto_1
    iput-boolean v0, p0, LObjects/CText;->rsTextChange:Z

    return p1
.end method


# virtual methods
.method public display()V
    .locals 1

    .line 131
    iget-object v0, p0, LObjects/CText;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->displayRoutine()V

    return-void
.end method

.method public draw()V
    .locals 11

    .line 190
    iget-object v0, p0, LObjects/CText;->ros:LSprites/CRSpr;

    iget v0, v0, LSprites/CRSpr;->rsEffect:I

    .line 191
    iget-object v1, p0, LObjects/CText;->ros:LSprites/CRSpr;

    iget v1, v1, LSprites/CRSpr;->rsEffectParam:I

    .line 192
    iget-object v2, p0, LObjects/CText;->ros:LSprites/CRSpr;

    iget v2, v2, LSprites/CRSpr;->rsEffectShader:I

    .line 194
    iget-object v2, p0, LObjects/CText;->hoCommon:LOI/CObjectCommon;

    iget-object v2, v2, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v2, LOI/CDefTexts;

    .line 195
    iget-object v3, v2, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iget-short v3, v3, LOI/CDefText;->tsFlags:S

    .line 198
    iget-short v5, p0, LObjects/CText;->rsFont:S

    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    .line 201
    iget-object v6, v2, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    array-length v6, v6

    if-lez v6, :cond_0

    .line 203
    iget-object v5, v2, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v4, v5, v4

    iget-short v5, v4, LOI/CDefText;->tsFont:S

    .line 206
    :cond_0
    iget-object v4, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v4, v4, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v4, v4, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v4, v5}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object v4

    .line 210
    iget v5, p0, LObjects/CText;->rsMini:I

    if-ltz v5, :cond_1

    .line 212
    iget-object v2, v2, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    iget v5, p0, LObjects/CText;->rsMini:I

    aget-object v2, v2, v5

    iget-object v2, v2, LOI/CDefText;->tsText:Ljava/lang/String;

    goto :goto_0

    .line 216
    :cond_1
    iget-object v2, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, ""

    :cond_2
    :goto_0
    move-object v6, v2

    .line 224
    sget-short v2, LServices/CServices;->DT_LEFT:S

    sget-short v5, LServices/CServices;->DT_CENTER:S

    or-int/2addr v2, v5

    sget-short v5, LServices/CServices;->DT_RIGHT:S

    or-int/2addr v2, v5

    sget-short v5, LServices/CServices;->DT_TOP:S

    or-int/2addr v2, v5

    sget-short v5, LServices/CServices;->DT_BOTTOM:S

    or-int/2addr v2, v5

    sget-short v5, LServices/CServices;->DT_VCENTER:S

    or-int/2addr v2, v5

    sget-short v5, LServices/CServices;->DT_SINGLELINE:S

    or-int/2addr v2, v5

    and-int/2addr v2, v3

    int-to-short v7, v2

    .line 228
    iget-object v2, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    iget v3, p0, LObjects/CText;->hoImgWidth:I

    iget v5, p0, LObjects/CText;->hoImgHeight:I

    invoke-virtual {v2, v3, v5}, LOpenGL/CTextSurface;->setDimension(II)V

    .line 230
    iget-object v5, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    iget v8, p0, LObjects/CText;->rsTextColor:I

    invoke-virtual {v4}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual/range {v5 .. v10}, LOpenGL/CTextSurface;->setText(Ljava/lang/String;SILServices/CFontInfo;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 232
    iget-object v2, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v2}, LOpenGL/CTextSurface;->getWidth()I

    move-result v2

    iput v2, p0, LObjects/CText;->rsBoxCx:I

    iput v2, p0, LObjects/CText;->hoImgWidth:I

    .line 233
    iget-object v2, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {v2}, LOpenGL/CTextSurface;->getHeight()I

    move-result v2

    iget v3, p0, LObjects/CText;->deltaY:I

    add-int/2addr v2, v3

    iput v2, p0, LObjects/CText;->rsBoxCy:I

    iput v2, p0, LObjects/CText;->hoImgHeight:I

    .line 236
    :cond_3
    iget-object v2, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    iget v3, p0, LObjects/CText;->hoX:I

    iget-object v4, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget v4, v4, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v3, v4

    iget v4, p0, LObjects/CText;->hoY:I

    iget-object v5, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v4, v5

    iget v5, p0, LObjects/CText;->deltaY:I

    add-int/2addr v4, v5

    invoke-virtual {v2, v3, v4, v0, v1}, LOpenGL/CTextSurface;->draw(IIII)V

    return-void
.end method

.method public getCollisionMask(I)LSprites/CMask;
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

.method public getFont()LServices/CFontInfo;
    .locals 2

    .line 248
    iget-short v0, p0, LObjects/CText;->rsFont:S

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 251
    iget-object v0, p0, LObjects/CText;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v0, LOI/CDefTexts;

    .line 252
    iget-object v0, v0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-short v0, v0, LOI/CDefText;->tsFont:S

    .line 254
    :cond_0
    iget-object v1, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v1, v0}, LBanks/CFontBank;->getFontInfoFromHandle(S)LServices/CFontInfo;

    move-result-object v0

    return-object v0
.end method

.method public getFontColor()I
    .locals 1

    .line 272
    iget v0, p0, LObjects/CText;->rsTextColor:I

    return v0
.end method

.method public getZoneInfos()V
    .locals 4

    .line 145
    iget-object v0, p0, LObjects/CText;->hoCommon:LOI/CObjectCommon;

    iget-object v0, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast v0, LOI/CDefTexts;

    .line 149
    new-instance v1, LServices/CRect;

    invoke-direct {v1}, LServices/CRect;-><init>()V

    .line 150
    iget v2, p0, LObjects/CText;->hoX:I

    iget-object v3, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v2, v3

    iput v2, v1, LServices/CRect;->left:I

    .line 151
    iget v2, p0, LObjects/CText;->hoY:I

    iget-object v3, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget v3, v3, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v2, v3

    iput v2, v1, LServices/CRect;->top:I

    .line 152
    iget v2, v1, LServices/CRect;->left:I

    iget v3, p0, LObjects/CText;->rsBoxCx:I

    add-int/2addr v2, v3

    iput v2, v1, LServices/CRect;->right:I

    .line 153
    iget v2, v1, LServices/CRect;->top:I

    iget v3, p0, LObjects/CText;->rsBoxCy:I

    add-int/2addr v2, v3

    iput v2, v1, LServices/CRect;->bottom:I

    .line 154
    iget v2, v1, LServices/CRect;->right:I

    iget v3, v1, LServices/CRect;->left:I

    sub-int/2addr v2, v3

    int-to-short v2, v2

    iput v2, p0, LObjects/CText;->hoImgWidth:I

    .line 155
    iget v2, v1, LServices/CRect;->bottom:I

    iget v1, v1, LServices/CRect;->top:I

    sub-int/2addr v2, v1

    int-to-short v1, v2

    iput v1, p0, LObjects/CText;->hoImgHeight:I

    const/4 v1, 0x0

    .line 156
    iput v1, p0, LObjects/CText;->hoImgXSpot:I

    .line 157
    iput v1, p0, LObjects/CText;->hoImgYSpot:I

    .line 172
    iget v1, p0, LObjects/CText;->rsMini:I

    if-ltz v1, :cond_0

    .line 174
    iget-object v0, v0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    iget v1, p0, LObjects/CText;->rsMini:I

    aget-object v0, v0, v1

    iget-object v0, v0, LOI/CDefText;->tsText:Ljava/lang/String;

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public handle()V
    .locals 2

    .line 106
    iget-object v0, p0, LObjects/CText;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->handle()V

    .line 107
    iget-object v0, p0, LObjects/CText;->roc:LObjects/CRCom;

    iget-boolean v0, v0, LObjects/CRCom;->rcChanged:Z

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, LObjects/CText;->roc:LObjects/CRCom;

    const/4 v1, 0x0

    iput-boolean v1, v0, LObjects/CRCom;->rcChanged:Z

    .line 110
    invoke-virtual {p0}, LObjects/CText;->modif()V

    :cond_0
    return-void
.end method

.method public init(LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ocPtr",
            "cob"
        }
    .end annotation

    const/4 v0, 0x0

    .line 67
    iput-short v0, p0, LObjects/CText;->rsFlag:S

    .line 68
    iget-object p1, p1, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast p1, LOI/CDefTexts;

    .line 69
    iget v1, p1, LOI/CDefTexts;->otCx:I

    iput v1, p0, LObjects/CText;->hoImgWidth:I

    .line 70
    iget v1, p1, LOI/CDefTexts;->otCy:I

    iput v1, p0, LObjects/CText;->hoImgHeight:I

    .line 71
    new-instance v1, LOpenGL/CTextSurface;

    iget-object v2, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v3, p0, LObjects/CText;->hoImgWidth:I

    iget v4, p0, LObjects/CText;->hoImgHeight:I

    invoke-direct {v1, v2, v3, v4}, LOpenGL/CTextSurface;-><init>(LApplication/CRunApp;II)V

    iput-object v1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    .line 73
    iget v1, p1, LOI/CDefTexts;->otCx:I

    iput v1, p0, LObjects/CText;->rsBoxCx:I

    .line 74
    iget v1, p1, LOI/CDefTexts;->otCy:I

    iput v1, p0, LObjects/CText;->rsBoxCy:I

    .line 77
    iget v1, p1, LOI/CDefTexts;->otNumberOfText:I

    iput v1, p0, LObjects/CText;->rsMaxi:I

    .line 78
    iput v0, p0, LObjects/CText;->rsTextColor:I

    .line 79
    iget-object v1, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    array-length v1, v1

    if-lez v1, :cond_0

    .line 81
    iget-object v1, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v1, v1, v0

    iget v1, v1, LOI/CDefText;->tsColor:I

    iput v1, p0, LObjects/CText;->rsTextColor:I

    .line 83
    :cond_0
    iget-short p2, p2, LRunLoop/CCreateObjectInfo;->cobFlags:S

    int-to-byte p2, p2

    iput-byte p2, p0, LObjects/CText;->rsHidden:B

    const/4 p2, 0x0

    .line 84
    iput-object p2, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    const/4 p2, -0x1

    .line 85
    iput-short p2, p0, LObjects/CText;->rsFont:S

    .line 86
    iput v0, p0, LObjects/CText;->rsMini:I

    .line 87
    iget-object p2, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    array-length p2, p2

    if-lez p2, :cond_1

    .line 89
    iget-object p1, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object p1, p1, v0

    iget-object p1, p1, LOI/CDefText;->tsText:Ljava/lang/String;

    iput-object p1, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    .line 90
    invoke-direct {p0, p1}, LObjects/CText;->calcTextBounds(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 91
    iget p1, p0, LObjects/CText;->rsBoxCx:I

    iput p1, p0, LObjects/CText;->hoImgWidth:I

    .line 92
    iget p1, p0, LObjects/CText;->rsBoxCy:I

    iput p1, p0, LObjects/CText;->hoImgHeight:I

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 97
    iput-object p1, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    :cond_2
    :goto_0
    const/4 p1, 0x1

    .line 99
    iput-boolean p1, p0, LObjects/CText;->rsTextChange:Z

    const/4 v1, 0x0

    const/16 v2, 0x64

    const/16 v3, 0x64

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .line 100
    invoke-virtual/range {v0 .. v5}, LObjects/CText;->setTextXtras(IIIII)V

    return-void
.end method

.method public kill(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 137
    iget-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    if-eqz p1, :cond_0

    .line 138
    invoke-virtual {p1}, LOpenGL/CTextSurface;->recycle()V

    :cond_0
    const/4 p1, 0x0

    .line 139
    iput-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    return-void
.end method

.method public modif()V
    .locals 3

    .line 117
    iget-boolean v0, p0, LObjects/CText;->rsTextChange:Z

    if-eqz v0, :cond_0

    .line 119
    iget-object v0, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    iget v1, p0, LObjects/CText;->hoImgWidth:I

    iget v2, p0, LObjects/CText;->hoImgHeight:I

    invoke-virtual {v0, v1, v2}, LOpenGL/CTextSurface;->setDimension(II)V

    .line 120
    iget-object v0, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    invoke-direct {p0, v0}, LObjects/CText;->calcTextBounds(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    iget v0, p0, LObjects/CText;->rsBoxCx:I

    iput v0, p0, LObjects/CText;->hoImgWidth:I

    .line 122
    iget v0, p0, LObjects/CText;->rsBoxCy:I

    iput v0, p0, LObjects/CText;->hoImgHeight:I

    .line 125
    :cond_0
    iget-object v0, p0, LObjects/CText;->ros:LSprites/CRSpr;

    invoke-virtual {v0}, LSprites/CRSpr;->modifRoutine()V

    return-void
.end method

.method public setFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "info",
            "pRc"
        }
    .end annotation

    .line 259
    iget-object v0, p0, LObjects/CText;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, p1}, LBanks/CFontBank;->addFont(LServices/CFontInfo;)S

    move-result p1

    iput-short p1, p0, LObjects/CText;->rsFont:S

    if-eqz p2, :cond_0

    .line 262
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    iput p1, p0, LObjects/CText;->rsBoxCx:I

    iput p1, p0, LObjects/CText;->hoImgWidth:I

    .line 263
    iget p1, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr p1, p2

    iput p1, p0, LObjects/CText;->rsBoxCy:I

    iput p1, p0, LObjects/CText;->hoImgHeight:I

    .line 265
    :cond_0
    invoke-virtual {p0}, LObjects/CText;->modif()V

    .line 266
    iget-object p1, p0, LObjects/CText;->roc:LObjects/CRCom;

    const/4 p2, 0x1

    iput-boolean p2, p1, LObjects/CRCom;->rcChanged:Z

    .line 267
    iput-boolean p2, p0, LObjects/CText;->rsTextChange:Z

    return-void
.end method

.method public setFontColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 277
    iput p1, p0, LObjects/CText;->rsTextColor:I

    .line 278
    iget-object p1, p0, LObjects/CText;->roc:LObjects/CRCom;

    const/4 v0, 0x1

    iput-boolean v0, p1, LObjects/CRCom;->rcChanged:Z

    .line 279
    invoke-virtual {p0}, LObjects/CText;->modif()V

    return-void
.end method

.method public setTextShadowXtras(ZFFFI)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "enabled",
            "radius",
            "dx",
            "dy",
            "color"
        }
    .end annotation

    .line 401
    iget-object v0, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    if-eqz v0, :cond_0

    .line 403
    invoke-virtual {v0, p1}, LOpenGL/CTextSurface;->enableShadow(Z)V

    .line 404
    iget-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {p1, p2, p3, p4, p5}, LOpenGL/CTextSurface;->setShadowValues(FFFI)V

    const/4 p1, 0x1

    .line 405
    iput-boolean p1, p0, LObjects/CText;->rsTextChange:Z

    :cond_0
    return-void
.end method

.method public setTextXtras(IIIII)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "angle",
            "scaleX",
            "scaleY",
            "spX",
            "spY"
        }
    .end annotation

    .line 390
    iget-object v0, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {v0, p1}, LOpenGL/CTextSurface;->setAngle(I)V

    .line 393
    iget-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {p1, p2}, LOpenGL/CTextSurface;->setScaleX(I)V

    .line 394
    iget-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {p1, p3}, LOpenGL/CTextSurface;->setScaleY(I)V

    .line 395
    iget-object p1, p0, LObjects/CText;->textSurface:LOpenGL/CTextSurface;

    invoke-virtual {p1, p4, p5}, LOpenGL/CTextSurface;->setHotSpot(II)V

    :cond_0
    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation

    .line 326
    invoke-virtual {p0}, LObjects/CText;->draw()V

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public spriteKill(LSprites/CSprite;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "spr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 338
    iput-object v0, p1, LSprites/CSprite;->sprExtraInfo:LObjects/CObject;

    return-void
.end method

.method public txtChange(I)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const/4 v0, -0x1

    if-ge p1, v0, :cond_0

    const/4 p1, -0x1

    .line 288
    :cond_0
    iget v0, p0, LObjects/CText;->rsMaxi:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_1

    add-int/lit8 p1, v0, -0x1

    .line 292
    :cond_1
    iget v0, p0, LObjects/CText;->rsMini:I

    const/4 v2, 0x0

    if-ne p1, v0, :cond_2

    return v2

    .line 297
    :cond_2
    iput p1, p0, LObjects/CText;->rsMini:I

    if-ltz p1, :cond_3

    .line 304
    iget-object p1, p0, LObjects/CText;->hoCommon:LOI/CObjectCommon;

    iget-object p1, p1, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    check-cast p1, LOI/CDefTexts;

    .line 305
    iget-object p1, p1, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    iget v0, p0, LObjects/CText;->rsMini:I

    aget-object p1, p1, v0

    iget-object p1, p1, LOI/CDefText;->tsText:Ljava/lang/String;

    invoke-virtual {p0, p1}, LObjects/CText;->txtSetString(Ljava/lang/String;)V

    .line 310
    :cond_3
    iget-object p1, p0, LObjects/CText;->ros:LSprites/CRSpr;

    iget-short p1, p1, LSprites/CRSpr;->rsFlags:S

    and-int/2addr p1, v1

    if-eqz p1, :cond_4

    return v2

    :cond_4
    return v1
.end method

.method public txtSetString(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 319
    iput-object p1, p0, LObjects/CText;->rsTextBuffer:Ljava/lang/String;

    const/4 p1, 0x1

    .line 320
    iput-boolean p1, p0, LObjects/CText;->rsTextChange:Z

    return-void
.end method
