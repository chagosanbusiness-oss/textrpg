.class public LOI/CDefCounter;
.super LOI/CDefObject;
.source "CDefCounter.java"


# instance fields
.field public ctInit:I

.field public ctMaxi:I

.field public ctMini:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, LOI/CDefObject;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 0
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

    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    const/4 v0, 0x2

    .line 40
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 41
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/CDefCounter;->ctInit:I

    .line 42
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/CDefCounter;->ctMini:I

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LOI/CDefCounter;->ctMaxi:I

    return-void
.end method
