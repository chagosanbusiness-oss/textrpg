.class public LOI/CDefTexts;
.super LOI/CDefObject;
.source "CDefTexts.java"


# instance fields
.field public otCx:I

.field public otCy:I

.field public otNumberOfText:I

.field public otTexts:[LOI/CDefText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, LOI/CDefObject;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 2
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

    const/4 v0, 0x0

    .line 65
    :goto_0
    iget v1, p0, LOI/CDefTexts;->otNumberOfText:I

    if-ge v0, v1, :cond_0

    .line 67
    iget-object v1, p0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2}, LOI/CDefText;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 41
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x4

    .line 42
    invoke-virtual {p1, v2}, LServices/CFile;->skipBytes(I)I

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LOI/CDefTexts;->otCx:I

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LOI/CDefTexts;->otCy:I

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LOI/CDefTexts;->otNumberOfText:I

    .line 47
    new-array v3, v2, [LOI/CDefText;

    iput-object v3, p0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    .line 48
    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 50
    :goto_0
    iget v5, p0, LOI/CDefTexts;->otNumberOfText:I

    if-ge v4, v5, :cond_0

    .line 52
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 54
    :cond_0
    :goto_1
    iget v4, p0, LOI/CDefTexts;->otNumberOfText:I

    if-ge v3, v4, :cond_1

    .line 56
    iget-object v4, p0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    new-instance v5, LOI/CDefText;

    invoke-direct {v5}, LOI/CDefText;-><init>()V

    aput-object v5, v4, v3

    .line 57
    aget v4, v2, v3

    int-to-long v4, v4

    add-long/2addr v4, v0

    invoke-virtual {p1, v4, v5}, LServices/CFile;->seek(J)V

    .line 58
    iget-object v4, p0, LOI/CDefTexts;->otTexts:[LOI/CDefText;

    aget-object v4, v4, v3

    invoke-virtual {v4, p1}, LOI/CDefText;->load(LServices/CFile;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
