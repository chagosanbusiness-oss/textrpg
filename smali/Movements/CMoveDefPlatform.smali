.class public LMovements/CMoveDefPlatform;
.super LMovements/CMoveDef;
.source "CMoveDefPlatform.java"


# instance fields
.field public mpAcc:S

.field public mpDec:S

.field public mpGravity:S

.field public mpJump:S

.field public mpJumpControl:S

.field public mpSpeed:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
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

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPlatform;->mpSpeed:S

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPlatform;->mpAcc:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPlatform;->mpDec:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPlatform;->mpJumpControl:S

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPlatform;->mpGravity:S

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LMovements/CMoveDefPlatform;->mpJump:S

    return-void
.end method
