.class public LAnimations/CAnimDir;
.super Ljava/lang/Object;
.source "CAnimDir.java"


# instance fields
.field public adFrames:[S

.field public adMaxSpeed:B

.field public adMinSpeed:B

.field public adNumberOfFrame:S

.field public adRepeat:S

.field public adRepeatFrame:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enumImages"
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    :goto_0
    iget-short v1, p0, LAnimations/CAnimDir;->adNumberOfFrame:S

    if-ge v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 64
    iget-object v1, p0, LAnimations/CAnimDir;->adFrames:[S

    aget-short v1, v1, v0

    invoke-interface {p1, v1}, LBanks/IEnum;->enumerate(S)S

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 67
    iget-object v2, p0, LAnimations/CAnimDir;->adFrames:[S

    aput-short v1, v2, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v0

    iput-byte v0, p0, LAnimations/CAnimDir;->adMinSpeed:B

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v0

    iput-byte v0, p0, LAnimations/CAnimDir;->adMaxSpeed:B

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LAnimations/CAnimDir;->adRepeat:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LAnimations/CAnimDir;->adRepeatFrame:S

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LAnimations/CAnimDir;->adNumberOfFrame:S

    .line 49
    new-array v0, v0, [S

    iput-object v0, p0, LAnimations/CAnimDir;->adFrames:[S

    const/4 v0, 0x0

    .line 51
    :goto_0
    iget-short v1, p0, LAnimations/CAnimDir;->adNumberOfFrame:S

    if-ge v0, v1, :cond_0

    .line 53
    iget-object v1, p0, LAnimations/CAnimDir;->adFrames:[S

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v2

    aput-short v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
