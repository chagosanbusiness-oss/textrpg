.class public LTransitions/CTransitionManager;
.super Ljava/lang/Object;
.source "CTransitionManager.java"


# instance fields
.field app:LApplication/CRunApp;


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

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, LTransitions/CTransitionManager;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public createTransition(LTransitions/CTransitionData;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)LTransitions/CTrans;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pData",
            "display",
            "surfaceStart",
            "surfaceEnd"
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CTransition"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, LTransitions/CTransitionData;->dllName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 43
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LTransitions/CTransitions;

    .line 45
    invoke-virtual {v0, p1}, LTransitions/CTransitions;->getTrans(LTransitions/CTransitionData;)LTransitions/CTrans;

    move-result-object v0

    .line 46
    iget-object v1, p0, LTransitions/CTransitionManager;->app:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->file:LServices/CFile;

    iget v2, p1, LTransitions/CTransitionData;->dataOffset:I

    invoke-virtual {v1, v2}, LServices/CFile;->seek(I)V

    .line 47
    iget-object v1, p0, LTransitions/CTransitionManager;->app:LApplication/CRunApp;

    iget-object v3, v1, LApplication/CRunApp;->file:LServices/CFile;

    move-object v1, v0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, LTransitions/CTrans;->init(LTransitions/CTransitionData;LServices/CFile;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method
