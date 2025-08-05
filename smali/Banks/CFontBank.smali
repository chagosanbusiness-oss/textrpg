.class public LBanks/CFontBank;
.super Ljava/lang/Object;
.source "CFontBank.java"

# interfaces
.implements LBanks/IEnum;


# instance fields
.field file:LServices/CFile;

.field public fonts:[LBanks/CFont;

.field handleToIndex:[S

.field maxHandlesReel:I

.field maxHandlesTotal:I

.field nFonts:I

.field nullFont:LBanks/CFont;

.field offsetsToFonts:[I

.field useCount:[S


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    const/4 v1, 0x0

    .line 33
    iput v1, p0, LBanks/CFontBank;->nFonts:I

    .line 35
    iput v1, p0, LBanks/CFontBank;->maxHandlesReel:I

    .line 36
    iput v1, p0, LBanks/CFontBank;->maxHandlesTotal:I

    .line 38
    iput-object v0, p0, LBanks/CFontBank;->nullFont:LBanks/CFont;

    return-void
.end method


# virtual methods
.method public addFont(LServices/CFontInfo;)S
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 185
    :goto_0
    iget v2, p0, LBanks/CFontBank;->nFonts:I

    if-ge v1, v2, :cond_6

    .line 187
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v3, v2, v1

    if-nez v3, :cond_0

    goto :goto_1

    .line 188
    :cond_0
    aget-object v2, v2, v1

    iget v2, v2, LBanks/CFont;->lfHeight:I

    iget v3, p1, LServices/CFontInfo;->lfHeight:I

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 189
    :cond_1
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v2, v2, v1

    iget v2, v2, LBanks/CFont;->lfWeight:I

    iget v3, p1, LServices/CFontInfo;->lfWeight:I

    if-eq v2, v3, :cond_2

    goto :goto_1

    .line 190
    :cond_2
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v2, v2, v1

    iget-byte v2, v2, LBanks/CFont;->lfItalic:B

    iget-byte v3, p1, LServices/CFontInfo;->lfItalic:B

    if-eq v2, v3, :cond_3

    goto :goto_1

    .line 191
    :cond_3
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v2, v2, v1

    iget-byte v2, v2, LBanks/CFont;->lfUnderline:B

    iget-byte v3, p1, LServices/CFontInfo;->lfUnderline:B

    if-eq v2, v3, :cond_4

    goto :goto_1

    .line 192
    :cond_4
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v2, v2, v1

    iget-byte v2, v2, LBanks/CFont;->lfStrikeOut:B

    iget-byte v3, p1, LServices/CFontInfo;->lfStrikeOut:B

    if-eq v2, v3, :cond_5

    goto :goto_1

    .line 193
    :cond_5
    iget-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v2, v2, v1

    iget-object v2, v2, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    iget-object v3, p1, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 196
    :cond_6
    iget v2, p0, LBanks/CFontBank;->nFonts:I

    if-ge v1, v2, :cond_7

    .line 198
    iget-object p1, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object p1, p1, v1

    iget-short p1, p1, LBanks/CFont;->handle:S

    return p1

    .line 203
    :cond_7
    iget v1, p0, LBanks/CFontBank;->maxHandlesReel:I

    :goto_2
    iget v2, p0, LBanks/CFontBank;->maxHandlesTotal:I

    const/4 v3, -0x1

    if-ge v1, v2, :cond_9

    .line 205
    iget-object v4, p0, LBanks/CFontBank;->handleToIndex:[S

    aget-short v4, v4, v1

    if-ne v4, v3, :cond_8

    int-to-short v1, v1

    goto :goto_3

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_9
    const/4 v1, -0x1

    :goto_3
    if-ne v1, v3, :cond_c

    add-int/lit8 v2, v2, 0xa

    .line 215
    new-array v1, v2, [S

    const/4 v2, 0x0

    .line 216
    :goto_4
    iget v4, p0, LBanks/CFontBank;->maxHandlesTotal:I

    if-ge v2, v4, :cond_a

    .line 218
    iget-object v4, p0, LBanks/CFontBank;->handleToIndex:[S

    aget-short v4, v4, v2

    aput-short v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 220
    :cond_a
    :goto_5
    iget v4, p0, LBanks/CFontBank;->maxHandlesTotal:I

    add-int/lit8 v5, v4, 0xa

    if-ge v2, v5, :cond_b

    .line 222
    aput-short v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_b
    int-to-short v2, v4

    add-int/lit8 v4, v4, 0xa

    .line 225
    iput v4, p0, LBanks/CFontBank;->maxHandlesTotal:I

    .line 226
    iput-object v1, p0, LBanks/CFontBank;->handleToIndex:[S

    move v1, v2

    :cond_c
    const/4 v2, 0x0

    .line 232
    :goto_6
    iget v4, p0, LBanks/CFontBank;->nFonts:I

    if-ge v2, v4, :cond_e

    .line 234
    iget-object v5, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v5, v5, v2

    if-nez v5, :cond_d

    goto :goto_7

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_e
    const/4 v2, -0x1

    :goto_7
    if-ne v2, v3, :cond_11

    add-int/lit8 v4, v4, 0xa

    .line 244
    new-array v2, v4, [LBanks/CFont;

    .line 245
    :goto_8
    iget v3, p0, LBanks/CFontBank;->nFonts:I

    if-ge v0, v3, :cond_f

    .line 247
    iget-object v3, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v3, v3, v0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 249
    :cond_f
    :goto_9
    iget v3, p0, LBanks/CFontBank;->nFonts:I

    add-int/lit8 v4, v3, 0xa

    if-ge v0, v4, :cond_10

    const/4 v3, 0x0

    .line 251
    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_10
    add-int/lit8 v0, v3, 0xa

    .line 254
    iput v0, p0, LBanks/CFontBank;->nFonts:I

    .line 255
    iput-object v2, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    move v2, v3

    .line 259
    :cond_11
    iget-object v0, p0, LBanks/CFontBank;->handleToIndex:[S

    int-to-short v3, v2

    aput-short v3, v0, v1

    .line 260
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    new-instance v3, LBanks/CFont;

    invoke-direct {v3}, LBanks/CFont;-><init>()V

    aput-object v3, v0, v2

    .line 261
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iput-short v1, v0, LBanks/CFont;->handle:S

    .line 262
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iget v3, p1, LServices/CFontInfo;->lfHeight:I

    iput v3, v0, LBanks/CFont;->lfHeight:I

    .line 263
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iget v3, p1, LServices/CFontInfo;->lfWeight:I

    iput v3, v0, LBanks/CFont;->lfWeight:I

    .line 264
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iget-byte v3, p1, LServices/CFontInfo;->lfItalic:B

    iput-byte v3, v0, LBanks/CFont;->lfItalic:B

    .line 265
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iget-byte v3, p1, LServices/CFontInfo;->lfUnderline:B

    iput-byte v3, v0, LBanks/CFont;->lfUnderline:B

    .line 266
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    iget-byte v3, p1, LServices/CFontInfo;->lfStrikeOut:B

    iput-byte v3, v0, LBanks/CFont;->lfStrikeOut:B

    .line 267
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v0, v0, v2

    new-instance v2, Ljava/lang/String;

    iget-object p1, p1, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    return v1
.end method

.method public enumerate(S)S
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 175
    invoke-virtual {p0, p1}, LBanks/CFontBank;->setToLoad(S)V

    const/4 p1, -0x1

    return p1
.end method

.method public getFontFromHandle(S)LBanks/CFont;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 129
    iget-object p1, p0, LBanks/CFontBank;->nullFont:LBanks/CFont;

    return-object p1

    :cond_0
    if-ltz p1, :cond_1

    .line 132
    iget v1, p0, LBanks/CFontBank;->maxHandlesTotal:I

    if-ge p1, v1, :cond_1

    .line 133
    iget-object v1, p0, LBanks/CFontBank;->handleToIndex:[S

    aget-short v2, v1, p1

    if-eq v2, v0, :cond_1

    .line 134
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-short p1, v1, p1

    aget-object p1, v0, p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFontFromIndex(S)LBanks/CFont;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 139
    iget v0, p0, LBanks/CFontBank;->nFonts:I

    if-ge p1, v0, :cond_0

    .line 140
    iget-object v0, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFontInfoFromHandle(S)LServices/CFontInfo;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 145
    invoke-virtual {p0, p1}, LBanks/CFontBank;->getFontFromHandle(S)LBanks/CFont;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, LBanks/CFont;->getFontInfo()LServices/CFontInfo;

    move-result-object p1

    return-object p1
.end method

.method public load(LServices/CFile;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    iput v0, p0, LBanks/CFontBank;->nFonts:I

    const/4 v1, 0x0

    .line 77
    :goto_0
    iget v2, p0, LBanks/CFontBank;->maxHandlesReel:I

    if-ge v1, v2, :cond_1

    .line 79
    iget-object v2, p0, LBanks/CFontBank;->useCount:[S

    aget-short v2, v2, v1

    if-eqz v2, :cond_0

    .line 81
    iget v2, p0, LBanks/CFontBank;->nFonts:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, LBanks/CFontBank;->nFonts:I

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 85
    :cond_1
    iget v1, p0, LBanks/CFontBank;->nFonts:I

    new-array v1, v1, [LBanks/CFont;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 88
    :goto_1
    iget v4, p0, LBanks/CFontBank;->maxHandlesReel:I

    const/4 v5, -0x1

    if-ge v2, v4, :cond_4

    .line 90
    iget-object v4, p0, LBanks/CFontBank;->useCount:[S

    aget-short v6, v4, v2

    if-eqz v6, :cond_3

    .line 92
    iget-object v6, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    if-eqz v6, :cond_2

    iget-object v7, p0, LBanks/CFontBank;->handleToIndex:[S

    aget-short v8, v7, v2

    if-eq v8, v5, :cond_2

    aget-short v5, v7, v2

    aget-object v5, v6, v5

    if-eqz v5, :cond_2

    .line 94
    aget-short v5, v7, v2

    aget-object v5, v6, v5

    aput-object v5, v1, v3

    .line 95
    aget-object v5, v1, v3

    aget-short v4, v4, v2

    iput-short v4, v5, LBanks/CFont;->useCount:S

    goto :goto_2

    .line 99
    :cond_2
    new-instance v4, LBanks/CFont;

    invoke-direct {v4}, LBanks/CFont;-><init>()V

    aput-object v4, v1, v3

    .line 100
    iget-object v4, p0, LBanks/CFontBank;->offsetsToFonts:[I

    aget v4, v4, v2

    invoke-virtual {p1, v4}, LServices/CFile;->seek(I)V

    .line 101
    aget-object v4, v1, v3

    invoke-virtual {v4, p1}, LBanks/CFont;->load(LServices/CFile;)V

    .line 102
    aget-object v4, v1, v3

    iget-object v5, p0, LBanks/CFontBank;->useCount:[S

    aget-short v5, v5, v2

    iput-short v5, v4, LBanks/CFont;->useCount:S

    :goto_2
    add-int/lit8 v3, v3, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 107
    :cond_4
    iput-object v1, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    .line 110
    new-array p1, v4, [S

    iput-object p1, p0, LBanks/CFontBank;->handleToIndex:[S

    const/4 p1, 0x0

    .line 111
    :goto_3
    iget v1, p0, LBanks/CFontBank;->maxHandlesReel:I

    if-ge p1, v1, :cond_5

    .line 113
    iget-object v1, p0, LBanks/CFontBank;->handleToIndex:[S

    aput-short v5, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 115
    :cond_5
    :goto_4
    iget p1, p0, LBanks/CFontBank;->nFonts:I

    if-ge v0, p1, :cond_6

    .line 117
    iget-object p1, p0, LBanks/CFontBank;->handleToIndex:[S

    iget-object v1, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    aget-object v1, v1, v0

    iget-short v1, v1, LBanks/CFont;->handle:S

    int-to-short v2, v0

    aput-short v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 119
    :cond_6
    iget p1, p0, LBanks/CFontBank;->maxHandlesReel:I

    iput p1, p0, LBanks/CFontBank;->maxHandlesTotal:I

    .line 122
    invoke-virtual {p0}, LBanks/CFontBank;->resetToLoad()V

    return-void
.end method

.method public preLoad(LServices/CFile;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    const/4 v1, 0x0

    .line 50
    iput v1, p0, LBanks/CFontBank;->maxHandlesReel:I

    .line 51
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v2

    int-to-long v2, v2

    .line 52
    new-instance v4, LBanks/CFont;

    invoke-direct {v4}, LBanks/CFont;-><init>()V

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_0

    .line 55
    invoke-virtual {v4, p1}, LBanks/CFont;->loadHandle(LServices/CFile;)V

    .line 56
    iget v6, p0, LBanks/CFontBank;->maxHandlesReel:I

    iget-short v7, v4, LBanks/CFont;->handle:S

    add-int/lit8 v7, v7, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, p0, LBanks/CFontBank;->maxHandlesReel:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {p1, v2, v3}, LServices/CFile;->seek(J)V

    .line 59
    iget v2, p0, LBanks/CFontBank;->maxHandlesReel:I

    new-array v2, v2, [I

    iput-object v2, p0, LBanks/CFontBank;->offsetsToFonts:[I

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_1

    .line 62
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v3

    int-to-long v5, v3

    .line 63
    invoke-virtual {v4, p1}, LBanks/CFont;->loadHandle(LServices/CFile;)V

    .line 64
    iget-object v3, p0, LBanks/CFontBank;->offsetsToFonts:[I

    iget-short v7, v4, LBanks/CFont;->handle:S

    long-to-int v6, v5

    aput v6, v3, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 66
    :cond_1
    iget p1, p0, LBanks/CFontBank;->maxHandlesReel:I

    new-array p1, p1, [S

    iput-object p1, p0, LBanks/CFontBank;->useCount:[S

    .line 67
    invoke-virtual {p0}, LBanks/CFontBank;->resetToLoad()V

    const/4 p1, 0x0

    .line 68
    iput-object p1, p0, LBanks/CFontBank;->handleToIndex:[S

    .line 69
    iget v0, p0, LBanks/CFontBank;->maxHandlesReel:I

    iput v0, p0, LBanks/CFontBank;->maxHandlesTotal:I

    .line 70
    iput v1, p0, LBanks/CFontBank;->nFonts:I

    .line 71
    iput-object p1, p0, LBanks/CFontBank;->fonts:[LBanks/CFont;

    return-void
.end method

.method public resetToLoad()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 151
    :goto_0
    iget v2, p0, LBanks/CFontBank;->maxHandlesReel:I

    if-ge v1, v2, :cond_0

    .line 153
    iget-object v2, p0, LBanks/CFontBank;->useCount:[S

    aput-short v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setToLoad(S)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 161
    iget-object p1, p0, LBanks/CFontBank;->nullFont:LBanks/CFont;

    if-nez p1, :cond_0

    .line 163
    new-instance p1, LBanks/CFont;

    invoke-direct {p1}, LBanks/CFont;-><init>()V

    iput-object p1, p0, LBanks/CFontBank;->nullFont:LBanks/CFont;

    .line 164
    invoke-virtual {p1}, LBanks/CFont;->createDefaultFont()V

    :cond_0
    return-void

    .line 168
    :cond_1
    iget-object v0, p0, LBanks/CFontBank;->useCount:[S

    aget-short v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    aput-short v1, v0, p1

    return-void
.end method
