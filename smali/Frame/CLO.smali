.class public LFrame/CLO;
.super Ljava/lang/Object;
.source "CLO.java"


# static fields
.field public static final PARENT_FRAME:S = 0x1s

.field public static final PARENT_FRAMEITEM:S = 0x2s

.field public static final PARENT_NONE:S = 0x0s

.field public static final PARENT_QUALIFIER:S = 0x3s


# instance fields
.field public loHandle:S

.field public loLayer:S

.field public loOiHandle:S

.field public loParentType:S

.field public loSpr:[LSprites/CSprite;

.field public loType:S

.field public loValue:S

.field public loX:I

.field public loY:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [LSprites/CSprite;

    .line 47
    iput-object v1, p0, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 51
    iget-object v2, p0, LFrame/CLO;->loSpr:[LSprites/CSprite;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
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

    .line 56
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LFrame/CLO;->loHandle:S

    .line 57
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LFrame/CLO;->loOiHandle:S

    .line 58
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLO;->loX:I

    .line 59
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLO;->loY:I

    .line 60
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LFrame/CLO;->loParentType:S

    .line 61
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LFrame/CLO;->loValue:S

    .line 62
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result v0

    iput-short v0, p0, LFrame/CLO;->loLayer:S

    const/4 v0, 0x2

    .line 63
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    return-void
.end method
