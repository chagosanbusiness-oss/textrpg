.class public LApplication/CEmbeddedFile;
.super Ljava/lang/Object;
.source "CEmbeddedFile.java"


# instance fields
.field app:LApplication/CRunApp;

.field public extractedTo:Ljava/lang/String;

.field length:I

.field offset:J

.field path:Ljava/lang/String;


# direct methods
.method public constructor <init>(LApplication/CRunApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "a"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public deleteExtracted()V
    .locals 3

    .line 83
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, p0, LApplication/CEmbeddedFile;->extractedTo:Ljava/lang/String;

    const-string v2, "/"

    .line 84
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->deleteFile(Ljava/lang/String;)Z

    return-void
.end method

.method public extract()V
    .locals 3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mmf-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, LApplication/CEmbeddedFile;->offset:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".tmp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 75
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p0}, LApplication/CEmbeddedFile;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, LRuntime/MMFRuntime;->inputStreamToFile(Ljava/io/InputStream;Ljava/lang/String;)Z

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LApplication/CEmbeddedFile;->extractedTo:Ljava/lang/String;

    return-void
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 3

    .line 67
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    iget-wide v1, p0, LApplication/CEmbeddedFile;->offset:J

    invoke-virtual {v0, v1, v2}, LServices/CFile;->seek(J)V

    .line 68
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    iget v1, p0, LApplication/CEmbeddedFile;->length:I

    invoke-virtual {v0, v1}, LServices/CFile;->getInputStream(I)LServices/CFile$InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getLength()I
    .locals 1

    .line 62
    iget v0, p0, LApplication/CEmbeddedFile;->length:I

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, LApplication/CEmbeddedFile;->path:Ljava/lang/String;

    return-object v0
.end method

.method public preLoad()V
    .locals 2

    .line 46
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAShort()S

    move-result v0

    .line 47
    iget-object v1, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v1, v0}, LServices/CFile;->readAString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LApplication/CEmbeddedFile;->path:Ljava/lang/String;

    .line 50
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LApplication/CEmbeddedFile;->length:I

    .line 51
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, LApplication/CEmbeddedFile;->offset:J

    .line 52
    iget-object v0, p0, LApplication/CEmbeddedFile;->app:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->file:LServices/CFile;

    iget v1, p0, LApplication/CEmbeddedFile;->length:I

    invoke-virtual {v0, v1}, LServices/CFile;->skipBytes(I)I

    return-void
.end method
