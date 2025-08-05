.class public LParams/PARAM_INT;
.super LParams/CParam;
.source "PARAM_INT.java"


# instance fields
.field public value:I

.field public value2:I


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

    .line 35
    iget-object p1, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LParams/PARAM_INT;->value:I

    const/4 p1, 0x0

    .line 36
    iput p1, p0, LParams/PARAM_INT;->value2:I

    return-void
.end method
