.class public LParams/PARAM_OBJECT;
.super LParams/CParam;
.source "PARAM_OBJECT.java"


# instance fields
.field public oi:S

.field public oiList:S

.field public type:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 38
    :try_start_0
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_OBJECT;->oiList:S

    .line 39
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_OBJECT;->oi:S

    .line 40
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_OBJECT;->type:S
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
