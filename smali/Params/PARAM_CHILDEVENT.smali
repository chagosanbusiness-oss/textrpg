.class public LParams/PARAM_CHILDEVENT;
.super LParams/CParam;
.source "PARAM_CHILDEVENT.java"


# instance fields
.field public evgOffsetList:I

.field public ois:[S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 36
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    const/4 v1, 0x0

    .line 37
    iput v1, p0, LParams/PARAM_CHILDEVENT;->evgOffsetList:I

    mul-int/lit8 v0, v0, 0x2

    .line 38
    new-array v2, v0, [S

    iput-object v2, p0, LParams/PARAM_CHILDEVENT;->ois:[S

    :goto_0
    if-ge v1, v0, :cond_0

    .line 40
    iget-object v2, p0, LParams/PARAM_CHILDEVENT;->ois:[S

    iget-object v3, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    aput-short v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 42
    :cond_0
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    return-void
.end method
