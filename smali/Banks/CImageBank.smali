.class public LBanks/CImageBank;
.super Ljava/lang/Object;
.source "CImageBank.java"

# interfaces
.implements LBanks/IEnum;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LBanks/CImageBank$BankImage;,
        LBanks/CImageBank$BankSlot;
    }
.end annotation


# instance fields
.field public app:LApplication/CRunApp;

.field bankSize:I

.field file:LServices/CFile;

.field public images:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LBanks/CImageBank$BankSlot;",
            ">;"
        }
    .end annotation
.end field

.field private threadLoad:Ljava/lang/Thread;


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

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    iput-object p1, p0, LBanks/CImageBank;->app:LApplication/CRunApp;

    return-void
.end method


# virtual methods
.method public addImage(Landroid/graphics/Bitmap;SSSSZ)S
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "img",
            "xSpot",
            "ySpot",
            "xAP",
            "yAP",
            "antialiased_flag"
        }
    .end annotation

    move-object v10, p0

    move/from16 v11, p6

    .line 363
    new-instance v12, LBanks/CImageBank$BankSlot;

    iget-object v0, v10, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-short v0, v0

    invoke-direct {v12, p0, v0}, LBanks/CImageBank$BankSlot;-><init>(LBanks/CImageBank;S)V

    .line 364
    iget-object v0, v10, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, -0x1

    .line 366
    iput v0, v12, LBanks/CImageBank$BankSlot;->dataOffset:I

    move-object v0, p1

    .line 367
    iput-object v0, v12, LBanks/CImageBank$BankSlot;->source:Landroid/graphics/Bitmap;

    .line 368
    iget v1, v12, LBanks/CImageBank$BankSlot;->useCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v12, LBanks/CImageBank$BankSlot;->useCount:I

    .line 369
    new-instance v13, LBanks/CImageBank$BankImage;

    .line 370
    invoke-static {p1}, LServices/CServices;->getBitmapPixels(Landroid/graphics/Bitmap;)[I

    move-result-object v3

    .line 371
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    move-object v0, v13

    move-object v1, p0

    move-object v2, v12

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v0 .. v9}, LBanks/CImageBank$BankImage;-><init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;[IIIIIII)V

    iput-object v13, v12, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    .line 373
    iput-boolean v11, v12, LBanks/CImageBank$BankSlot;->antialiased:Z

    .line 374
    iget-object v0, v12, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v0, v11}, LBanks/CImageBank$BankImage;->setResampling(Z)V

    .line 375
    iget-short v0, v12, LBanks/CImageBank$BankSlot;->handle:S

    return v0
.end method

.method public copyUseCount()V
    .locals 3

    .line 289
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 291
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 293
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LBanks/CImageBank$BankSlot;

    .line 294
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    iput v2, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public enumerate(S)S
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 267
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 270
    :cond_0
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LBanks/CImageBank$BankSlot;

    iget v1, v0, LBanks/CImageBank$BankSlot;->useCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, LBanks/CImageBank$BankSlot;->useCount:I

    return p1

    :cond_1
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public getImageFromHandle(S)LBanks/CImage;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_3

    .line 188
    iget-object v1, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    iget-object v1, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LBanks/CImageBank$BankSlot;

    if-nez p1, :cond_1

    return-object v0

    .line 196
    :cond_1
    monitor-enter p1

    .line 197
    :try_start_0
    instance-of v1, p1, LBanks/CImageBank$BankSlot;

    if-eqz v1, :cond_2

    .line 198
    invoke-virtual {p1}, LBanks/CImageBank$BankSlot;->uploadTexture()V

    .line 199
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    monitor-exit p1

    return-object v0

    .line 201
    :cond_2
    monitor-exit p1

    return-object v0

    :catchall_0
    move-exception v0

    .line 202
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    :goto_0
    return-object v0
.end method

