.class public abstract LApplication/CRunApp$FileRetrievedHandler;
.super Ljava/lang/Object;
.source "CRunApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LApplication/CRunApp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "FileRetrievedHandler"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2020
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onFailure()V
.end method

.method public abstract onRetrieved(LApplication/CRunApp$HFile;Ljava/io/InputStream;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "file",
            "stream"
        }
    .end annotation
.end method
