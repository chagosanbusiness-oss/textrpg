.class LExtensions/CRunGPGConnect$2;
.super Ljava/lang/Object;
.source "CRunGPGConnect.java"

# interfaces
.implements Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/CRunGPGConnect;->makePlayerIcon(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/CRunGPGConnect;


# direct methods
.method constructor <init>(LExtensions/CRunGPGConnect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 943
    iput-object p1, p0, LExtensions/CRunGPGConnect$2;->this$0:LExtensions/CRunGPGConnect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageLoaded(Landroid/net/Uri;Landroid/graphics/drawable/Drawable;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x0
        }
        names = {
            "uri",
            "drawable",
            "isRequestedDrawable"
        }
    .end annotation

    if-eqz p3, :cond_0

    .line 947
    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 950
    new-instance p2, Ljava/io/File;

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p3}, LRuntime/MMFRuntime;->getFilesDir()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    const-string v0, "player_icon.png"

    invoke-direct {p2, p3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 952
    iget-object p3, p0, LExtensions/CRunGPGConnect$2;->this$0:LExtensions/CRunGPGConnect;

    const-string v0, ""

    invoke-static {p3, v0}, LExtensions/CRunGPGConnect;->access$402(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 954
    :try_start_0
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 955
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 956
    iget-object p1, p0, LExtensions/CRunGPGConnect$2;->this$0:LExtensions/CRunGPGConnect;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, LExtensions/CRunGPGConnect;->access$402(LExtensions/CRunGPGConnect;Ljava/lang/String;)Ljava/lang/String;

    .line 957
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->flush()V

    .line 958
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 960
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 964
    :cond_0
    :goto_0
    iget-object p1, p0, LExtensions/CRunGPGConnect$2;->this$0:LExtensions/CRunGPGConnect;

    iget-object p1, p1, LExtensions/CRunGPGConnect;->ho:LObjects/CExtension;

    const/16 p2, 0xf

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, LObjects/CExtension;->pushEvent(II)V

    return-void
.end method
