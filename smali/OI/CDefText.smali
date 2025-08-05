.class public LOI/CDefText;
.super Ljava/lang/Object;
.source "CDefText.java"


# static fields
.field public static final TSF_CORRECT:S = 0x100s

.field public static final TSF_HALIGN:S = 0xfs

.field public static final TSF_HCENTER:S = 0x1s

.field public static final TSF_LEFT:S = 0x0s

.field public static final TSF_RELIEF:S = 0x200s

.field public static final TSF_RIGHT:S = 0x2s

.field public static final TSF_VCENTER:S = 0x4s


# instance fields
.field public tsColor:I

.field public tsFlags:S

.field public tsFont:S

.field public tsText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    if-eqz p2, :cond_0

    .line 57
    iget-short p1, p0, LOI/CDefText;->tsFont:S

    invoke-interface {p2, p1}, LBanks/IEnum;->enumerate(S)S

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 60
    iput-short p1, p0, LOI/CDefText;->tsFont:S

    :cond_0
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

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefText;->tsFont:S

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LOI/CDefText;->tsFlags:S

    .line 50
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result v0

    iput v0, p0, LOI/CDefText;->tsColor:I

    .line 51
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LOI/CDefText;->tsText:Ljava/lang/String;

    return-void
.end method
