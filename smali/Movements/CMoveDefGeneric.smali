.class public LMovements/CMoveDefGeneric;
.super LMovements/CMoveDef;
.source "CMoveDefGeneric.java"


# instance fields
.field public mgAcc:S

.field public mgBounceMult:S

.field public mgDec:S

.field public mgDir:I

.field public mgSpeed:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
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

    .line 42
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefGeneric;->mgSpeed:S

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefGeneric;->mgAcc:S

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefGeneric;->mgDec:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefGeneric;->mgBounceMult:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LMovements/CMoveDefGeneric;->mgDir:I

    return-void
.end method
