.class public LMovements/CMoveDefPath;
.super LMovements/CMoveDef;
.source "CMoveDefPath.java"


# instance fields
.field public mtLoop:B

.field public mtMaxSpeed:S

.field public mtMinSpeed:S

.field public mtNumber:S

.field public mtRepos:B

.field public mtReverse:B

.field public steps:[LMovements/CPathStep;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, LMovements/CMoveDef;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;I)V
    .locals 4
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

    iput-short p2, p0, LMovements/CMoveDefPath;->mtNumber:S

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPath;->mtMinSpeed:S

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p2

    iput-short p2, p0, LMovements/CMoveDefPath;->mtMaxSpeed:S

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result p2

    iput-byte p2, p0, LMovements/CMoveDefPath;->mtLoop:B

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result p2

    iput-byte p2, p0, LMovements/CMoveDefPath;->mtRepos:B

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result p2

    iput-byte p2, p0, LMovements/CMoveDefPath;->mtReverse:B

    const/4 p2, 0x1

    .line 50
    invoke-virtual {p1, p2}, LServices/CFile;->skipBytes(I)I

    .line 52
    iget-short p2, p0, LMovements/CMoveDefPath;->mtNumber:S

    new-array p2, p2, [LMovements/CPathStep;

    iput-object p2, p0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    const/4 p2, 0x0

    .line 55
    :goto_0
    iget-short v0, p0, LMovements/CMoveDefPath;->mtNumber:S

    if-ge p2, v0, :cond_0

    .line 57
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 58
    iget-object v2, p0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    new-instance v3, LMovements/CPathStep;

    invoke-direct {v3}, LMovements/CPathStep;-><init>()V

    aput-object v3, v2, p2

    .line 59
    invoke-virtual {p1}, LServices/CFile;->readUnsignedByte()I

    .line 60
    invoke-virtual {p1}, LServices/CFile;->readUnsignedByte()I

    move-result v2

    .line 61
    iget-object v3, p0, LMovements/CMoveDefPath;->steps:[LMovements/CPathStep;

    aget-object v3, v3, p2

    invoke-virtual {v3, p1}, LMovements/CPathStep;->load(LServices/CFile;)V

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 62
    invoke-virtual {p1, v0, v1}, LServices/CFile;->seek(J)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
