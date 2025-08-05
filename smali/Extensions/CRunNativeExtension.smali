.class public LExtensions/CRunNativeExtension;
.super LExtensions/CRunExtension;
.source "CRunNativeExtension.java"


# instance fields
.field private extName:Ljava/lang/String;

.field private handle:J


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "extName"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    .line 41
    iput-object p1, p0, LExtensions/CRunNativeExtension;->extName:Ljava/lang/String;

    const-string v0, "Native Extension"

    .line 43
    invoke-static {v0, p1}, LRuntime/CrashReporter;->addInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    .line 115
    iget-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    invoke-static {v0, v1, p1, p2}, LRuntime/Native;->action(JILActions/CActExtension;)V

    return-void
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    .line 108
    iget-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    invoke-static {v0, v1, p1, p2}, LRuntime/Native;->condition(JILConditions/CCndExtension;)Z

    move-result p1

    return p1
.end method

.method public continueRunObject()V
    .locals 0

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 59
    iget-object v0, p1, LServices/CBinaryFile;->data:[B

    array-length v0, v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 61
    iget-object p1, p1, LServices/CBinaryFile;->data:[B

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 62
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 65
    :goto_0
    iget-object p1, p0, LExtensions/CRunNativeExtension;->rh:LRunLoop/CRun;

    iget-object v1, p0, LExtensions/CRunNativeExtension;->ho:LObjects/CExtension;

    iget-object v2, p0, LExtensions/CRunNativeExtension;->extName:Ljava/lang/String;

    invoke-static {p1, v1, v2, v0, p3}, LRuntime/Native;->createRunObject(LRunLoop/CRun;LObjects/CExtension;Ljava/lang/String;Ljava/nio/ByteBuffer;I)J

    move-result-wide v0

    iput-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    return p2
.end method

.method public destroyRunObject(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 86
    iget-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    invoke-static {v0, v1}, LRuntime/Native;->destroyRunObject(J)V

    return-void
.end method

.method public displayRunObject()V
    .locals 0

    return-void
.end method

.method public getNumberOfConditions()I
    .locals 1

    .line 49
    iget-object v0, p0, LExtensions/CRunNativeExtension;->extName:Ljava/lang/String;

    invoke-static {v0}, LRuntime/Native;->getNumberOfConditions(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getRunObjectCollisionMask(I)LSprites/CMask;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flags"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRunObjectTextColor()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getZoneInfos()V
    .locals 0

    return-void
.end method

.method public handleRunObject()I
    .locals 2

    .line 74
    iget-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    invoke-static {v0, v1}, LRuntime/Native;->handleRunObject(J)I

    move-result v0

    return v0
.end method

.method public nativeExpression(ILExpressions/CNativeExpInstance;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "exp"
        }
    .end annotation

    .line 120
    iget-wide v0, p0, LExtensions/CRunNativeExtension;->handle:J

    invoke-static {v0, v1, p1, p2}, LRuntime/Native;->expression(JILExpressions/CNativeExpInstance;)V

    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method public setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "fi",
            "rc"
        }
    .end annotation

    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    return-void
.end method
