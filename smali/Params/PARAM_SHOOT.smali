.class public LParams/PARAM_SHOOT;
.super LParams/CCreate;
.source "PARAM_SHOOT.java"


# instance fields
.field public shtSpeed:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CCreate;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 2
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

    iput-short v0, p0, LParams/PARAM_SHOOT;->posOINUMParent:S

    .line 35
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posFlags:S

    .line 36
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posX:S

    .line 37
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posY:S

    .line 38
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posSlope:S

    .line 39
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posAngle:S

    .line 40
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_SHOOT;->posDir:I

    .line 41
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posTypeParent:S

    .line 42
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posOiList:S

    .line 43
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->posLayer:S

    .line 44
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->cdpHFII:S

    .line 45
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_SHOOT;->cdpOi:S

    .line 46
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    .line 47
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_SHOOT;->shtSpeed:S

    return-void
.end method
