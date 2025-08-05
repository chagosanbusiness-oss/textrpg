.class public LMovements/CPathStep;
.super Ljava/lang/Object;
.source "CPathStep.java"


# instance fields
.field public mdCosinus:S

.field public mdDir:B

.field public mdDx:S

.field public mdDy:S

.field public mdLength:S

.field public mdName:Ljava/lang/String;

.field public mdPause:S

.field public mdSinus:S

.field public mdSpeed:B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, LMovements/CPathStep;->mdName:Ljava/lang/String;

    return-void
.end method


# virtual methods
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

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v0

    iput-byte v0, p0, LMovements/CPathStep;->mdSpeed:B

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readByte()B

    move-result v0

    iput-byte v0, p0, LMovements/CPathStep;->mdDir:B

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdDx:S

    .line 50
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdDy:S

    .line 51
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdCosinus:S

    .line 52
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdSinus:S

    .line 53
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdLength:S

    .line 54
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LMovements/CPathStep;->mdPause:S

    .line 55
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 57
    iput-object p1, p0, LMovements/CPathStep;->mdName:Ljava/lang/String;

    :cond_0
    return-void
.end method