.method public getImageInfoEx(SFFF)LBanks/CImageInfo;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nImage",
            "nAngle",
            "fScaleX",
            "fScaleY"
        }
    .end annotation

    .line 429
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-ge p1, v0, :cond_3

    if-gez p1, :cond_0

    goto :goto_0

    .line 432
    :cond_0
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LBanks/CImageBank$BankSlot;

    .line 433
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 436
    iget v0, p1, LBanks/CImageBank$BankSlot;->useCount:I

    if-eqz v0, :cond_1

    .line 438
    invoke-virtual {p1}, LBanks/CImageBank$BankSlot;->uploadTexture()V

    .line 439
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v0, :cond_2

    :cond_1
    return-object v1

    .line 447
    :cond_2
    new-instance p1, LBanks/CImageInfo;

    invoke-direct {p1}, LBanks/CImageInfo;-><init>()V

    .line 448
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p1, p2, p3, p4}, LBanks/CImage;->getInfo(LBanks/CImageInfo;IFF)V

    return-object p1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public getImageInfoEx2(LBanks/CImageInfo;SFFF)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "info",
            "nImage",
            "nAngle",
            "fScaleX",
            "fScaleY"
        }
    .end annotation

    .line 454
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-ge p2, v0, :cond_3

    if-gez p2, :cond_0

    goto :goto_0

    .line 457
    :cond_0
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LBanks/CImageBank$BankSlot;

    .line 458
    iget-object v0, p2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v0, :cond_2

    if-eqz p2, :cond_1

    .line 461
    iget v0, p2, LBanks/CImageBank$BankSlot;->useCount:I

    if-eqz v0, :cond_1

    .line 463
    invoke-virtual {p2}, LBanks/CImageBank$BankSlot;->uploadTexture()V

    .line 464
    iget-object v0, p2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v0, :cond_2

    :cond_1
    return v1

    .line 472
    :cond_2
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p1, p2, p4, p5}, LBanks/CImage;->getInfo(LBanks/CImageInfo;IFF)V

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_0
    return v1
.end method

.method public load()V
    .locals 4

    .line 299
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 301
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 302
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LBanks/CImageBank$BankSlot;

    .line 304
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    if-eqz v2, :cond_1

    .line 306
    invoke-virtual {v1}, LBanks/CImageBank$BankSlot;->uploadTexture()V

    goto :goto_0

    .line 308
    :cond_1
    iget-object v2, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v2, :cond_0

    iget v2, v1, LBanks/CImageBank$BankSlot;->dataOffset:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 310
    iget-object v1, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v1}, LBanks/CImageBank$BankImage;->destroy()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public loadImageByHandle(SZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handle",
            "antialias_flag"
        }
    .end annotation

    if-ltz p1, :cond_5

    .line 408
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 411
    :cond_0
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LBanks/CImageBank$BankSlot;

    if-nez p1, :cond_1

    return-void

    .line 414
    :cond_1
    monitor-enter p1

    .line 415
    :try_start_0
    iget v0, p1, LBanks/CImageBank$BankSlot;->useCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, LBanks/CImageBank$BankSlot;->useCount:I

    .line 416
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v0, :cond_2

    iget v0, p1, LBanks/CImageBank$BankSlot;->dataOffset:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    :cond_2
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v0}, LBanks/CImageBank$BankImage;->getResampling()Z

    move-result v0

    if-eq v0, p2, :cond_4

    .line 417
    :cond_3
    iget-object v0, p0, LBanks/CImageBank;->file:LServices/CFile;

    iget v1, p1, LBanks/CImageBank$BankSlot;->dataOffset:I

    invoke-virtual {v0, v1}, LServices/CFile;->seek(I)V

    .line 419
    iput-boolean p2, p1, LBanks/CImageBank$BankSlot;->antialiased:Z

    .line 420
    new-instance v0, LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-direct {v0, p0, p1, v1}, LBanks/CImageBank$BankImage;-><init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;LServices/CFile;)V

    iput-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    .line 421
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v0, :cond_4

    .line 422
    iget-object v0, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v0, p2}, LBanks/CImageBank$BankImage;->setResampling(Z)V

    .line 424
    :cond_4
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_5
    :goto_0
    return-void
.end method

.method public loadImageList([SZ)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "handles",
            "antialias_flag"
        }
    .end annotation

    .line 380
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    .line 383
    aget-short v2, p1, v1

    if-ltz v2, :cond_5

    .line 385
    iget-object v3, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 388
    :cond_0
    iget-object v3, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LBanks/CImageBank$BankSlot;

    if-nez v2, :cond_1

    return-void

    .line 391
    :cond_1
    monitor-enter v2

    .line 392
    :try_start_0
    iget v3, v2, LBanks/CImageBank$BankSlot;->useCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, LBanks/CImageBank$BankSlot;->useCount:I

    .line 393
    iget-object v3, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v3, :cond_2

    iget v3, v2, LBanks/CImageBank$BankSlot;->dataOffset:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_3

    :cond_2
    iget-object v3, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v3}, LBanks/CImageBank$BankImage;->getResampling()Z

    move-result v3

    if-eq v3, p2, :cond_4

    .line 395
    :cond_3
    iget-object v3, p0, LBanks/CImageBank;->file:LServices/CFile;

    iget v4, v2, LBanks/CImageBank$BankSlot;->dataOffset:I

    invoke-virtual {v3, v4}, LServices/CFile;->seek(I)V

    .line 397
    iput-boolean p2, v2, LBanks/CImageBank$BankSlot;->antialiased:Z

    .line 398
    new-instance v3, LBanks/CImageBank$BankImage;

    iget-object v4, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-direct {v3, p0, v2, v4}, LBanks/CImageBank$BankImage;-><init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;LServices/CFile;)V

    iput-object v3, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    .line 399
    iget-object v3, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v3, :cond_4

    .line 400
    iget-object v3, v2, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v3, p2}, LBanks/CImageBank$BankImage;->setResampling(Z)V

    .line 402
    :cond_4
    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_5
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method public loadUnloaded()V
    .locals 4

    .line 319
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 321
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 323
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LBanks/CImageBank$BankSlot;

    .line 325
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    iget v3, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    if-le v2, v3, :cond_0

    iget-object v2, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez v2, :cond_0

    iget v2, v1, LBanks/CImageBank$BankSlot;->dataOffset:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 327
    invoke-virtual {v1}, LBanks/CImageBank$BankSlot;->uploadTexture()V

    .line 328
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    iput v2, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    goto :goto_0

    :cond_1
    return-void
