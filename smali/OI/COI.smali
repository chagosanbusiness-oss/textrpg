.class public LOI/COI;
.super Ljava/lang/Object;
.source "COI.java"


# static fields
.field public static final BOP_EFFECTEX:I = 0xd

.field public static final EFFECT_MASK:I = 0xffff

.field public static final KPX_BASE:I = 0x20

.field public static final NB_SYSOBJ:S = 0xas

.field public static final NUMBEROF_SYSTEMTYPES:S = 0x7s

.field public static final OBJ_BKD:S = 0x1s

.field public static final OBJ_BOX:S = 0x0s

.field public static final OBJ_CCA:S = 0x9s

.field public static final OBJ_COUNTER:S = 0x7s

.field public static final OBJ_CREATE:S = -0x5s

.field public static final OBJ_GAME:S = -0x3s

.field public static final OBJ_KEYBOARD:S = -0x6s

.field public static final OBJ_LAST:S = 0xas

.field public static final OBJ_LIVES:S = 0x6s

.field public static final OBJ_PLAYER:S = -0x7s

.field public static final OBJ_QUEST:S = 0x4s

.field public static final OBJ_RTF:S = 0x8s

.field public static final OBJ_SCORE:S = 0x5s

.field public static final OBJ_SPEAKER:S = -0x2s

.field public static final OBJ_SPR:S = 0x2s

.field public static final OBJ_SYSTEM:S = -0x1s

.field public static final OBJ_TEXT:S = 0x3s

.field public static final OBJ_TIMER:S = -0x4s

.field public static final OIFLAG_QUALIFIER:S = -0x8000s

.field public static final OIF_DISCARDABLE:S = 0x2s

.field public static final OIF_GLOBAL:S = 0x4s

.field public static final OIF_LOADONCALL:S = 0x1s

.field public static final OILF_CURFRAME:S = 0x10s

.field public static final OILF_ELTLOADED:S = 0x2s

.field public static final OILF_IGNORELOADONCALL:S = 0x40s

.field public static final OILF_OCLOADED:S = 0x1s

.field public static final OILF_TODELETE:S = 0x8s

.field public static final OILF_TOLOAD:S = 0x4s

.field public static final OILF_TORELOAD:S = 0x20s


# instance fields
.field public oiCount:S

