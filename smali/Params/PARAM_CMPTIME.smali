.class public LParams/PARAM_CMPTIME;
.super LParams/CParam;
.source "PARAM_CMPTIME.java"


# instance fields
.field public comparaison:S

.field public loops:I

.field public timer:I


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

    .line 36
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_CMPTIME;->timer:I

    .line 37
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_CMPTIME;->loops:I

    .line 38
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_CMPTIME;->comparaison:S

    return-void
.end method
