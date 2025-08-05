.class public LValues/CDefValues;
.super Ljava/lang/Object;
.source "CDefValues.java"


# instance fields
.field flags:I

.field nValues:S

.field values:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "initFlags"
        }
    .end annotation

    .line 39
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LValues/CDefValues;->nValues:S

    .line 40
    new-array v0, v0, [I

    iput-object v0, p0, LValues/CDefValues;->values:[I

    const/4 v0, 0x0

    .line 41
    iput v0, p0, LValues/CDefValues;->flags:I

    .line 43
    :goto_0
    iget-short v1, p0, LValues/CDefValues;->nValues:S

    if-ge v0, v1, :cond_0

    .line 45
    iget-object v1, p0, LValues/CDefValues;->values:[I

    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 48
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LValues/CDefValues;->flags:I

    :cond_1
    return-void
.end method
