.class public LParams/PARAM_STRING;
.super LParams/CParam;
.source "PARAM_STRING.java"


# instance fields
.field public string:Ljava/lang/String;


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

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LParams/PARAM_STRING;->string:Ljava/lang/String;

    return-void
.end method
