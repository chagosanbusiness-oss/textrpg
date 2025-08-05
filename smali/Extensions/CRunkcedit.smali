.class public LExtensions/CRunkcedit;
.super LExtensions/CRunViewExtension;
.source "CRunkcedit.java"


# static fields
.field private static fieldCallback:Landroid/view/ActionMode$Callback;


# instance fields
.field private IMEOptions:I

.field private InputTypeKB:I

.field private bColor:I

.field private bHasFocus:Z

.field private bReadOnly:Z

.field private caretPosition:I

.field private enabled_perms:Z

.field private expRet:LExpressions/CValue;

.field private fColor:I

.field private field:Landroid/widget/EditText;

.field private firstTime:Z

.field private fitfontsize:I

.field private flags:I

.field private font:LServices/CFontInfo;

.field private imm:Landroid/view/inputmethod/InputMethodManager;

.field private kbCount:I

.field private lColor:I

.field private lastkey:I

.field private mWatch:Landroid/text/TextWatcher;

.field private modified:Z

.field nDensity:F

.field private onCleanBuffer:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, LExtensions/CRunViewExtension;-><init>()V

    const/high16 v0, -0x1000000

    .line 80
    iput v0, p0, LExtensions/CRunkcedit;->fColor:I

    const/4 v0, -0x1

    .line 81
    iput v0, p0, LExtensions/CRunkcedit;->bColor:I

    const v0, -0xcccccd

    .line 82
    iput v0, p0, LExtensions/CRunkcedit;->lColor:I

    const v0, 0x80001

    .line 84
    iput v0, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    const/4 v0, 0x0

    .line 85
    iput v0, p0, LExtensions/CRunkcedit;->IMEOptions:I

    .line 86
    iput v0, p0, LExtensions/CRunkcedit;->flags:I

    .line 88
    iput-boolean v0, p0, LExtensions/CRunkcedit;->bHasFocus:Z

    .line 89
    iput-boolean v0, p0, LExtensions/CRunkcedit;->bReadOnly:Z

    .line 90
    iput v0, p0, LExtensions/CRunkcedit;->kbCount:I

    .line 91
    iput v0, p0, LExtensions/CRunkcedit;->lastkey:I

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, LExtensions/CRunkcedit;->imm:Landroid/view/inputmethod/InputMethodManager;

    .line 98
    iput-object v0, p0, LExtensions/CRunkcedit;->mWatch:Landroid/text/TextWatcher;

    .line 100
    iput-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/4 v0, 0x0

    .line 102
    iput v0, p0, LExtensions/CRunkcedit;->nDensity:F

    .line 108
    new-instance v0, LExtensions/CRunkcedit$1;

    invoke-direct {v0, p0}, LExtensions/CRunkcedit$1;-><init>(LExtensions/CRunkcedit;)V

    iput-object v0, p0, LExtensions/CRunkcedit;->onCleanBuffer:Ljava/lang/Runnable;

    return-void
.end method

.method private LoadEdit(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "filename"
        }
    .end annotation

    .line 723
    :try_start_0
    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 727
    new-instance v0, LServices/UnicodeReader;

    iget-object v1, p1, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, LServices/UnicodeReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 728
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 733
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 734
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_1

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    .line 738
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v0, 0x1

    .line 740
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 741
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 743
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 745
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 748
    iget-object v1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 749
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 750
    invoke-virtual {p1}, LApplication/CRunApp$HFile;->close()V

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 745
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 746
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic access$000(LExtensions/CRunkcedit;)I
    .locals 0

    .line 70
    iget p0, p0, LExtensions/CRunkcedit;->lastkey:I

    return p0
.end method

.method static synthetic access$002(LExtensions/CRunkcedit;I)I
    .locals 0

    .line 70
    iput p1, p0, LExtensions/CRunkcedit;->lastkey:I

    return p1
.end method

.method static synthetic access$100(LExtensions/CRunkcedit;)Ljava/lang/Runnable;
    .locals 0

    .line 70
    iget-object p0, p0, LExtensions/CRunkcedit;->onCleanBuffer:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(LExtensions/CRunkcedit;)Landroid/widget/EditText;
    .locals 0

    .line 70
    iget-object p0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$302(LExtensions/CRunkcedit;I)I
    .locals 0

    .line 70
    iput p1, p0, LExtensions/CRunkcedit;->caretPosition:I

    return p1
.end method

