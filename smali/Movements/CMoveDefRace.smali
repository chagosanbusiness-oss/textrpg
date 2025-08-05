.class public LMovements/CMoveDefRace;
.super LMovements/CMoveDef;
.source "CMoveDefRace.java"


# instance fields
.field public mrAcc:S

.field public mrAngles:S

.field public mrBounceMult:S

.field public mrDec:S

.field public mrOkReverse:S

.field public mrRot:S

.field public mrSpeed:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, LMovements/CMoveDef;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "length"
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrSpeed:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrAcc:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrDec:S

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrRot:S

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrBounceMult:S

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefRace;->mrAngles:S

    .line 50
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LMovements/CMoveDefRace;->mrOkReverse:S

    return-void
.end method
