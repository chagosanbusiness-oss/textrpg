.class public LParams/PARAM_SHORT;
.super LParams/CParam;
.source "PARAM_SHORT.java"


# instance fields
.field public value:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 34
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput-short p1, p0, LParams/PARAM_SHORT;->value:S

    return-void
.end method