.end method

.method public preLoad(LServices/CFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "f"
        }
    .end annotation

    .line 237
    iput-object p1, p0, LBanks/CImageBank;->file:LServices/CFile;

    .line 239
    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 244
    iget-object v2, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    new-instance v3, LBanks/CImageBank$BankSlot;

    invoke-direct {v3, p0, v1}, LBanks/CImageBank$BankSlot;-><init>(LBanks/CImageBank;S)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    goto :goto_0

    .line 247
    :cond_0
    iget-object p1, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-virtual {p1}, LServices/CFile;->readAShort()S

    move-result p1

    :goto_1
    if-ge v0, p1, :cond_1

    .line 251
    iget-object v1, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->getFilePointer()I

    move-result v1

    .line 252
    iget-object v2, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    .line 254
    iget-object v3, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LBanks/CImageBank$BankSlot;

    iput v1, v2, LBanks/CImageBank$BankSlot;->dataOffset:I

    .line 256
    iget-object v1, p0, LBanks/CImageBank;->file:LServices/CFile;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, LServices/CFile;->skipBytes(I)I

    .line 257
    iget-object v1, p0, LBanks/CImageBank;->file:LServices/CFile;

    invoke-virtual {v1}, LServices/CFile;->readAInt()I

    move-result v2

    invoke-virtual {v1, v2}, LServices/CFile;->skipBytes(I)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "Bank Image slot"

    const-string v1, "preloaded ..."

    .line 260
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iput p1, p0, LBanks/CImageBank;->bankSize:I

    return-void
.end method

.method public removeImageWithHandle(S)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "handle"
        }
    .end annotation

    const/4 v0, 0x0

    if-ltz p1, :cond_2

    .line 209
    iget-object v1, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 212
    :cond_0
    iget-object v1, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LBanks/CImageBank$BankSlot;

    if-nez p1, :cond_1

    return v0

    .line 217
    :cond_1
    iget v1, p1, LBanks/CImageBank$BankSlot;->useCount:I

    if-eqz v1, :cond_2

    .line 219
    iget v1, p1, LBanks/CImageBank$BankSlot;->useCount:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p1, LBanks/CImageBank$BankSlot;->useCount:I

    .line 220
    iget v1, p1, LBanks/CImageBank$BankSlot;->useCount:I

    if-nez v1, :cond_2

    iget-object v1, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v1, :cond_2

    .line 222
    iget-object v1, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v1}, LBanks/CImageBank$BankImage;->destroy()V

    .line 223
    iget-object p1, p1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-nez p1, :cond_2

    return v2

    :cond_2
    :goto_0
    return v0
.end method

.method public resetToLoad()V
    .locals 3

    .line 277
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 279
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 281
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LBanks/CImageBank$BankSlot;

    const/4 v2, 0x0

    .line 282
    iput v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    .line 283
    iput v2, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public unloadLoaded()V
    .locals 4

    .line 335
    iget-object v0, p0, LBanks/CImageBank;->images:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 339
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 341
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LBanks/CImageBank$BankSlot;

    .line 343
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    iget v3, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    sub-int/2addr v2, v3

    if-eqz v2, :cond_0

    .line 346
    iget v3, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    sub-int/2addr v3, v2

    iput v3, v1, LBanks/CImageBank$BankSlot;->useCount:I

    .line 347
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    iput v2, v1, LBanks/CImageBank$BankSlot;->useCountCopy:I

    .line 348
    iget v2, v1, LBanks/CImageBank$BankSlot;->useCount:I

    if-nez v2, :cond_0

    iget-object v2, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v2, :cond_0

    .line 350
    iget-object v1, v1, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    invoke-virtual {v1}, LBanks/CImageBank$BankImage;->destroy()V

    goto :goto_0

    :cond_1
    return-void
.end method
