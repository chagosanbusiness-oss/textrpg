.class public LBanks/CFont;
.super Ljava/lang/Object;
.source "CFont.java"


# instance fields
.field public font:Landroid/graphics/Typeface;

.field public handle:S

.field public lfFaceName:Ljava/lang/String;

.field public lfHeight:I

.field public lfItalic:B

.field public lfStrikeOut:B

.field public lfUnderline:B

.field public lfWeight:I

.field public lfWidth:I

.field public useCount:S


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-short v0, p0, LBanks/CFont;->useCount:S

    .line 33
    iput-short v0, p0, LBanks/CFont;->handle:S

    .line 34
    iput v0, p0, LBanks/CFont;->lfHeight:I

    .line 35
    iput v0, p0, LBanks/CFont;->lfWidth:I

    .line 36
    iput v0, p0, LBanks/CFont;->lfWeight:I

    .line 37
    iput-byte v0, p0, LBanks/CFont;->lfItalic:B

    .line 38
    iput-byte v0, p0, LBanks/CFont;->lfUnderline:B

    .line 39
    iput-byte v0, p0, LBanks/CFont;->lfStrikeOut:B

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    .line 41
    iput-object v0, p0, LBanks/CFont;->font:Landroid/graphics/Typeface;

    return-void
.end method

.method public static createFromFontInfo(LServices/CFontInfo;)LBanks/CFont;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    .line 143
    new-instance v0, LBanks/CFont;

    invoke-direct {v0}, LBanks/CFont;-><init>()V

    .line 144
    iget v1, p0, LServices/CFontInfo;->lfHeight:I

    iput v1, v0, LBanks/CFont;->lfHeight:I

    .line 145
    iget v1, p0, LServices/CFontInfo;->lfWeight:I

    iput v1, v0, LBanks/CFont;->lfWeight:I

    .line 146
    iget-byte v1, p0, LServices/CFontInfo;->lfItalic:B

    iput-byte v1, v0, LBanks/CFont;->lfItalic:B

    .line 147
    iget-byte v1, p0, LServices/CFontInfo;->lfUnderline:B

    iput-byte v1, v0, LBanks/CFont;->lfUnderline:B

    .line 148
    iget-byte v1, p0, LServices/CFontInfo;->lfStrikeOut:B

    iput-byte v1, v0, LBanks/CFont;->lfStrikeOut:B

    .line 149
    iget-object p0, p0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    iput-object p0, v0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public createDefaultFont()V
    .locals 1

    const/16 v0, 0xc

    .line 155
    iput v0, p0, LBanks/CFont;->lfHeight:I

    const/16 v0, 0x190

    .line 156
    iput v0, p0, LBanks/CFont;->lfWeight:I

    const/4 v0, 0x0

    .line 157
    iput-byte v0, p0, LBanks/CFont;->lfItalic:B

    .line 158
    iput-byte v0, p0, LBanks/CFont;->lfUnderline:B

    .line 159
    iput-byte v0, p0, LBanks/CFont;->lfStrikeOut:B

    const-string v0, "Arial"

    .line 160
    iput-object v0, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    return-void
.end method

.method public createFont()Landroid/graphics/Typeface;
    .locals 5

    .line 99
    iget-object v0, p0, LBanks/CFont;->font:Landroid/graphics/Typeface;

    if-nez v0, :cond_5

    const-string v0, "Creating font..."

    .line 101
    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    const-string v1, "Arial"

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    const-string v2, "Tahoma"

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :cond_1
    const/4 v1, 0x0

    .line 109
    iget-byte v2, p0, LBanks/CFont;->lfItalic:B

    const/16 v3, 0x1f4

    if-eqz v2, :cond_2

    iget v4, p0, LBanks/CFont;->lfWeight:I

    if-lt v4, v3, :cond_2

    const/4 v1, 0x3

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    const/4 v1, 0x2

    .line 119
    :cond_3
    iget v2, p0, LBanks/CFont;->lfWeight:I

    if-lt v2, v3, :cond_4

    const/4 v1, 0x1

    .line 124
    :cond_4
    :goto_0
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, LBanks/CFont;->font:Landroid/graphics/Typeface;

    .line 126
    :cond_5
    iget-object v0, p0, LBanks/CFont;->font:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public getFontInfo()LServices/CFontInfo;
    .locals 3

    .line 131
    new-instance v0, LServices/CFontInfo;

    invoke-direct {v0}, LServices/CFontInfo;-><init>()V

    .line 132
    iget v1, p0, LBanks/CFont;->lfHeight:I

    iput v1, v0, LServices/CFontInfo;->lfHeight:I

    .line 133
    iget v1, p0, LBanks/CFont;->lfWeight:I

    iput v1, v0, LServices/CFontInfo;->lfWeight:I

    .line 134
    iget-byte v1, p0, LBanks/CFont;->lfItalic:B

    iput-byte v1, v0, LServices/CFontInfo;->lfItalic:B

    .line 135
    iget-byte v1, p0, LBanks/CFont;->lfUnderline:B

    iput-byte v1, v0, LServices/CFontInfo;->lfUnderline:B

    .line 136
    iget-byte v1, p0, LBanks/CFont;->lfStrikeOut:B

    iput-byte v1, v0, LServices/CFontInfo;->lfStrikeOut:B

    .line 137
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, LServices/CFontInfo;->lfFaceName:Ljava/lang/String;

    return-object v0
.end method

.method public load(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 62
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, LBanks/CFont;->handle:S

    const/16 v0, 0xc

    .line 63
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 65
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 66
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LBanks/CFont;->lfHeight:I

    if-gez v2, :cond_0

    neg-int v2, v2

    .line 69
    iput v2, p0, LBanks/CFont;->lfHeight:I

    .line 71
    :cond_0
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LBanks/CFont;->lfWidth:I

    .line 72
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    .line 73
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    .line 74
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LBanks/CFont;->lfWeight:I

    .line 75
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v2

    iput-byte v2, p0, LBanks/CFont;->lfItalic:B

    .line 76
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v2

    iput-byte v2, p0, LBanks/CFont;->lfUnderline:B

    .line 77
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v2

    iput-byte v2, p0, LBanks/CFont;->lfStrikeOut:B

    .line 78
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    .line 79
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    .line 80
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    .line 81
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    .line 82
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    .line 83
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, LBanks/CFont;->lfFaceName:Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, LServices/CFile;->unicode()Z

    move-result v2

    if-nez v2, :cond_1

    const-wide/16 v2, 0x3c

    add-long/2addr v0, v2

    .line 88
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x5c

    add-long/2addr v0, v2

    .line 92
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    :goto_0
    const/4 p1, 0x0

    .line 94
    iput-object p1, p0, LBanks/CFont;->font:Landroid/graphics/Typeface;

    return-void
.end method

.method public loadHandle(LServices/CFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, LBanks/CFont;->handle:S

    .line 50
    invoke-virtual {p1}, LServices/CFile;->unicode()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x48

    .line 52
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    goto :goto_0

    :cond_0
    const/16 v0, 0x68

    .line 56
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    :goto_0
    return-void
.end method
