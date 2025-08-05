.class public LFrame/CLOList;
.super Ljava/lang/Object;
.source "CLOList.java"


# instance fields
.field public handleToIndex:[S

.field public list:[LFrame/CLO;

.field loFranIndex:I

.field public nIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public first_LevObj()LFrame/CLO;
    .locals 1

    const/4 v0, 0x0

    .line 92
    iput v0, p0, LFrame/CLOList;->loFranIndex:I

    .line 93
    invoke-virtual {p0}, LFrame/CLOList;->next_LevObj()LFrame/CLO;

    move-result-object v0

    return-object v0
.end method

.method public getLOFromHandle(S)LFrame/CLO;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    .line 66
    iget-object v0, p0, LFrame/CLOList;->handleToIndex:[S

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 67
    iget-object v1, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-short p1, v0, p1

    aget-object p1, v1, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLOFromIndex(S)LFrame/CLO;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 62
    iget-object v0, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public load(LApplication/CRunApp;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 41
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLOList;->nIndex:I

    .line 42
    new-array v0, v0, [LFrame/CLO;

    iput-object v0, p0, LFrame/CLOList;->list:[LFrame/CLO;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 45
    :goto_0
    iget v3, p0, LFrame/CLOList;->nIndex:I

    if-ge v1, v3, :cond_1

    .line 47
    iget-object v3, p0, LFrame/CLOList;->list:[LFrame/CLO;

    new-instance v4, LFrame/CLO;

    invoke-direct {v4}, LFrame/CLO;-><init>()V

    aput-object v4, v3, v1

    .line 48
    iget-object v3, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v3, v3, v1

    iget-object v4, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3, v4}, LFrame/CLO;->load(LServices/CFile;)V

    .line 49
    iget-object v3, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v3, v3, v1

    iget-short v3, v3, LFrame/CLO;->loHandle:S

    add-int/lit8 v3, v3, 0x1

    if-le v3, v2, :cond_0

    .line 50
    iget-object v2, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v2, v2, v1

    iget-short v2, v2, LFrame/CLO;->loHandle:S

    add-int/lit8 v2, v2, 0x1

    int-to-short v2, v2

    .line 51
    :cond_0
    iget-object v3, p1, LApplication/CRunApp;->OIList:LOI/COIList;

    iget-object v4, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v4, v4, v1

    iget-short v4, v4, LFrame/CLO;->loOiHandle:S

    invoke-virtual {v3, v4}, LOI/COIList;->getOIFromHandle(S)LOI/COI;

    move-result-object v3

    .line 52
    iget-object v4, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v4, v4, v1

    iget-short v3, v3, LOI/COI;->oiType:S

    iput-short v3, v4, LFrame/CLO;->loType:S

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 54
    :cond_1
    new-array p1, v2, [S

    iput-object p1, p0, LFrame/CLOList;->handleToIndex:[S

    .line 55
    :goto_1
    iget p1, p0, LFrame/CLOList;->nIndex:I

    if-ge v0, p1, :cond_2

    .line 57
    iget-object p1, p0, LFrame/CLOList;->handleToIndex:[S

    iget-object v1, p0, LFrame/CLOList;->list:[LFrame/CLO;

    aget-object v1, v1, v0

    iget-short v1, v1, LFrame/CLO;->loHandle:S

    int-to-short v2, v0

    aput-short v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public next_LevObj()LFrame/CLO;
    .locals 3

    .line 77
    iget v0, p0, LFrame/CLOList;->loFranIndex:I

    iget v1, p0, LFrame/CLOList;->nIndex:I

    if-ge v0, v1, :cond_2

    .line 81
    :cond_0
    iget-object v0, p0, LFrame/CLOList;->list:[LFrame/CLO;

    iget v1, p0, LFrame/CLOList;->loFranIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, LFrame/CLOList;->loFranIndex:I

    aget-object v0, v0, v1

    .line 82
    iget-short v1, v0, LFrame/CLO;->loType:S

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    return-object v0

    .line 84
    :cond_1
    iget v0, p0, LFrame/CLOList;->loFranIndex:I

    iget v1, p0, LFrame/CLOList;->nIndex:I

    if-lt v0, v1, :cond_0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method
