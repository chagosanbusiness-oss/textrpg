.class public LMovements/CMoveDefExtension;
.super LMovements/CMoveDef;
.source "CMoveDefExtension.java"


# instance fields
.field public data:[B

.field public isPhysics:Z

.field public moduleName:Ljava/lang/String;

.field public mvtID:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, LMovements/CMoveDef;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, LMovements/CMoveDefExtension;->isPhysics:Z

    return-void
.end method


# virtual methods
.method public load(LServices/CFile;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "length"
        }
    .end annotation

    const/16 v0, 0xe

    .line 41
    invoke-virtual {p1, v0}, LServices/CFile;->skipBytes(I)I

    sub-int/2addr p2, v0

    .line 42
    new-array p2, p2, [B

    iput-object p2, p0, LMovements/CMoveDefExtension;->data:[B

    .line 43
    invoke-virtual {p1, p2}, LServices/CFile;->read([B)I

    return-void
.end method

.method public setModuleName(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "id"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    .line 48
    iput p2, p0, LMovements/CMoveDefExtension;->mvtID:I

    const-string p1, "box2d8directions"

    .line 50
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dspring"

    .line 51
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dspaceship"

    .line 52
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dstatic"

    .line 53
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dracecar"

    .line 54
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2daxial"

    .line 55
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dplatform"

    .line 56
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dbouncingball"

    .line 57
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, LMovements/CMoveDefExtension;->moduleName:Ljava/lang/String;

    const-string p2, "box2dbackground"

    .line 58
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    .line 60
    iput-boolean p1, p0, LMovements/CMoveDefExtension;->isPhysics:Z

    :cond_1
    return-void
.end method
