.class public LExtensions/CExtLoader;
.super Ljava/lang/Object;
.source "CExtLoader.java"


# static fields
.field public static final KPX_BASE:I = 0x20


# instance fields
.field app:LApplication/CRunApp;

.field extMaxHandles:I

.field extensions:[LExtensions/CExtLoad;

.field numOfConditions:[S


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "a"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    .line 39
    iput-object p1, p0, LExtensions/CExtLoader;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public getNumberOfConditions(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    add-int/lit8 p1, p1, -0x20

    .line 81
    iget-object v0, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 83
    iget-object v0, p0, LExtensions/CExtLoader;->numOfConditions:[S

    aget-short p1, v0, p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public loadList(LServices/CFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 43
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v1

    iput v1, p0, LExtensions/CExtLoader;->extMaxHandles:I

    .line 46
    new-array v2, v1, [LExtensions/CExtLoad;

    iput-object v2, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    .line 47
    new-array v1, v1, [S

    iput-object v1, p0, LExtensions/CExtLoader;->numOfConditions:[S

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 49
    :goto_0
    iget v3, p0, LExtensions/CExtLoader;->extMaxHandles:I

    if-ge v2, v3, :cond_0

    .line 51
    iget-object v3, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    const/4 v4, 0x0

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v1, v0, :cond_2

    .line 56
    new-instance v2, LExtensions/CExtLoad;

    invoke-direct {v2}, LExtensions/CExtLoad;-><init>()V

    .line 57
    invoke-virtual {v2, p1}, LExtensions/CExtLoad;->loadInfo(LServices/CFile;)V

    .line 59
    invoke-virtual {v2}, LExtensions/CExtLoad;->loadRunObject()LExtensions/CRunExtension;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 63
    iget-object v4, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    iget-short v5, v2, LExtensions/CExtLoad;->handle:S

    aput-object v2, v4, v5

    .line 64
    iget-object v4, p0, LExtensions/CExtLoader;->numOfConditions:[S

    iget-short v2, v2, LExtensions/CExtLoad;->handle:S

    invoke-virtual {v3}, LExtensions/CRunExtension;->getNumberOfConditions()I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v4, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public loadRunObject(I)LExtensions/CRunExtension;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    add-int/lit8 p1, p1, -0x20

    .line 72
    iget-object v0, p0, LExtensions/CExtLoader;->extensions:[LExtensions/CExtLoad;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 74
    aget-object p1, v0, p1

    invoke-virtual {p1}, LExtensions/CExtLoad;->loadRunObject()LExtensions/CRunExtension;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
