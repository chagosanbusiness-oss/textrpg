.class public LActions/CActReplaceColor;
.super Ljava/lang/Object;
.source "CActReplaceColor.java"

# interfaces
.implements LBanks/IEnum;


# instance fields
.field dwMax:I

.field mode:I

.field pImages:[S

.field pRh:LRunLoop/CRun;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enumerate(S)S
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 161
    iget v0, p0, LActions/CActReplaceColor;->mode:I

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v1

    .line 178
    :cond_0
    iget-object v0, p0, LActions/CActReplaceColor;->pRh:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v1, p0, LActions/CActReplaceColor;->pImages:[S

    aget-short v1, v1, p1

    invoke-virtual {v0, v1}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    .line 180
    iget-object v0, p0, LActions/CActReplaceColor;->pImages:[S

    aget-short p1, v0, p1

    return p1

    .line 170
    :cond_1
    iget-object v0, p0, LActions/CActReplaceColor;->pImages:[S

    aput-short v2, v0, p1

    return v1

    .line 165
    :cond_2
    iget v0, p0, LActions/CActReplaceColor;->dwMax:I

    if-le p1, v0, :cond_3

    .line 166
    iput p1, p0, LActions/CActReplaceColor;->dwMax:I

    :cond_3
    return v1
.end method

.method public execute(LRunLoop/CRun;LObjects/CObject;II)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rhPtr",
            "pHo",
            "newColor",
            "oldColor"
        }
    .end annotation

    .line 45
    iput-object p1, p0, LActions/CActReplaceColor;->pRh:LRunLoop/CRun;

    .line 46
    iget-short p3, p2, LObjects/CObject;->hoOi:S

    .line 47
    iget-object p4, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object p4, p4, LApplication/CRunApp;->OIList:LOI/COIList;

    invoke-virtual {p4, p3}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    const/4 p4, -0x1

    .line 52
    iput p4, p0, LActions/CActReplaceColor;->dwMax:I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, LActions/CActReplaceColor;->mode:I

    const/4 v1, 0x0

    .line 54
    invoke-virtual {p3, p0, v1}, LOI/COI;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    move-object v2, p2

    .line 58
    :goto_0
    iget-short v3, v2, LObjects/CObject;->hoNumPrev:S

    const v4, 0x8000

    and-int/2addr v3, v4

    if-nez v3, :cond_1

    .line 59
    iget-object v3, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v2, LObjects/CObject;->hoNumPrev:S

    and-int/lit16 v2, v2, 0x7fff

    aget-object v2, v3, v2

    goto :goto_0

    .line 64
    :cond_1
    :goto_1
    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcImage:S

    if-eq v3, p4, :cond_2

    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcImage:S

    iget v5, p0, LActions/CActReplaceColor;->dwMax:I

    if-le v3, v5, :cond_2

    .line 65
    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcImage:S

    iput v3, p0, LActions/CActReplaceColor;->dwMax:I

    .line 66
    :cond_2
    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcOldImage:S

    if-eq v3, p4, :cond_3

    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcOldImage:S

    iget v5, p0, LActions/CActReplaceColor;->dwMax:I

    if-le v3, v5, :cond_3

    .line 67
    iget-object v3, v2, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v3, v3, LObjects/CRCom;->rcOldImage:S

    iput v3, p0, LActions/CActReplaceColor;->dwMax:I

    .line 70
    :cond_3
    iget-short v3, v2, LObjects/CObject;->hoNumNext:S

    and-int/2addr v3, v4

    if-eqz v3, :cond_c

    .line 79
    iget v2, p0, LActions/CActReplaceColor;->dwMax:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [S

    iput-object v2, p0, LActions/CActReplaceColor;->pImages:[S

    const/4 v2, 0x0

    .line 81
    :goto_2
    iget v5, p0, LActions/CActReplaceColor;->dwMax:I

    add-int/2addr v5, v3

    if-ge v2, v5, :cond_4

    .line 83
    iget-object v5, p0, LActions/CActReplaceColor;->pImages:[S

    aput-short p4, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 87
    :cond_4
    iput v3, p0, LActions/CActReplaceColor;->mode:I

    .line 88
    invoke-virtual {p3, p0, v1}, LOI/COI;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 93
    :goto_3
    iget v2, p0, LActions/CActReplaceColor;->dwMax:I

    if-gt v0, v2, :cond_6

    .line 95
    iget-object v2, p0, LActions/CActReplaceColor;->pImages:[S

    aget-short v2, v2, v0

    if-ne v2, p4, :cond_5

    goto :goto_4

    .line 98
    :cond_5
    iget-object v2, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v2, v2, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    int-to-short v5, v0

    invoke-virtual {v2, v5}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    move-object v0, p2

    .line 117
    :goto_5
    iget-short v2, v0, LObjects/CObject;->hoNumPrev:S

    and-int/2addr v2, v4

    if-nez v2, :cond_7

    .line 118
    iget-object v2, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoNumPrev:S

    and-int/lit16 v0, v0, 0x7fff

    aget-object v0, v2, v0

    goto :goto_5

    .line 123
    :cond_7
    :goto_6
    iget-object v2, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, v2, LObjects/CRCom;->rcImage:S

    if-eq v2, p4, :cond_8

    iget-object v2, p0, LActions/CActReplaceColor;->pImages:[S

    iget-object v5, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v5, v5, LObjects/CRCom;->rcImage:S

    aget-short v2, v2, v5

    if-eq v2, p4, :cond_8

    .line 125
    iget-object v2, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v5, p0, LActions/CActReplaceColor;->pImages:[S

    iget-object v6, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v6, LObjects/CRCom;->rcImage:S

    aget-short v5, v5, v6

    iput-short v5, v2, LObjects/CRCom;->rcImage:S

    .line 127
    :cond_8
    iget-object v2, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v2, v2, LObjects/CRCom;->rcOldImage:S

    if-eq v2, p4, :cond_9

    iget-object v2, p0, LActions/CActReplaceColor;->pImages:[S

    iget-object v5, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v5, v5, LObjects/CRCom;->rcOldImage:S

    aget-short v2, v2, v5

    if-eq v2, p4, :cond_9

    .line 129
    iget-object v2, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v5, p0, LActions/CActReplaceColor;->pImages:[S

    iget-object v6, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v6, v6, LObjects/CRCom;->rcOldImage:S

    aget-short v5, v5, v6

    iput-short v5, v2, LObjects/CRCom;->rcOldImage:S

    .line 131
    :cond_9
    iget-object v2, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v2, v2, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    if-eqz v2, :cond_a

    .line 133
    iget-object v2, p1, LRunLoop/CRun;->spriteGen:LSprites/CSpriteGen;

    iget-object v5, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-object v5, v5, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    iget v6, v0, LObjects/CObject;->hoX:I

    iget v7, p1, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v6, v7

    iget v7, v0, LObjects/CObject;->hoY:I

    iget v8, p1, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v7, v8

    iget-object v8, v0, LObjects/CObject;->roc:LObjects/CRCom;

    iget-short v8, v8, LObjects/CRCom;->rcImage:S

    invoke-virtual {v2, v5, v6, v7, v8}, LSprites/CSpriteGen;->modifSprite(LSprites/CSprite;IIS)V

    .line 137
    :cond_a
    iget-short v2, v0, LObjects/CObject;->hoNumNext:S

    and-int/2addr v2, v4

    if-eqz v2, :cond_b

    const/4 p1, 0x2

    .line 144
    iput p1, p0, LActions/CActReplaceColor;->mode:I

    .line 145
    invoke-virtual {p3, p0, v1}, LOI/COI;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    const/4 p1, 0x3

    .line 148
    iput p1, p0, LActions/CActReplaceColor;->mode:I

    .line 149
    invoke-virtual {p3, p0, v1}, LOI/COI;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 152
    iget p1, p3, LOI/COI;->oiLoadFlags:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p3, LOI/COI;->oiLoadFlags:I

    .line 155
    iget-object p1, p2, LObjects/CObject;->roc:LObjects/CRCom;

    iput-boolean v3, p1, LObjects/CRCom;->rcChanged:Z

    return-void

    .line 140
    :cond_b
    iget-object v2, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v0, v0, LObjects/CObject;->hoNumNext:S

    aget-object v0, v2, v0

    goto :goto_6

    .line 74
    :cond_c
    iget-object v3, p1, LRunLoop/CRun;->rhObjectList:[LObjects/CObject;

    iget-short v2, v2, LObjects/CObject;->hoNumNext:S

    aget-object v2, v3, v2

    goto/16 :goto_1
.end method
