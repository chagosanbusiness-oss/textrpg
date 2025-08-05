.class public LParams/PARAM_PROGRAM;
.super LParams/CParam;
.source "PARAM_PROGRAM.java"


# static fields
.field public static final PRGFLAGS_HIDE:S = 0x2s

.field public static final PRGFLAGS_WAIT:S = 0x1s


# instance fields
.field public command:Ljava/lang/String;

.field public filename:Ljava/lang/String;

.field public flags:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 38
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LParams/PARAM_PROGRAM;->flags:S

    .line 39
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 40
    iget-object v2, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, LParams/PARAM_PROGRAM;->filename:Ljava/lang/String;

    .line 41
    iget-object v2, p1, LApplication/CRunApp;->file:LServices/CFile;

    const-wide/16 v3, 0x104

    add-long/2addr v0, v3

    invoke-virtual {v2, v0, v1}, LServices/CFile;->seek(J)V

    .line 42
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LParams/PARAM_PROGRAM;->command:Ljava/lang/String;

    return-void
.end method
