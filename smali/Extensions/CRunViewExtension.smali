.class public abstract LExtensions/CRunViewExtension;
.super LExtensions/CRunExtension;
.source "CRunViewExtension.java"


# instance fields
.field index:I

.field vfont:LServices/CFontInfo;

.field view:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    return-void
.end method


# virtual methods
.method public continueRunObject()V
    .locals 0

    .line 114
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 100
    invoke-virtual {p0, p1, p2, p3}, LExtensions/CRunViewExtension;->createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V

    const/4 p1, 0x0

    return p1
.end method

.method public abstract createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    const/4 p1, 0x0

    .line 209
    invoke-virtual {p0, p1}, LExtensions/CRunViewExtension;->setView(Landroid/view/View;)V

    return-void
.end method

.method protected focusNext()Z
    .locals 3

    .line 236
    iget v0, p0, LExtensions/CRunViewExtension;->index:I

    add-int/lit8 v0, v0, 0x1

    .line 237
    iget-object v1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget-object v1, v1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v1}, LRuntime/ControlView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 238
    :cond_0
    iget-object v1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget-object v1, v1, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v1, v1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v1, v1, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v1, v0}, LRuntime/ControlView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 240
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v2

    :cond_1
    return v2
.end method

.method protected focusRoot()Z
    .locals 1

    .line 246
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public handleRunObject()I
    .locals 1

    .line 107
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    const/4 v0, 0x0

    return v0
.end method

