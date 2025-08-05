.class public abstract LBanks/CImage;
.super LOpenGL/ITexture;
.source "CImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LBanks/CImage$FORMATS;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MMFRuntime"

.field public static images:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LBanks/CImage;",
            ">;"
        }
    .end annotation
.end field

.field static renderID:I


# instance fields
.field public ptr:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, LBanks/CImage;->images:Ljava/util/Set;

    .line 78
    sget v0, LRuntime/SurfaceView;->ES:I

    sput v0, LBanks/CImage;->renderID:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 81
    invoke-direct {p0}, LOpenGL/ITexture;-><init>()V

    .line 82
    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    monitor-enter v0

    .line 84
    :try_start_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v1, v1, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v1, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget v2, LBanks/CImage;->renderID:I

    invoke-virtual {p0, v1, v2}, LBanks/CImage;->allocNative(ZI)V

    .line 86
    sget-object v1, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 88
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public constructor <init>(Ljava/io/InputStream;ZZZI)V
    .locals 26
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "antialiased",
            "transparent",
            "first_pixel",
            "color_transp"
        }
    .end annotation

    .line 157
    invoke-direct/range {p0 .. p0}, LOpenGL/ITexture;-><init>()V

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    move-object/from16 v3, p1

    .line 161
    :try_start_0
    invoke-static {v3, v0, v2}, LBanks/CImage;->readFully(Ljava/io/InputStream;IZ)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "MMFRuntime"

    const-string v3, "error reading inputstream for apo ..."

    .line 163
    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_5

    .line 168
    array-length v3, v0

    if-lez v3, :cond_5

    .line 172
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 173
    iput-boolean v2, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 174
    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 176
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    add-int/2addr v4, v3

    const/16 v3, 0xc80

    if-le v4, v3, :cond_0

    const/4 v3, 0x2

    goto :goto_1

    :cond_0
    const/4 v3, 0x1

    .line 179
    :goto_1
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 180
    iput v3, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 181
    iput-boolean v2, v4, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 182
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v4, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 184
    array-length v2, v0

    invoke-static {v0, v5, v2, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 191
    sget-object v2, LBanks/CImage;->images:Ljava/util/Set;

    monitor-enter v2

    .line 193
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 194
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq v3, v4, :cond_1

    goto :goto_2

    :cond_1
    if-nez p3, :cond_2

    .line 200
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 201
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v5, -0x1000000

    .line 202
    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    const/4 v5, 0x0

    .line 203
    invoke-virtual {v4, v0, v5, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 204
    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const/4 v7, -0x1

    const/4 v12, 0x1

    .line 206
    sget v13, LBanks/CImage;->renderID:I

    move-object/from16 v5, p0

    move/from16 v6, p2

    move-object v8, v3

    move/from16 v9, p3

    move/from16 v10, p4

    move/from16 v11, p5

    invoke-virtual/range {v5 .. v13}, LBanks/CImage;->allocNative6(ZSLandroid/graphics/Bitmap;ZZIZI)V

    .line 208
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_3

    :cond_2
    const/4 v8, -0x1

    const/4 v13, 0x1

    .line 210
    sget v14, LBanks/CImage;->renderID:I

    move-object/from16 v6, p0

    move/from16 v7, p2

    move-object v9, v0

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-virtual/range {v6 .. v14}, LBanks/CImage;->allocNative6(ZSLandroid/graphics/Bitmap;ZZIZI)V

    goto :goto_3

    :cond_3
    :goto_2
    const/16 v17, -0x1

    .line 196
    invoke-static {v0}, LServices/CServices;->getBitmapPixels(Landroid/graphics/Bitmap;)[I

    move-result-object v18

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    .line 197
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v23

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    sget v25, LBanks/CImage;->renderID:I

    move-object/from16 v15, p0

    move/from16 v16, p2

    .line 195
    invoke-virtual/range {v15 .. v25}, LBanks/CImage;->allocNative2(ZS[IIIIIIII)V

    .line 214
    :goto_3
    sget-object v1, LBanks/CImage;->images:Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v3, p0

    :try_start_2
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 215
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 216
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object/from16 v3, p0

    .line 215
    :goto_4
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_4

    :cond_4
    move-object/from16 v3, p0

    .line 187
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Bad image [stream]"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-object/from16 v3, p0

    :goto_5
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resource",
            "antialiased"
        }
    .end annotation

    .line 123
    invoke-direct {p0}, LOpenGL/ITexture;-><init>()V

    .line 128
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 129
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 130
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 131
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    .line 132
    invoke-virtual {v2, p1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v2

    .line 131
    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "MMFRuntime"

    .line 136
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "error in image is: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 143
    sget-object v1, LBanks/CImage;->images:Ljava/util/Set;

    monitor-enter v1

    const/4 v4, -0x1

    .line 146
    :try_start_1
    invoke-virtual {p0, v0}, LBanks/CImage;->getBitmapPixels(Landroid/graphics/Bitmap;)[I

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 147
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    sget v12, LBanks/CImage;->renderID:I

    move-object v2, p0

    move v3, p2

    .line 145
    invoke-virtual/range {v2 .. v12}, LBanks/CImage;->allocNative2(ZS[IIIIIIII)V

    .line 149
    sget-object p1, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 150
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 151
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :catchall_1
    move-exception p1

    .line 150
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    .line 141
    :cond_0
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad image resource : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public constructor <init>(SLandroid/graphics/Bitmap;IIIIIIIZ)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "handle",
            "img",
            "xSpot",
            "ySpot",
            "xAP",
            "yAP",
            "useCount",
            "width",
            "height",
            "antialiased"
        }
    .end annotation

    move-object v12, p0

    .line 107
    invoke-direct {p0}, LOpenGL/ITexture;-><init>()V

    .line 109
    sget-object v13, LBanks/CImage;->images:Ljava/util/Set;

    monitor-enter v13

    move-object/from16 v0, p2

    .line 112
    :try_start_0
    invoke-virtual {p0, v0}, LBanks/CImage;->getBitmapPixels(Landroid/graphics/Bitmap;)[I

    move-result-object v4

    sget v11, LBanks/CImage;->renderID:I

    move-object v1, p0

    move/from16 v2, p10

    move v3, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p8

    move/from16 v10, p9

    .line 111
    invoke-virtual/range {v1 .. v11}, LBanks/CImage;->allocNative2(ZS[IIIIIIII)V

    .line 115
    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 117
    monitor-exit v13

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public constructor <init>(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "antialiased"
        }
    .end annotation

    .line 92
    invoke-direct {p0}, LOpenGL/ITexture;-><init>()V

    .line 93
    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    monitor-enter v0

    .line 95
    :try_start_0
    sget v1, LBanks/CImage;->renderID:I

    invoke-virtual {p0, p1, v1}, LBanks/CImage;->allocNative(ZI)V

    .line 97
    sget-object p1, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private native freeNative()V
.end method

.method private static readFully(Ljava/io/InputStream;IZ)[B
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "is",
            "length",
            "readAll"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [B

    const v2, 0x7fffffff

    const/4 v3, -0x1

    if-ne p1, v3, :cond_0

    const p1, 0x7fffffff

    :cond_0
    :goto_0
    if-ge v0, p1, :cond_6

    .line 421
    array-length v3, v1

    if-lt v0, v3, :cond_1

    sub-int v3, p1, v0

    .line 422
    array-length v4, v1

    add-int/lit16 v4, v4, 0x400

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 423
    array-length v4, v1

    add-int v5, v0, v3

    if-ge v4, v5, :cond_2

    .line 424
    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    goto :goto_1

    .line 427
    :cond_1
    array-length v3, v1

    sub-int/2addr v3, v0

    .line 429
    :cond_2
    :goto_1
    invoke-virtual {p0, v1, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-gez v3, :cond_5

    if-eqz p2, :cond_4

    if-ne p1, v2, :cond_3

    goto :goto_2

    .line 432
    :cond_3
    new-instance p0, Ljava/io/EOFException;

    const-string p1, "Detect premature EOF"

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 434
    :cond_4
    :goto_2
    array-length p0, v1

    if-eq p0, v0, :cond_6

    .line 435
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    goto :goto_3

    :cond_5
    add-int/2addr v0, v3

    goto :goto_0

    :cond_6
    :goto_3
    return-object v1
.end method

.method private updateFromBitmap(Ljava/lang/ref/WeakReference;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bmp",
            "unpreMult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;Z)V"
        }
    .end annotation

    .line 382
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 384
    :cond_0
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 385
    invoke-virtual {p0, p1, p2}, LBanks/CImage;->updateTextureWithBitmap(Landroid/graphics/Bitmap;Z)V

    return-void
.end method


# virtual methods
.method protected native allocNative(ZI)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resample",
            "renderid"
        }
    .end annotation
.end method

.method protected native allocNative2(ZS[IIIIIIII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "resample",
            "handle",
            "img",
            "xSpot",
            "ySpot",
            "xAP",
            "yAP",
            "width",
            "height",
            "renderid"
        }
    .end annotation
.end method

.method protected native allocNative4(ZLServices/CFile;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "resample",
            "file",
            "renderid"
        }
    .end annotation
.end method

.method protected native allocNative5(ZS[BZZII)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "resample",
            "handle",
            "buffer",
            "transparent",
            "first_pixel",
            "color_transp",
            "renderid"
        }
    .end annotation
.end method

.method protected native allocNative6(ZSLandroid/graphics/Bitmap;ZZIZI)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "resample",
            "handle",
            "bmp",
            "transparent",
            "first_pixel",
            "color_transp",
            "recycled",
            "renderid"
        }
    .end annotation
.end method

.method public native createTexture(IIZ)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "resample"
        }
    .end annotation
.end method

.method public native createTextureOES(IIZ)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "resample"
        }
    .end annotation
.end method

.method public destroy()V
    .locals 5

    .line 323
    iget-wide v0, p0, LBanks/CImage;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 325
    :cond_0
    sget-object v0, LBanks/CImage;->images:Ljava/util/Set;

    if-eqz v0, :cond_1

    .line 326
    monitor-enter v0

    .line 327
    :try_start_0
    sget-object v1, LBanks/CImage;->images:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 329
    invoke-virtual {p0}, LBanks/CImage;->onDestroy()V

    .line 330
    invoke-virtual {p0}, LBanks/CImage;->deuploadNative()V

    .line 331
    invoke-direct {p0}, LBanks/CImage;->freeNative()V

    .line 332
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    iput-wide v2, p0, LBanks/CImage;->ptr:J

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 332
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method public native deuploadNative()V
.end method

.method public native flipHorizontally()V
.end method

.method public native flipVertically()V
.end method

.method public getBitmapPixels(Landroid/graphics/Bitmap;)[I
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "img"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 409
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    new-array v0, v0, [I

    const/4 v3, 0x0

    .line 410
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    move-object v1, p1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    return-object v0
.end method

.method public getFormat()Landroid/graphics/Bitmap$Config;
    .locals 2

    .line 297
    invoke-virtual {p0}, LBanks/CImage;->imageFormat()S

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    .line 316
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    return-object v0

    .line 308
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    return-object v0

    .line 312
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    return-object v0

    .line 305
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    return-object v0

    .line 302
    :cond_3
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public native getHandle()S
.end method

.method public native getHeight()I
.end method

.method public native getInfo(LBanks/CImageInfo;IFF)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "dest",
            "nAngle",
            "fScaleX",
            "fScaleY"
        }
    .end annotation
.end method

.method public native getMask(IIDD)LSprites/CMask;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "nFlags",
            "angle",
            "scaleX",
            "scaleY"
        }
    .end annotation
.end method

.method public native getPixel(II)I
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
.end method

.method public native getRawPixels()[I
.end method

.method public native getResampling()Z
.end method

.method public native getWidth()I
.end method

.method public native getXAP()I
.end method

.method public native getXSpot()I
.end method

.method public native getYAP()I
.end method

.method public native getYSpot()I
.end method

.method public native imageBegin()I
.end method

.method public native imageFormat()S
.end method

.method public imageSetData(Ljava/lang/ref/WeakReference;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bmp"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 390
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 392
    :cond_0
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/graphics/Bitmap;

    .line 393
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int p1, p1, v1

    new-array p1, p1, [I

    const/4 v2, 0x0

    .line 394
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 395
    invoke-virtual {p0, p1}, LBanks/CImage;->imageSetData([I)V

    return-void
.end method

.method public native imageSetData([I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pixels"
        }
    .end annotation
.end method

.method public native imageSize()I
.end method

.method public isEmpty()Z
    .locals 5

    .line 338
    iget-wide v0, p0, LBanks/CImage;->ptr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract onDestroy()V
.end method

.method public native screenAreaToTexture(IIIIII)V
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
            "x",
            "y",
            "width",
            "height",
            "vpwidth",
            "vpheight"
        }
    .end annotation
.end method

.method public native setResampling(Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "antialias"
        }
    .end annotation
.end method

.method public native setXAP(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation
.end method

.method public native setXSpot(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation
.end method

.method public native setYAP(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation
.end method

.method public native setYSpot(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation
.end method

.method public native texture()I
.end method

.method public native updateTextureWithBitmap(Landroid/graphics/Bitmap;Z)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bmp",
            "unpre_multiply"
        }
    .end annotation
.end method

.method public native updateTextureWithPixels([III)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pixels",
            "width",
            "height"
        }
    .end annotation
.end method

.method public updateWith(Ljava/lang/ref/WeakReference;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bmp",
            "unpreMult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;Z)V"
        }
    .end annotation

    .line 377
    invoke-direct {p0, p1, p2}, LBanks/CImage;->updateFromBitmap(Ljava/lang/ref/WeakReference;Z)V

    return-void
.end method
