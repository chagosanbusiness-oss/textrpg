.class public LParams/PARAM_GROUPOINTER;
.super LParams/CParam;
.source "PARAM_GROUPOINTER.java"


# instance fields
.field public id:S

.field public pointer:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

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

    .line 35
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    .line 36
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_GROUPOINTER;->id:S

    return-void
.end method
