.class public LServices/CRect;
.super Ljava/lang/Object;
.source "CRect.java"


# instance fields
.field public bottom:I

.field public left:I

.field public right:I

.field public top:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, LServices/CRect;->left:I

    .line 28
    iput v0, p0, LServices/CRect;->top:I

    .line 29
    iput v0, p0, LServices/CRect;->right:I

    .line 30
    iput v0, p0, LServices/CRect;->bottom:I

    return-void
.end method


# virtual methods
.method public copyRect(LServices/CRect;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "srce"
        }
    .end annotation

    .line 46
    iget v0, p1, LServices/CRect;->left:I

    iput v0, p0, LServices/CRect;->left:I

    .line 47
    iget v0, p1, LServices/CRect;->right:I

    iput v0, p0, LServices/CRect;->right:I

    .line 48
    iget v0, p1, LServices/CRect;->top:I

    iput v0, p0, LServices/CRect;->top:I

    .line 49
    iget p1, p1, LServices/CRect;->bottom:I

    iput p1, p0, LServices/CRect;->bottom:I

    return-void
.end method

.method public inflateRect(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dx",
            "dy"
        }
    .end annotation

    .line 75
    iget v0, p0, LServices/CRect;->left:I

    sub-int/2addr v0, p1

    iput v0, p0, LServices/CRect;->left:I

    .line 76
    iget v0, p0, LServices/CRect;->top:I

    sub-int/2addr v0, p2

    iput v0, p0, LServices/CRect;->top:I

    .line 77
    iget v1, p0, LServices/CRect;->right:I

    add-int/2addr v1, p1

    iput v1, p0, LServices/CRect;->right:I

    add-int/2addr v0, p2

    .line 78
    iput v0, p0, LServices/CRect;->top:I

    return-void
.end method

.method public intersectRect(LServices/CRect;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rc"
        }
    .end annotation

    .line 63
    iget v0, p0, LServices/CRect;->left:I

    iget v1, p1, LServices/CRect;->left:I

    if-lt v0, v1, :cond_0

    iget v2, p1, LServices/CRect;->right:I

    if-lt v0, v2, :cond_3

    :cond_0
    iget v2, p0, LServices/CRect;->right:I

    if-lt v2, v1, :cond_1

    iget v3, p1, LServices/CRect;->right:I

    if-lt v2, v3, :cond_3

    :cond_1
    if-lt v1, v0, :cond_2

    if-lt v1, v2, :cond_3

    :cond_2
    iget v1, p1, LServices/CRect;->right:I

    if-lt v1, v0, :cond_8

    if-ge v1, v2, :cond_8

    .line 65
    :cond_3
    iget v0, p0, LServices/CRect;->top:I

    iget v1, p1, LServices/CRect;->top:I

    if-lt v0, v1, :cond_4

    iget v2, p1, LServices/CRect;->bottom:I

    if-lt v0, v2, :cond_7

    :cond_4
    iget v2, p0, LServices/CRect;->bottom:I

    if-lt v2, v1, :cond_5

    iget v3, p1, LServices/CRect;->bottom:I

    if-lt v2, v3, :cond_7

    :cond_5
    if-lt v1, v0, :cond_6

    if-lt v1, v2, :cond_7

    :cond_6
    iget p1, p1, LServices/CRect;->bottom:I

    if-lt p1, v0, :cond_8

    if-ge p1, v2, :cond_8

    :cond_7
    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public load(LServices/CFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 38
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LServices/CRect;->left:I

    .line 39
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LServices/CRect;->top:I

    .line 40
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LServices/CRect;->right:I

    .line 41
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result p1

    iput p1, p0, LServices/CRect;->bottom:I

    return-void
.end method

.method public ptInRect(II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "x",
            "y"
        }
    .end annotation

    .line 54
    iget v0, p0, LServices/CRect;->left:I

    if-lt p1, v0, :cond_0

    iget v0, p0, LServices/CRect;->right:I

    if-ge p1, v0, :cond_0

    iget p1, p0, LServices/CRect;->top:I

    if-lt p2, p1, :cond_0

    iget p1, p0, LServices/CRect;->bottom:I

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