.method static synthetic access$400(LExtensions/CRunkcedit;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, LExtensions/CRunkcedit;->bHasFocus:Z

    return p0
.end method

.method static synthetic access$402(LExtensions/CRunkcedit;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, LExtensions/CRunkcedit;->bHasFocus:Z

    return p1
.end method

.method static synthetic access$502(LExtensions/CRunkcedit;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, LExtensions/CRunkcedit;->modified:Z

    return p1
.end method

.method static synthetic access$600(LExtensions/CRunkcedit;)I
    .locals 0

    .line 70
    iget p0, p0, LExtensions/CRunkcedit;->kbCount:I

    return p0
.end method

.method static synthetic access$602(LExtensions/CRunkcedit;I)I
    .locals 0

    .line 70
    iput p1, p0, LExtensions/CRunkcedit;->kbCount:I

    return p1
.end method

.method static synthetic access$700(LExtensions/CRunkcedit;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, LExtensions/CRunkcedit;->LoadEdit(Ljava/lang/String;)V

    return-void
.end method

.method private pixelsToSp(F)F
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "px"
        }
    .end annotation

    .line 193
    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr p1, v0

    return p1
.end method

.method private replaceSelection(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "replacement"
        }
    .end annotation

    .line 703
    iget-object v0, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/EditText;

    .line 705
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 707
    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v2

    .line 708
    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v3

    .line 710
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 711
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 713
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public ResizeToFit(LServices/CRect;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rect",
            "forceSize"
        }
    .end annotation

    .line 123
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 124
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 126
    iget v2, p1, LServices/CRect;->bottom:I

    iget v3, p1, LServices/CRect;->top:I

    sub-int/2addr v2, v3

    .line 132
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v3}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    const/4 v4, 0x1

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    :cond_0
    :goto_0
    if-eqz v7, :cond_4

    .line 135
    iget v8, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 v8, v8, 0x20

    if-nez v8, :cond_4

    int-to-float v8, v6

    .line 137
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    const/16 v8, 0x8

    const-string v9, "fFwqjWQJ"

    .line 139
    invoke-virtual {v0, v9, v5, v8, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 141
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v8

    add-int/2addr v6, v4

    if-gt v2, v8, :cond_0

    .line 147
    iget-object v7, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz v7, :cond_3

    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    if-eqz v7, :cond_3

    .line 149
    iget-object v7, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v7, v7, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v7, v7, LApplication/CRunApp;->hdr2Options:I

    const/high16 v9, 0x80000

    and-int/2addr v7, v9

    const/4 v9, 0x2

    if-nez v7, :cond_1

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x12

    if-ge v7, v10, :cond_1

    .line 151
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v7, v9, v9, v4, v9}, Landroid/widget/EditText;->setPadding(IIII)V

    goto :goto_1

    .line 154
    :cond_1
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v7, v9, v5, v9, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    :goto_1
    if-eqz p2, :cond_2

    .line 158
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/EditText;->getPaddingBottom()I

    move-result v7

    add-int/2addr v7, v9

    iget-object v9, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v9}, Landroid/widget/EditText;->getPaddingTop()I

    move-result v9

    add-int/2addr v7, v9

    .line 159
    iget-object v9, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    sub-int/2addr v8, v7

    iput v8, v9, LServices/CFontInfo;->lfHeight:I

    .line 160
    iget-object v7, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    invoke-virtual {p0, v7}, LExtensions/CRunkcedit;->updateFont(LServices/CFontInfo;)V

    .line 163
    :cond_2
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v8, p1, LServices/CRect;->right:I

    iget v9, p1, LServices/CRect;->left:I

    sub-int/2addr v8, v9

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setMinWidth(I)V

    .line 164
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v8, p1, LServices/CRect;->bottom:I

    iget v9, p1, LServices/CRect;->top:I

    sub-int/2addr v8, v9

    add-int/2addr v8, v3

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 165
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v8, p1, LServices/CRect;->bottom:I

    iget v9, p1, LServices/CRect;->top:I

    sub-int/2addr v8, v9

    add-int/2addr v8, v3

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHeight(I)V

    .line 167
    iget v7, p1, LServices/CRect;->left:I

    invoke-virtual {p0, v7}, LExtensions/CRunkcedit;->setViewX(I)V

    .line 168
    iget v7, p1, LServices/CRect;->top:I

    invoke-virtual {p0, v7}, LExtensions/CRunkcedit;->setViewY(I)V

    .line 169
    iget v7, p1, LServices/CRect;->right:I

    iget v8, p1, LServices/CRect;->left:I

    sub-int/2addr v7, v8

    invoke-virtual {p0, v7}, LExtensions/CRunkcedit;->setViewWidth(I)V

    .line 170
    iget v7, p1, LServices/CRect;->bottom:I

    iget v8, p1, LServices/CRect;->top:I

    sub-int/2addr v7, v8

    invoke-virtual {p0, v7}, LExtensions/CRunkcedit;->setViewHeight(I)V

    .line 171
    iget-object v7, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/EditText;->getTextSize()F

    move-result v7

    invoke-direct {p0, v7}, LExtensions/CRunkcedit;->pixelsToSp(F)F

    move-result v7

    float-to-int v7, v7

    iput v7, p0, LExtensions/CRunkcedit;->fitfontsize:I

    :cond_3
    const/4 v7, 0x0

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method public SetHintColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 180
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 181
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    :cond_0
    return-void
.end method

.method public SetHintText(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 186
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 188
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public SetIMEOptions(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "IMEkeyb"
        }
    .end annotation

    .line 218
    iput p1, p0, LExtensions/CRunkcedit;->IMEOptions:I

    .line 219
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 220
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/EditText;

    iget v0, p0, LExtensions/CRunkcedit;->IMEOptions:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    :cond_0
    return-void
.end method

.method public SetKeyboard(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keyb"
        }
    .end annotation

    .line 203
    iput p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    .line 205
    iget v0, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_0

    const/high16 v1, 0x20000

    or-int/2addr p1, v1

    .line 206
    iput p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    :cond_0
    and-int/lit8 p1, v0, 0x40

    if-eqz p1, :cond_1

    .line 210
    iget p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    .line 213
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 214
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/EditText;

    iget v0, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    :cond_2
    return-void
.end method

.method public action(ILActions/CActExtension;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    .line 764
    iget-object v0, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/EditText;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, ""

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 1069
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    if-eqz v0, :cond_6

    .line 1070
    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result p2

    if-nez p2, :cond_6

    .line 1072
    invoke-virtual {v0, p1, p1}, Landroid/widget/EditText;->setSelection(II)V

    .line 1073
    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    iput p1, p0, LExtensions/CRunkcedit;->caretPosition:I

    goto/16 :goto_0

    .line 1058
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1059
    iget-object v1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v1, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    if-eqz v0, :cond_6

    .line 1060
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 1062
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1063
    invoke-virtual {v1, v4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 1064
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, p2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 1065
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 1052
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunkcedit;->bColor:I

    .line 1053
    iget p2, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p2, p2, -0x5001

    iput p2, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p2, p2, 0x4000

    if-nez p2, :cond_6

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    .line 1055
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackgroundColor(I)V

    goto/16 :goto_0

    .line 1046
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunkcedit;->fColor:I

    .line 1047
    iget p2, p0, LExtensions/CRunkcedit;->flags:I

    or-int/lit16 p2, p2, -0x1001

    iput p2, p0, LExtensions/CRunkcedit;->flags:I

    .line 1048
    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setRunObjectTextColor(I)V

    goto/16 :goto_0

    .line 1042
    :pswitch_5
    invoke-virtual {v0}, Landroid/widget/EditText;->getLineCount()I

    move-result p1

    invoke-virtual {v0}, Landroid/widget/EditText;->getLineHeight()I

    move-result p2

    mul-int p1, p1, p2

    add-int/lit8 p1, p1, 0x14

    invoke-virtual {v0, v3, p1}, Landroid/widget/EditText;->scrollTo(II)V

    goto/16 :goto_0

    .line 1033
    :pswitch_6
    invoke-virtual {v0, v3, v3}, Landroid/widget/EditText;->scrollTo(II)V

    goto/16 :goto_0

    .line 1026
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 1027
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    goto/16 :goto_0

    .line 1021
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setHeight(I)V

    goto/16 :goto_0

    .line 1016
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setWidth(I)V

    goto/16 :goto_0

    .line 1009
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    invoke-virtual {p1, v0}, LObjects/CExtension;->setWidth(I)V

    .line 1010
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setHeight(I)V

    goto/16 :goto_0

    .line 1004
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    iput p2, p1, LObjects/CExtension;->hoY:I

    goto/16 :goto_0

    .line 999
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    iput p2, p1, LObjects/CExtension;->hoX:I

    goto/16 :goto_0

    .line 990
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamPosition(LRunLoop/CRun;I)LParams/CPositionInfo;

    move-result-object p1

    .line 992
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, p1, LParams/CPositionInfo;->x:I

    iput v0, p2, LObjects/CExtension;->hoX:I

    .line 993
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p1, p1, LParams/CPositionInfo;->y:I

    iput p1, p2, LObjects/CExtension;->hoY:I

    goto/16 :goto_0

    .line 979
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    new-array p2, v3, [Landroid/text/InputFilter;

    .line 982
    new-instance v0, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v0, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v0, p2, v4

    .line 984
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    goto/16 :goto_0

    .line 974
    :pswitch_f
    iput-boolean v4, p0, LExtensions/CRunkcedit;->modified:Z

    goto/16 :goto_0

    .line 969
    :pswitch_10
    iput-boolean v3, p0, LExtensions/CRunkcedit;->modified:Z

    goto/16 :goto_0

    :pswitch_11
    if-eqz v0, :cond_0

    .line 935
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 936
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 937
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setFocusable(Z)V

    const/4 p1, 0x0

    .line 938
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 940
    :cond_0
    iput-boolean v4, p0, LExtensions/CRunkcedit;->bReadOnly:Z

    goto/16 :goto_0

    :pswitch_12
    if-eqz v0, :cond_1

    .line 952
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 953
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 954
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 955
    sget-object p1, LExtensions/CRunkcedit;->fieldCallback:Landroid/view/ActionMode$Callback;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 957
    :cond_1
    iput-boolean v3, p0, LExtensions/CRunkcedit;->bReadOnly:Z

    goto/16 :goto_0

    .line 962
    :pswitch_13
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 963
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setEnabled(Z)V

    goto/16 :goto_0

    .line 945
    :pswitch_14
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 946
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setEnabled(Z)V

    goto/16 :goto_0

    .line 922
    :pswitch_15
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance p2, LExtensions/CRunkcedit$10;

    invoke-direct {p2, p0}, LExtensions/CRunkcedit$10;-><init>(LExtensions/CRunkcedit;)V

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    :pswitch_16
    if-eqz v0, :cond_6

    const/4 p1, 0x4

    .line 909
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setVisibility(I)V

    goto/16 :goto_0

    :pswitch_17
    if-eqz v0, :cond_2

    .line 902
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setVisibility(I)V

    .line 903
    :cond_2
    iput-boolean v4, p0, LExtensions/CRunkcedit;->firstTime:Z

    goto/16 :goto_0

    :pswitch_18
    if-eqz v0, :cond_6

    .line 888
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 880
    :pswitch_19
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    invoke-virtual {p1}, LApplication/CRunApp;->clipboard()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunkcedit;->replaceSelection(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 872
    :pswitch_1a
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    .line 873
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LApplication/CRunApp;->clipboard(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 862
    :pswitch_1b
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    .line 863
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LApplication/CRunApp;->clipboard(Ljava/lang/String;)V

    .line 865
    invoke-direct {p0, v2}, LExtensions/CRunkcedit;->replaceSelection(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 856
    :pswitch_1c
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunkcedit;->replaceSelection(Ljava/lang/String;)V

    .line 857
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    :pswitch_1d
    if-eqz v0, :cond_6

    .line 850
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 812
    :pswitch_1e
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamFilename(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 814
    sget-object p2, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 816
    invoke-static {p1}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 817
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p1, v0}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 819
    :cond_3
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, LExtensions/CRunkcedit$9;

    invoke-direct {v2, p0, p1, v0}, LExtensions/CRunkcedit$9;-><init>(LExtensions/CRunkcedit;Ljava/lang/String;Landroid/widget/EditText;)V

    invoke-virtual {p2, v1, v2}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto :goto_0

    .line 838
    :cond_4
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p1, v0}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 770
    :pswitch_1f
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v4}, LActions/CActExtension;->getParamFilename(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 785
    invoke-static {p1}, LServices/CServices;->canFusionRead(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 786
    invoke-direct {p0, p1}, LExtensions/CRunkcedit;->LoadEdit(Ljava/lang/String;)V

    goto :goto_0

    .line 788
    :cond_5
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, LExtensions/CRunkcedit$8;

    invoke-direct {v1, p0, p1}, LExtensions/CRunkcedit$8;-><init>(LExtensions/CRunkcedit;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    :cond_6
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_0
        :pswitch_1e
        :pswitch_0
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_0
        :pswitch_0
        :pswitch_17
        :pswitch_16
        :pswitch_0
        :pswitch_0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    if-eq p1, p2, :cond_9

    const/4 v1, 0x3

    if-eq p1, v1, :cond_8

    const/4 v1, 0x4

    if-eq p1, v1, :cond_7

    const/4 v1, 0x5

    if-eq p1, v1, :cond_2

    const/4 v1, 0x6

    if-eq p1, v1, :cond_0

    return v0

    .line 694
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    return p2

    .line 678
    :cond_2
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 680
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 684
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    :goto_1
    const/16 v2, 0x20

    if-eq v1, v2, :cond_6

    const/16 v2, 0x9

    if-ne v1, v2, :cond_4

    goto :goto_3

    :cond_4
    const/16 p1, 0x30

    if-lt v1, p1, :cond_5

    const/16 p1, 0x39

    if-gt v1, p1, :cond_5

    goto :goto_2

    :cond_5
    const/4 p2, 0x0

    :goto_2
    return p2

    .line 686
    :cond_6
    :goto_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    goto :goto_1

    .line 674
    :cond_7
    iget-boolean p1, p0, LExtensions/CRunkcedit;->bHasFocus:Z

    return p1

    .line 668
    :cond_8
    iget-boolean p1, p0, LExtensions/CRunkcedit;->modified:Z

    .line 669
    iput-boolean v0, p0, LExtensions/CRunkcedit;->modified:Z

    return p1

    .line 658
    :cond_9
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    return p1

    .line 654
    :cond_a
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b

    goto :goto_4

    :cond_b
    const/4 p2, 0x0

    :goto_4
    return p2
.end method

.method public createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 231
    new-instance p2, LExpressions/CValue;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, LExpressions/CValue;-><init>(I)V

    iput-object p2, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    .line 233
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, p2, LObjects/CExtension;->hoOEFlags:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p2, LObjects/CExtension;->hoOEFlags:I

    .line 234
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, p2, LObjects/CExtension;->hoOEFlags:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p2, LObjects/CExtension;->hoOEFlags:I

    .line 236
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v0

    iput v0, p2, LObjects/CExtension;->hoImgWidth:I

    .line 237
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result v0

    iput v0, p2, LObjects/CExtension;->hoImgHeight:I

    .line 239
    iget-object p2, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p2, p2, LApplication/CRunApp;->bUnicode:Z

    if-eqz p2, :cond_0

    .line 240
    invoke-virtual {p1}, LServices/CBinaryFile;->readLogFont()LServices/CFontInfo;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    goto :goto_0

    .line 242
    :cond_0
    invoke-virtual {p1}, LServices/CBinaryFile;->readLogFont16()LServices/CFontInfo;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    :goto_0
    const/16 p2, 0x40

    .line 244
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    .line 246
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result p2

    const/high16 v0, -0x1000000

    or-int/2addr p2, v0

    iput p2, p0, LExtensions/CRunkcedit;->fColor:I

    .line 247
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result p2

    or-int/2addr p2, v0

    iput p2, p0, LExtensions/CRunkcedit;->bColor:I

    .line 249
    iget-object p2, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p2, p2, LApplication/CRunApp;->bUnicode:Z

    if-eqz p2, :cond_1

    const/16 p2, 0x50

    .line 250
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    goto :goto_1

    :cond_1
    const/16 p2, 0x28

    .line 252
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    .line 254
    :goto_1
    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result p1

    iput p1, p0, LExtensions/CRunkcedit;->flags:I

    .line 256
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    const/high16 p2, 0x80000

    and-int/2addr p1, p2

    if-eqz p1, :cond_2

    .line 257
    iget-object p1, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v1, p1, LServices/CFontInfo;->font:Landroid/graphics/Typeface;

    .line 260
    :cond_2
    new-instance p1, LExtensions/CRunkcedit$2;

    iget-object v1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    invoke-virtual {v1}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, p0, v1}, LExtensions/CRunkcedit$2;-><init>(LExtensions/CRunkcedit;Landroid/content/Context;)V

    iput-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const p1, 0x80001

    .line 300
    iput p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    .line 302
    new-instance p1, LExtensions/CRunkcedit$3;

    invoke-direct {p1, p0}, LExtensions/CRunkcedit$3;-><init>(LExtensions/CRunkcedit;)V

    sput-object p1, LExtensions/CRunkcedit;->fieldCallback:Landroid/view/ActionMode$Callback;

    .line 325
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2, v1, p3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 326
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const v3, 0x800013

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 328
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 p1, p1, 0x10

    const/4 v3, 0x0

    if-eqz p1, :cond_3

    .line 329
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 330
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 331
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    sget-object v4, LExtensions/CRunkcedit;->fieldCallback:Landroid/view/ActionMode$Callback;

    invoke-virtual {p1, v4}, Landroid/widget/EditText;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    goto :goto_2

    .line 334
    :cond_3
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 335
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 336
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 339
    :goto_2
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 p1, p1, 0x20

    const/high16 v4, 0x20000

    if-eqz p1, :cond_4

    .line 340
    iget p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    or-int/2addr p1, v4

    iput p1, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    .line 341
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const v5, 0x800033

    invoke-virtual {p1, v5}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_3

    .line 344
    :cond_4
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->setSingleLine()V

    .line 347
    :goto_3
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 v5, p1, 0x40

    if-eqz v5, :cond_5

    .line 348
    iget v5, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    or-int/lit16 v5, v5, 0x80

    iput v5, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    :cond_5
    and-int/lit16 p1, p1, 0x100

    if-eqz p1, :cond_6

    .line 352
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/4 v5, 0x4

    invoke-virtual {p1, v5}, Landroid/widget/EditText;->setVisibility(I)V

    .line 354
    :cond_6
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x4000

    if-eqz p1, :cond_7

    .line 355
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 357
    :cond_7
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    const/high16 v3, 0x10000

    and-int/2addr p1, v3

    if-eqz p1, :cond_8

    .line 358
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 360
    :cond_8
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/2addr p1, v4

    if-eqz p1, :cond_9

    .line 361
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/4 v3, 0x5

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 366
    :cond_9
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 v3, p1, 0x1

    if-nez v3, :cond_b

    and-int/2addr p1, v1

    if-eqz p1, :cond_a

    goto :goto_4

    .line 371
    :cond_a
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 372
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setHorizontalScrollBarEnabled(Z)V

    goto :goto_5

    .line 367
    :cond_b
    :goto_4
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 368
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setHorizontalScrollBarEnabled(Z)V

    .line 378
    :goto_5
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 v3, p1, 0x4

    if-nez v3, :cond_d

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_c

    goto :goto_6

    .line 382
    :cond_c
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/ArrowKeyMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    goto :goto_7

    .line 379
    :cond_d
    :goto_6
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setVerticalScrollBarEnabled(Z)V

    .line 385
    :goto_7
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x1000

    if-nez p1, :cond_e

    .line 386
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    new-instance v3, Landroid/content/res/ColorStateList;

    const/4 v4, 0x3

    new-array v5, v4, [[I

    new-array v6, v2, [I

    const v7, -0x10100a7

    aput v7, v6, p3

    aput-object v6, v5, p3

    new-array v6, v2, [I

    const v7, -0x101009c

    aput v7, v6, p3

    aput-object v6, v5, v2

    new-array v6, p3, [I

    aput-object v6, v5, v1

    new-array v4, v4, [I

    iget v6, p0, LExtensions/CRunkcedit;->fColor:I

    aput v6, v4, p3

    aput v6, v4, v2

    aput v6, v4, v1

    invoke-direct {v3, v5, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 399
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x4000

    if-nez p1, :cond_e

    .line 400
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v1, p0, LExtensions/CRunkcedit;->bColor:I

    or-int/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 404
    :cond_e
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_11

    .line 405
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 406
    iget v1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 v3, v1, 0x1000

    if-nez v3, :cond_f

    and-int/lit16 v3, v1, 0x4000

    if-nez v3, :cond_f

    .line 407
    iget v1, p0, LExtensions/CRunkcedit;->bColor:I

    or-int/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_8

    :cond_f
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_10

    .line 409
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_10
    :goto_8
    const/high16 v1, 0x40000000    # 2.0f

    .line 410
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 411
    invoke-virtual {p1, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 412
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 415
    :cond_11
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x2000

    if-eqz p1, :cond_12

    .line 416
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/high16 v0, 0x3fc00000    # 1.5f

    const v1, -0xbbbbbc

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/widget/EditText;->setShadowLayer(FFFI)V

    .line 418
    :cond_12
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    new-instance v0, LExtensions/CRunkcedit$4;

    invoke-direct {v0, p0}, LExtensions/CRunkcedit$4;-><init>(LExtensions/CRunkcedit;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 435
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    new-instance v0, LExtensions/CRunkcedit$5;

    invoke-direct {v0, p0}, LExtensions/CRunkcedit$5;-><init>(LExtensions/CRunkcedit;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 457
    new-instance p1, LExtensions/CRunkcedit$6;

    invoke-direct {p1, p0}, LExtensions/CRunkcedit$6;-><init>(LExtensions/CRunkcedit;)V

    iput-object p1, p0, LExtensions/CRunkcedit;->mWatch:Landroid/text/TextWatcher;

    .line 498
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    new-instance v0, LExtensions/CRunkcedit$7;

    invoke-direct {v0, p0}, LExtensions/CRunkcedit$7;-><init>(LExtensions/CRunkcedit;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 507
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget-object v0, p0, LExtensions/CRunkcedit;->mWatch:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 509
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v0, p0, LExtensions/CRunkcedit;->InputTypeKB:I

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 510
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setCursorVisible(Z)V

    .line 512
    iput-boolean p3, p0, LExtensions/CRunkcedit;->modified:Z

    .line 513
    iput-boolean v2, p0, LExtensions/CRunkcedit;->firstTime:Z

    .line 515
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setView(Landroid/view/View;)V

    .line 516
    iget-object p1, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->updateFont(LServices/CFontInfo;)V

    .line 517
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 p1, p1, 0x20

    if-nez p1, :cond_15

    .line 519
    iget-object p1, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object p1, p1, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p1, p1, LApplication/CRunApp;->hdr2Options:I

    and-int/2addr p1, p2

    if-nez p1, :cond_13

    .line 521
    new-instance p1, LServices/CRect;

    invoke-direct {p1}, LServices/CRect;-><init>()V

    .line 522
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p2, p2, LObjects/CExtension;->hoX:I

    iput p2, p1, LServices/CRect;->left:I

    .line 523
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p2, p2, LObjects/CExtension;->hoY:I

    iput p2, p1, LServices/CRect;->top:I

    .line 524
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p2, p2, LObjects/CExtension;->hoX:I

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr p2, v0

    iput p2, p1, LServices/CRect;->right:I

    .line 525
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p2, p2, LObjects/CExtension;->hoY:I

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr p2, v0

    iput p2, p1, LServices/CRect;->bottom:I

    .line 526
    invoke-virtual {p0, p1, p3}, LExtensions/CRunkcedit;->ResizeToFit(LServices/CRect;Z)V

    goto :goto_a

    .line 531
    :cond_13
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSize()F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    add-int/lit8 p1, p1, 0x6

    .line 532
    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgHeight:I

    if-le p1, v0, :cond_14

    goto :goto_9

    :cond_14
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoImgHeight:I

    :goto_9
    iput p1, p2, LObjects/CExtension;->hoImgHeight:I

    .line 534
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget-object p2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p2, p2, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setHeight(I)V

    .line 535
    iget-object p1, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget p1, p1, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setViewHeight(I)V

    .line 542
    :cond_15
    :goto_a
    iput-boolean p3, p0, LExtensions/CRunkcedit;->enabled_perms:Z

    .line 544
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x16

    if-le p1, p2, :cond_16

    .line 545
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p2, "android.permission.READ_EXTERNAL_STORAGE"

    const-string p3, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2, p3}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->hasAllPermissionsGranted([Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunkcedit;->enabled_perms:Z

    goto :goto_b

    .line 548
    :cond_16
    iput-boolean v2, p0, LExtensions/CRunkcedit;->enabled_perms:Z

    .line 551
    :goto_b
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_17

    .line 553
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 554
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_17
    return-void
.end method

.method public destroyRunObject(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 592
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget-object v0, p0, LExtensions/CRunkcedit;->mWatch:Landroid/text/TextWatcher;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 593
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 594
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const/4 p1, 0x0

    .line 595
    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setView(Landroid/view/View;)V

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    .line 1084
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1086
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1087
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 1167
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1168
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1159
    :pswitch_0
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1160
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    if-eqz p1, :cond_1

    .line 1161
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget v0, p0, LExtensions/CRunkcedit;->caretPosition:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1162
    :cond_1
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1154
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1155
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1149
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1150
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1144
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLineCount()I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1145
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1138
    :pswitch_4
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1139
    iget-object v0, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    const/16 v2, 0xd

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1140
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1125
    :pswitch_5
    new-instance p1, LServices/CFuncVal;

    invoke-direct {p1}, LServices/CFuncVal;-><init>()V

    .line 1126
    iget-object v0, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LServices/CFuncVal;->parse(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 1131
    :cond_2
    iget-object v0, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget-wide v1, p1, LServices/CFuncVal;->doubleValue:D

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    goto :goto_0

    .line 1128
    :cond_3
    iget-object v0, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget p1, p1, LServices/CFuncVal;->intValue:I

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1134
    :goto_0
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1119
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1120
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1114
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgWidth:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1115
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1109
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoY:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1110
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1104
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1105
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1099
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1100
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    .line 1094
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1095
    iget-object p1, p0, LExtensions/CRunkcedit;->expRet:LExpressions/CValue;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getFitFontSize()I
    .locals 1

    .line 199
    iget v0, p0, LExtensions/CRunkcedit;->fitfontsize:I

    return v0
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    .line 601
    iget-object v0, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    return-object v0
.end method

.method public handleRunObject()I
    .locals 4

    .line 561
    invoke-super {p0}, LExtensions/CRunViewExtension;->handleRunObject()I

    .line 563
    iget-object v0, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 564
    iget v0, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 v0, v0, 0x100

    if-nez v0, :cond_3

    iget-boolean v0, p0, LExtensions/CRunkcedit;->firstTime:Z

    if-eqz v0, :cond_3

    .line 566
    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-object v0, v0, LApplication/CRunApp;->parentApp:LApplication/CRunApp;

    if-eqz v0, :cond_1

    .line 568
    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    iget-object v2, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v2, v2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v2, v2, LApplication/CRunApp;->absoluteX:I

    add-int/2addr v0, v2

    .line 569
    iget-object v2, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v2, v2, LObjects/CExtension;->hoY:I

    iget-object v3, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v3, v3, LApplication/CRunApp;->absoluteY:I

    add-int/2addr v2, v3

    .line 570
    iget-object v3, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v3, v3, LApplication/CRunApp;->widthSetting:I

    if-gt v0, v3, :cond_0

    iget-object v3, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v3, v3, LObjects/CExtension;->hoImgWidth:I

    add-int/2addr v0, v3

    if-ltz v0, :cond_0

    iget-object v0, p0, LExtensions/CRunkcedit;->rh:LRunLoop/CRun;

    iget-object v0, v0, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->heightSetting:I

    if-gt v2, v0, :cond_0

    iget-object v0, p0, LExtensions/CRunkcedit;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgHeight:I

    add-int/2addr v2, v0

    if-gez v2, :cond_2

    .line 575
    :cond_0
    iget-object v0, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 580
    :cond_1
    iget-object v0, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 582
    :cond_2
    :goto_0
    iput-boolean v1, p0, LExtensions/CRunkcedit;->firstTime:Z

    :cond_3
    return v1
.end method

.method public setRunObjectFont(LServices/CFontInfo;LServices/CRect;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "font",
            "rc"
        }
    .end annotation

    .line 607
    iput-object p1, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    if-eqz p2, :cond_0

    .line 610
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setViewWidth(I)V

    .line 611
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit8 p1, p1, 0x20

    if-nez p1, :cond_0

    .line 612
    iget p1, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->setViewHeight(I)V

    .line 615
    :cond_0
    iget-object p1, p0, LExtensions/CRunkcedit;->font:LServices/CFontInfo;

    invoke-virtual {p0, p1}, LExtensions/CRunkcedit;->updateFont(LServices/CFontInfo;)V

    .line 616
    invoke-virtual {p0}, LExtensions/CRunkcedit;->updateLayout()V

    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    .line 622
    iput p1, p0, LExtensions/CRunkcedit;->fColor:I

    .line 623
    iget-object p1, p0, LExtensions/CRunkcedit;->view:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 624
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x1000

    if-nez p1, :cond_0

    .line 625
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    new-instance v1, Landroid/content/res/ColorStateList;

    const/4 v2, 0x3

    new-array v3, v2, [[I

    const/4 v4, 0x1

    new-array v5, v4, [I

    const v6, -0x10100a7

    const/4 v7, 0x0

    aput v6, v5, v7

    aput-object v5, v3, v7

    new-array v5, v4, [I

    const v6, -0x101009c

    aput v6, v5, v7

    aput-object v5, v3, v4

    new-array v5, v7, [I

    const/4 v6, 0x2

    aput-object v5, v3, v6

    new-array v2, v2, [I

    iget v5, p0, LExtensions/CRunkcedit;->fColor:I

    aput v5, v2, v7

    aput v5, v2, v4

    aput v5, v2, v6

    invoke-direct {v1, v3, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 638
    iget p1, p0, LExtensions/CRunkcedit;->flags:I

    and-int/lit16 p1, p1, 0x4000

    if-nez p1, :cond_0

    .line 639
    iget-object p1, p0, LExtensions/CRunkcedit;->field:Landroid/widget/EditText;

    iget v1, p0, LExtensions/CRunkcedit;->bColor:I

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 642
    :cond_0
    invoke-virtual {p0}, LExtensions/CRunkcedit;->updateLayout()V

    :cond_1
    return-void
.end method