.method public setView(Landroid/view/View;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "view"
        }
    .end annotation

    .line 43
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    if-eqz p1, :cond_1

    .line 47
    iput-object p1, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    .line 49
    iget-object v1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoImgHeight:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 50
    new-instance v1, LRuntime/ControlView$LayoutParams;

    iget-object v2, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoImgWidth:I

    iget-object v3, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoImgHeight:I

    iget-object v4, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v4, v4, LObjects/CExtension;->hoX:I

    iget-object v5, p0, LExtensions/CRunViewExtension;->rh:LRunLoop/CRun;

    iget v5, v5, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v4, v5

    iget-object v5, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v5, v5, LObjects/CExtension;->hoY:I

    iget-object v6, p0, LExtensions/CRunViewExtension;->rh:LRunLoop/CRun;

    iget v6, v6, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, LRuntime/ControlView$LayoutParams;-><init>(IIII)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    :cond_0
    invoke-virtual {v0, p1}, LRuntime/ControlView;->addView(Landroid/view/View;)V

    .line 55
    invoke-virtual {v0, p1}, LRuntime/ControlView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    iput p1, p0, LExtensions/CRunViewExtension;->index:I

    goto :goto_0

    .line 59
    :cond_1
    iget-object p1, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    if-nez p1, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    .line 65
    invoke-virtual {v0, p1}, LRuntime/ControlView;->removeView(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public setViewHeight(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 171
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoImgHeight:I

    .line 173
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public setViewPosition(II)V
    .locals 1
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

    .line 200
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoX:I

    .line 201
    iget-object p1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p2, p1, LObjects/CExtension;->hoY:I

    .line 203
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public setViewSize(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 178
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoImgWidth:I

    .line 179
    iget-object p1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p2, p1, LObjects/CExtension;->hoImgHeight:I

    .line 181
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public setViewWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "width"
        }
    .end annotation

    .line 164
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoImgWidth:I

    .line 166
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public setViewX(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 186
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoX:I

    .line 188
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method public setViewY(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "y"
        }
    .end annotation

    .line 193
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iput p1, v0, LObjects/CExtension;->hoY:I

    .line 195
    invoke-virtual {p0}, LExtensions/CRunViewExtension;->updateLayout()V

    return-void
.end method

.method protected switchFocus()Z
    .locals 2

    .line 223
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, LRuntime/MMFRuntime;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x42

    .line 225
    invoke-virtual {v0, v1}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 227
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_0

    .line 229
    :cond_0
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget-object v0, v0, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->controlView:LRuntime/ControlView;

    invoke-virtual {v0}, LRuntime/ControlView;->requestFocus()Z

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected switchFocus(Landroid/view/View;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "vi"
        }
    .end annotation

    const/16 v0, 0x42

    .line 215
    invoke-virtual {p1, v0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 217
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public updateFont(LServices/CFontInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "font"
        }
    .end annotation

    .line 94
    iget-object v0, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0, v0, p1}, LExtensions/CRunViewExtension;->updateFont(Landroid/widget/TextView;LServices/CFontInfo;)V

    return-void
.end method

.method public updateFont(Landroid/widget/TextView;LServices/CFontInfo;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "view",
            "font"
        }
    .end annotation

    .line 71
    iget-object v0, p0, LExtensions/CRunViewExtension;->rh:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    const/high16 v1, 0x80000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-virtual {p2}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object v0

    .line 75
    iget v1, p2, LServices/CFontInfo;->lfHeight:I

    int-to-float v1, v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleX:F

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v3, v3, LRuntime/MMFRuntime;->scaleY:F

    mul-float v2, v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 77
    new-instance v2, LExtensions/CRunViewExtension$1;

    invoke-direct {v2, p0, p1, v0, v1}, LExtensions/CRunViewExtension$1;-><init>(LExtensions/CRunViewExtension;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 88
    new-instance p1, LServices/CFontInfo;

    invoke-direct {p1}, LServices/CFontInfo;-><init>()V

    iput-object p1, p0, LExtensions/CRunViewExtension;->vfont:LServices/CFontInfo;

    .line 89
    invoke-virtual {p1, p2}, LServices/CFontInfo;->copy(LServices/CFontInfo;)V

    return-void
.end method

.method public updateLayout()V
    .locals 6

    .line 119
    iget-object v0, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    .line 123
    iget-object v1, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v1, v1, LObjects/CExtension;->hoY:I

    .line 129
    iget-object v2, p0, LExtensions/CRunViewExtension;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowX:I

    sub-int/2addr v0, v2

    .line 130
    iget-object v2, p0, LExtensions/CRunViewExtension;->rh:LRunLoop/CRun;

    iget v2, v2, LRunLoop/CRun;->rhWindowY:I

    sub-int/2addr v1, v2

    .line 135
    iget-object v2, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoImgWidth:I

    .line 136
    iget-object v3, p0, LExtensions/CRunViewExtension;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoImgHeight:I

    .line 138
    iget-object v4, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    .line 139
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, LRuntime/ControlView$LayoutParams;

    .line 141
    iget v5, v4, LRuntime/ControlView$LayoutParams;->x:I

    if-ne v5, v0, :cond_1

    iget v5, v4, LRuntime/ControlView$LayoutParams;->y:I

    if-ne v5, v1, :cond_1

    iget v5, v4, LRuntime/ControlView$LayoutParams;->width:I

    if-ne v5, v2, :cond_1

    iget v5, v4, LRuntime/ControlView$LayoutParams;->height:I

    if-ne v5, v3, :cond_1

    return-void

    .line 148
    :cond_1
    iput v0, v4, LRuntime/ControlView$LayoutParams;->x:I

    .line 149
    iput v1, v4, LRuntime/ControlView$LayoutParams;->y:I

    .line 151
    iput v2, v4, LRuntime/ControlView$LayoutParams;->width:I

    .line 152
    iput v3, v4, LRuntime/ControlView$LayoutParams;->height:I

    .line 154
    iget-object v0, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget-object v0, p0, LExtensions/CRunViewExtension;->vfont:LServices/CFontInfo;

    if-eqz v0, :cond_2

    iget-object v1, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 157
    invoke-virtual {p0, v0}, LExtensions/CRunViewExtension;->updateFont(LServices/CFontInfo;)V

    .line 159
    :cond_2
    iget-object v0, p0, LExtensions/CRunViewExtension;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