.field public oiEffectData:[I

.field public oiEffectOffset:I

.field public oiFileOffset:I

.field public oiFlags:S

.field public oiHandle:S

.field public oiIndexEffect:I

.field public oiInkEffect:I

.field public oiInkEffectParam:I

.field public oiLoadCount:S

.field public oiLoadFlags:I

.field public oiName:Ljava/lang/String;

.field public oiOC:LOI/COC;

.field public oiType:S


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-short v0, p0, LOI/COI;->oiHandle:S

    .line 77
    iput-short v0, p0, LOI/COI;->oiType:S

    .line 78
    iput-short v0, p0, LOI/COI;->oiFlags:S

    .line 80
    iput v0, p0, LOI/COI;->oiInkEffect:I

    .line 81
    iput v0, p0, LOI/COI;->oiInkEffectParam:I

    const/4 v1, 0x0

    .line 88
    iput-object v1, p0, LOI/COI;->oiName:Ljava/lang/String;

    .line 89
    iput-object v1, p0, LOI/COI;->oiOC:LOI/COC;

    .line 90
    iput v0, p0, LOI/COI;->oiFileOffset:I

    .line 91
    iput v0, p0, LOI/COI;->oiLoadFlags:I

    .line 92
    iput-short v0, p0, LOI/COI;->oiLoadCount:S

    .line 93
    iput-short v0, p0, LOI/COI;->oiCount:S

    return-void
.end method


# virtual methods
.method public discard(LApplication/CRunApp;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 170
    iget v0, p0, LOI/COI;->oiLoadFlags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    .line 173
    iget-object v0, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0}, LBanks/CImageBank;->copyUseCount()V

    .line 174
    iget-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    iget-object v1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LOI/COC;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 177
    iget-object p1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {p1}, LBanks/CImageBank;->unloadLoaded()V

    .line 180
    iget p1, p0, LOI/COI;->oiLoadFlags:I

    and-int/lit8 p1, p1, -0x3

    iput p1, p0, LOI/COI;->oiLoadFlags:I

    :cond_0
    return-void
.end method

.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "enumImages",
            "enumFonts"
        }
    .end annotation

    .line 145
    iget-short v0, p0, LOI/COI;->oiFlags:S

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 147
    iget-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    invoke-virtual {v0, p1, p2}, LOI/COC;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 148
    iget p1, p0, LOI/COI;->oiLoadFlags:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LOI/COI;->oiLoadFlags:I

    :cond_0
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 120
    iget v0, p0, LOI/COI;->oiFileOffset:I

    invoke-virtual {p1, v0}, LServices/CFile;->seek(I)V

    .line 123
    iget-short v0, p0, LOI/COI;->oiType:S

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 132
    new-instance v0, LOI/CObjectCommon;

    invoke-direct {v0}, LOI/CObjectCommon;-><init>()V

    iput-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    goto :goto_0

    .line 129
    :cond_0
    new-instance v0, LOI/COCBackground;

    invoke-direct {v0}, LOI/COCBackground;-><init>()V

    iput-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    goto :goto_0

    .line 126
    :cond_1
    new-instance v0, LOI/COCQBackdrop;

    invoke-direct {v0}, LOI/COCQBackdrop;-><init>()V

    iput-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    .line 135
    :goto_0
    iget-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    iget-short v1, p0, LOI/COI;->oiType:S

    invoke-virtual {v0, p1, v1, p0}, LOI/COC;->load(LServices/CFile;SLOI/COI;)V

    const/4 p1, 0x0

    .line 136
    iput p1, p0, LOI/COI;->oiLoadFlags:I

    return-void
.end method

.method public loadEffectData(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 186
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/COI;->oiIndexEffect:I

    .line 187
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    if-lez v0, :cond_0

    .line 190
    new-array v1, v0, [I

    iput-object v1, p0, LOI/COI;->oiEffectData:[I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 193
    iget-object v2, p0, LOI/COI;->oiEffectData:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public loadHeader(LServices/CFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 104
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/COI;->oiHandle:S

    .line 105
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/COI;->oiType:S

    .line 106
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/COI;->oiFlags:S

    const/4 v0, 0x2

    .line 107
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 108
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v1

    iput v1, p0, LOI/COI;->oiInkEffect:I

    .line 109
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LOI/COI;->oiInkEffectParam:I

    .line 112
    iget-short p1, p0, LOI/COI;->oiType:S

    if-eq p1, v0, :cond_0

    .line 113
    iget-short p1, p0, LOI/COI;->oiFlags:S

    and-int/lit8 p1, p1, -0x2

    int-to-short p1, p1

    iput-short p1, p0, LOI/COI;->oiFlags:S

    :cond_0
    return-void
.end method

.method public loadOnCall(LApplication/CRunApp;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 155
    iget v0, p0, LOI/COI;->oiLoadFlags:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    .line 158
    iget-object v0, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {v0}, LBanks/CImageBank;->copyUseCount()V

    .line 159
    iget-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    iget-object v1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-object v2, p1, LApplication/CRunApp;->fontBank:LBanks/CFontBank;

    invoke-virtual {v0, v1, v2}, LOI/COC;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 162
    iget-object p1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    invoke-virtual {p1}, LBanks/CImageBank;->loadUnloaded()V

    .line 165
    iget p1, p0, LOI/COI;->oiLoadFlags:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, LOI/COI;->oiLoadFlags:I

    :cond_0
    return-void
.end method

.method public unLoad()V
    .locals 1

    const/4 v0, 0x0

    .line 140
    iput-object v0, p0, LOI/COI;->oiOC:LOI/COC;

    const/4 v0, 0x0

    .line 141
    iput v0, p0, LOI/COI;->oiLoadFlags:I

    return-void
.end method
