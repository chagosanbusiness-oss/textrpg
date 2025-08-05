.class public LTransitions/CTransitionData;
.super Ljava/lang/Object;
.source "CTransitionData.java"


# static fields
.field public static final TRFLAG_COLOR:I = 0x1


# instance fields
.field public dataOffset:I

.field public dllName:Ljava/lang/String;

.field public transColor:I

.field public transDuration:I

.field public transFlags:I

.field public transID:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 41
    invoke-virtual {p1}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x4

    .line 43
    invoke-virtual {p1, v2}, LServices/CFile;->skipBytes(I)I

    .line 44
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LTransitions/CTransitionData;->transID:I

    .line 45
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LTransitions/CTransitionData;->transDuration:I

    .line 46
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    iput v2, p0, LTransitions/CTransitionData;->transFlags:I

    .line 47
    invoke-virtual {p1}, LServices/CFile;->readAColor()I

    move-result v2

    iput v2, p0, LTransitions/CTransitionData;->transColor:I

    .line 49
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v2

    .line 50
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v3

    int-to-long v4, v2

    add-long/2addr v4, v0

    .line 51
    invoke-virtual {p1, v4, v5}, LServices/CFile;->seek(J)V

    .line 52
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LTransitions/CTransitionData;->dllName:Ljava/lang/String;

    const/16 v2, 0x2e

    .line 53
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 54
    iget-object v2, p0, LTransitions/CTransitionData;->dllName:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LTransitions/CTransitionData;->dllName:Ljava/lang/String;

    int-to-long v2, v3

    add-long/2addr v0, v2

    long-to-int p1, v0

    .line 56
    iput p1, p0, LTransitions/CTransitionData;->dataOffset:I

    return-void
.end method
