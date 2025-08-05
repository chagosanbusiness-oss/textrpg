.class public LParams/PARAM_KEY;
.super LParams/CParam;
.source "PARAM_KEY.java"


# instance fields
.field public key:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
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

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    iput p1, p0, LParams/PARAM_KEY;->key:I

    .line 36
    invoke-static {p1}, LApplication/CKeyConvert;->getJavaKey(I)I

    move-result p1

    iput p1, p0, LParams/PARAM_KEY;->key:I

    return-void
.end method
