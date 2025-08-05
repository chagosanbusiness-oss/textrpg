.class public LServices/CustomProgressDialog;
.super Landroid/app/Dialog;
.source "CustomProgressDialog.java"


# instance fields
.field context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "msg"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 24
    iput-object p1, p0, LServices/CustomProgressDialog;->context:Landroid/content/Context;

    .line 25
    invoke-direct {p0, p2}, LServices/CustomProgressDialog;->init(Ljava/lang/String;)V

    return-void
.end method

.method private init(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    const/4 v0, 0x1

    .line 29
    invoke-virtual {p0, v0}, LServices/CustomProgressDialog;->requestWindowFeature(I)Z

    .line 31
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "layout"

    const-string v3, "custom_progress_layout"

    const/16 v4, 0x15

    if-ge v1, v4, :cond_0

    .line 32
    iget-object v1, p0, LServices/CustomProgressDialog;->context:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 33
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v4}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v3, v2, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 34
    invoke-virtual {p0, v1}, LServices/CustomProgressDialog;->setContentView(Landroid/view/View;)V

    goto :goto_0

    .line 36
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v4, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, LServices/CustomProgressDialog;->setContentView(I)V

    :goto_0
    const/4 v1, 0x0

    .line 38
    invoke-virtual {p0, v1}, LServices/CustomProgressDialog;->setCancelable(Z)V

    .line 40
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v3, "progress_layout"

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, LServices/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 41
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v4, "progress_bar"

    invoke-virtual {v3, v4}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, LServices/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ProgressBar;

    .line 42
    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v5, "progress_text"

    invoke-virtual {v4, v5}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, LServices/CustomProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 45
    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    :cond_1
    if-nez v4, :cond_2

    return-void

    :cond_2
    if-nez p1, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    .line 50
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    or-int/2addr v0, v3

    if-eqz v0, :cond_5

    const/16 p1, 0x8

    .line 51
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 52
    invoke-virtual {p0}, LServices/CustomProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 55
    :cond_5
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void
.end method


# virtual methods
.method public hideProgressDialog()V
    .locals 1

    .line 67
    invoke-virtual {p0}, LServices/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {p0}, LServices/CustomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public showProgressDialog()V
    .locals 1

    .line 61
    invoke-virtual {p0}, LServices/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    invoke-virtual {p0}, LServices/CustomProgressDialog;->show()V

    :cond_0
    return-void
.end method
