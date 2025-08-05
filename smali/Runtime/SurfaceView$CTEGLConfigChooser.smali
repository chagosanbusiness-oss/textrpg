.class public LRuntime/SurfaceView$CTEGLConfigChooser;
.super LRuntime/SurfaceView$ComponentSizeChooser;
.source "SurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LRuntime/SurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CTEGLConfigChooser"
.end annotation


# instance fields
.field final synthetic this$0:LRuntime/SurfaceView;


# direct methods
.method public constructor <init>(LRuntime/SurfaceView;IIZ)V
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "mode",
            "version",
            "withDepthBuffer"
        }
    .end annotation

    move-object v1, p1

    move v0, p2

    move-object v9, p0

    .line 1107
    iput-object v1, v9, LRuntime/SurfaceView$CTEGLConfigChooser;->this$0:LRuntime/SurfaceView;

    .line 1108
    iget v2, v1, LRuntime/SurfaceView;->MODE_565:I

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/16 v5, 0x8

    if-ne v0, v2, :cond_0

    const/4 v6, 0x5

    goto :goto_0

    :cond_0
    iget v2, v1, LRuntime/SurfaceView;->MODE_888:I

    if-ne v0, v2, :cond_1

    const/16 v6, 0x8

    goto :goto_0

    :cond_1
    const/4 v6, 0x4

    .line 1109
    :goto_0
    iget v2, v1, LRuntime/SurfaceView;->MODE_565:I

    if-ne v0, v2, :cond_2

    const/4 v2, 0x6

    const/4 v7, 0x6

    goto :goto_1

    :cond_2
    iget v2, v1, LRuntime/SurfaceView;->MODE_888:I

    if-ne v0, v2, :cond_3

    const/16 v7, 0x8

    goto :goto_1

    :cond_3
    const/4 v7, 0x4

    .line 1110
    :goto_1
    iget v2, v1, LRuntime/SurfaceView;->MODE_565:I

    if-ne v0, v2, :cond_4

    const/4 v8, 0x5

    goto :goto_2

    :cond_4
    iget v2, v1, LRuntime/SurfaceView;->MODE_888:I

    if-ne v0, v2, :cond_5

    const/16 v8, 0x8

    goto :goto_2

    :cond_5
    const/4 v8, 0x4

    .line 1111
    :goto_2
    iget v2, v1, LRuntime/SurfaceView;->MODE_565:I

    const/4 v3, 0x0

    if-ne v0, v2, :cond_7

    :cond_6
    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    iget v2, v1, LRuntime/SurfaceView;->MODE_888:I

    if-ne v0, v2, :cond_6

    const/16 v10, 0x8

    :goto_3
    if-eqz p4, :cond_8

    const/16 v0, 0x10

    const/16 v11, 0x10

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    :goto_4
    const/4 v12, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p3

    move v3, v6

    move v4, v7

    move v5, v8

    move v6, v10

    move v7, v11

    move v8, v12

    .line 1108
    invoke-direct/range {v0 .. v8}, LRuntime/SurfaceView$ComponentSizeChooser;-><init>(LRuntime/SurfaceView;IIIIIII)V

    return-void
.end method
