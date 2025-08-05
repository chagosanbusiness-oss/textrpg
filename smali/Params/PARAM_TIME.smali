.class public LParams/PARAM_TIME;
.super LParams/CParam;
.source "PARAM_TIME.java"


# instance fields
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

    .line 35
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_TIME;->timer:I

    .line 36
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LParams/PARAM_TIME;->loops:I

    return-void
.end method
