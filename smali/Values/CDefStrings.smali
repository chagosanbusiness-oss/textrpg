.class public LValues/CDefStrings;
.super Ljava/lang/Object;
.source "CDefStrings.java"


# instance fields
.field nStrings:S

.field strings:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 38
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LValues/CDefStrings;->nStrings:S

    .line 39
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, LValues/CDefStrings;->strings:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    :goto_0
    iget-short v1, p0, LValues/CDefStrings;->nStrings:S

    if-ge v0, v1, :cond_0

    .line 43
    iget-object v1, p0, LValues/CDefStrings;->strings:[Ljava/lang/String;

    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
