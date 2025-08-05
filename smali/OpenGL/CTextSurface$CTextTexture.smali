.class LOpenGL/CTextSurface$CTextTexture;
.super LBanks/CImage;
.source "CTextSurface.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LOpenGL/CTextSurface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CTextTexture"
.end annotation


# instance fields
.field final synthetic this$0:LOpenGL/CTextSurface;


# direct methods
.method public constructor <init>(LOpenGL/CTextSurface;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 97
    iput-object p1, p0, LOpenGL/CTextSurface$CTextTexture;->this$0:LOpenGL/CTextSurface;

    invoke-direct {p0}, LBanks/CImage;-><init>()V

    .line 98
    iget-object v0, p1, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 99
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x1000

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget v2, LRuntime/SurfaceView;->ES:I

    invoke-virtual {p0, v0, v2}, LOpenGL/CTextSurface$CTextTexture;->allocNative(ZI)V

    .line 100
    iget-object p1, p1, LOpenGL/CTextSurface;->textBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, v1}, LOpenGL/CTextSurface$CTextTexture;->updateTextureWithBitmap(Landroid/graphics/Bitmap;Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 2

    .line 107
    iget-object v0, p0, LOpenGL/CTextSurface$CTextTexture;->this$0:LOpenGL/CTextSurface;

    const/4 v1, 0x0

    iput-object v1, v0, LOpenGL/CTextSurface;->textTexture:LOpenGL/CTextSurface$CTextTexture;

    return-void
.end method
