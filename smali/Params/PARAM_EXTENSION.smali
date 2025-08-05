.class public LParams/PARAM_EXTENSION;
.super LParams/CParam;
.source "PARAM_EXTENSION.java"


# instance fields
.field public data:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, LParams/PARAM_EXTENSION;->data:[B

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 34
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    .line 35
    iget-object v1, p1, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, LServices/CFile;->skipBytes(I)I

    const/4 v1, 0x6

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 38
    new-array v0, v0, [B

    iput-object v0, p0, LParams/PARAM_EXTENSION;->data:[B

    .line 39
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    iget-object v0, p0, LParams/PARAM_EXTENSION;->data:[B

    invoke-virtual {p1, v0}, LServices/CFile;->read([B)I

    :cond_0
    return-void
.end method
