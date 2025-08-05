.class public LOI/CDefCCA;
.super LOI/CDefObject;
.source "CDefCCA.java"


# instance fields
.field public odCx:I

.field public odCy:I

.field public odNStartFrame:S

.field public odName:Ljava/lang/String;

.field public odOptions:I

.field public odVersion:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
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

    const/4 v0, 0x4

    .line 44
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/CDefCCA;->odCx:I

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/CDefCCA;->odCy:I

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCCA;->odVersion:S

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefCCA;->odNStartFrame:S

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LOI/CDefCCA;->odOptions:I

    const/16 v0, 0x8

    .line 50
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    .line 51
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LOI/CDefCCA;->odName:Ljava/lang/String;

    return-void
.end method
