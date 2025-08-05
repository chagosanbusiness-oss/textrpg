.class public LExtensions/CRunkclist;
.super LExtensions/CRunViewExtension;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunkclist$BadIndexException;,
        LExtensions/CRunkclist$fusionListAdapter;,
        LExtensions/CRunkclist$ListData;
    }
.end annotation


# static fields
.field public static fusionListComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "LExtensions/CRunkclist$ListData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field UseSystemFont:Z

.field UseSystem_color:Z

.field adapter:Landroid/widget/BaseAdapter;

.field b3dlook:Z

.field bColor:I

.field bVisible:Z

.field clickLoop:I

.field private enabled_perms:Z

.field expRet:LExpressions/CValue;

.field fColor:I

.field private field:Landroid/widget/ListView;

.field firstTime:Z

.field flags:I

.field private font:LServices/CFontInfo;

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LExtensions/CRunkclist$ListData;",
            ">;"
        }
    .end annotation
.end field

.field list_idx:I

.field modified:Z

.field oneBased:Z

.field onfocus:Z

.field scale:F

.field scrollToNewLine:Z

.field selection:I

.field sort:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 97
    new-instance v0, LExtensions/CRunkclist$1;

    invoke-direct {v0}, LExtensions/CRunkclist$1;-><init>()V

    sput-object v0, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 232
    invoke-direct {p0}, LExtensions/CRunViewExtension;-><init>()V

    .line 233
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-void
.end method

.method private TextHeight(LServices/CFontInfo;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "font"
        }
    .end annotation

    .line 1300
    new-instance v0, Landroid/graphics/Paint;

    const/16 v1, 0x41

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 1302
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1303
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1304
    iget p1, p1, LServices/CFontInfo;->lfHeight:I

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1306
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    const-string v1, "WqyQfzAMm"

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 1307
    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1309
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    return p1
.end method

.method static synthetic access$100(LExtensions/CRunkclist;)LServices/CFontInfo;
    .locals 0

    .line 69
    iget-object p0, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    return-object p0
.end method

.method static synthetic access$200(LExtensions/CRunkclist;LServices/CFontInfo;)I
    .locals 0

    .line 69
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->TextHeight(LServices/CFontInfo;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(LExtensions/CRunkclist;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->loadList(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(LExtensions/CRunkclist;Ljava/lang/String;Z)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, LExtensions/CRunkclist;->fillFolderList(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$500(LExtensions/CRunkclist;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->saveList(Ljava/lang/String;)V

    return-void
.end method

.method private addLine(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 249
    new-instance v0, LExtensions/CRunkclist$ListData;

    invoke-direct {v0, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 250
    invoke-virtual {v0, p1}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 251
    invoke-virtual {v0, p1}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 252
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, LExtensions/CRunkclist;->list_idx:I

    .line 256
    iget-boolean p1, p0, LExtensions/CRunkclist;->sort:Z

    if-eqz p1, :cond_0

    .line 257
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    sget-object v0, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 259
    :cond_0
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_1

    .line 260
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 262
    :cond_1
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 263
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/ListView;

    iget v0, p0, LExtensions/CRunkclist;->list_idx:I

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    :cond_2
    return-void
.end method

.method private createView()V
    .locals 5

    .line 343
    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getControlsContext()Landroid/content/Context;

    move-result-object v0

    .line 345
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    const/4 v2, 0x1

    .line 347
    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setFocusable(Z)V

    .line 348
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setFocusableInTouchMode(Z)V

    .line 349
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setClickable(Z)V

    .line 351
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setSelected(Z)V

    .line 353
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v3, LExtensions/CRunkclist$2;

    invoke-direct {v3, p0}, LExtensions/CRunkclist$2;-><init>(LExtensions/CRunkclist;)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 375
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v3, LExtensions/CRunkclist$3;

    invoke-direct {v3, p0}, LExtensions/CRunkclist$3;-><init>(LExtensions/CRunkclist;)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 391
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v3, LExtensions/CRunkclist$4;

    invoke-direct {v3, p0}, LExtensions/CRunkclist$4;-><init>(LExtensions/CRunkclist;)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 402
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v3, LExtensions/CRunkclist$5;

    invoke-direct {v3, p0}, LExtensions/CRunkclist$5;-><init>(LExtensions/CRunkclist;)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 422
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    iget v3, p0, LExtensions/CRunkclist;->flags:I

    and-int/lit8 v3, v3, 0x2

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 426
    iget-boolean v1, p0, LExtensions/CRunkclist;->UseSystemFont:Z

    if-nez v1, :cond_1

    .line 427
    new-instance v1, LExtensions/CRunkclist$fusionListAdapter;

    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v4, "layout/fusion_simple_list"

    invoke-virtual {v3, v4}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-direct {v1, p0, v0, v3, v4}, LExtensions/CRunkclist$fusionListAdapter;-><init>(LExtensions/CRunkclist;Landroid/content/Context;ILjava/util/List;)V

    iput-object v1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    goto :goto_1

    .line 429
    :cond_1
    new-instance v1, LExtensions/CRunkclist$fusionListAdapter;

    iget-object v3, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-direct {v1, p0, v0, v4, v3}, LExtensions/CRunkclist$fusionListAdapter;-><init>(LExtensions/CRunkclist;Landroid/content/Context;ILjava/util/List;)V

    iput-object v1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    .line 432
    :goto_1
    invoke-direct {p0}, LExtensions/CRunkclist;->listBackColor()V

    .line 433
    invoke-direct {p0}, LExtensions/CRunkclist;->listTextColor()V

    .line 435
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    iget-object v1, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    iget v1, v1, LServices/CFontInfo;->lfHeight:I

    add-int/lit8 v1, v1, 0x5

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 437
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 439
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 440
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    iget-object v1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 442
    iget-object v0, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 444
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, LExtensions/CRunkclist;->setView(Landroid/view/View;)V

    .line 445
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 446
    iput-boolean v2, p0, LExtensions/CRunkclist;->firstTime:Z

    return-void
.end method

.method private fillFolderList(Ljava/lang/String;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "startfolder",
            "mode"
        }
    .end annotation

    .line 676
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 677
    iput-boolean v0, p0, LExtensions/CRunkclist;->enabled_perms:Z

    .line 682
    :try_start_0
    invoke-static {p1}, LServices/CServices;->getFiles(Ljava/lang/String;)[Ljava/io/File;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    if-eqz p2, :cond_0

    .line 684
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 685
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, LExtensions/CRunkclist;->addLine(Ljava/lang/String;)V

    goto :goto_1

    .line 688
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_1

    .line 689
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, LExtensions/CRunkclist;->addLine(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    nop

    .line 696
    :cond_2
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_3

    .line 697
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 698
    :cond_3
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    iput p1, p0, LExtensions/CRunkclist;->list_idx:I

    return-void
.end method

.method private fixIndexBase(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 586
    iget-boolean v0, p0, LExtensions/CRunkclist;->oneBased:Z

    add-int/2addr p1, v0

    return p1
.end method

.method private getIndexParameter(LActions/CActExtension;IZ)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "act",
            "index",
            "verify"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            LExtensions/CRunkclist$BadIndexException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 574
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    iget-boolean p2, p0, LExtensions/CRunkclist;->oneBased:Z

    goto :goto_0

    .line 576
    :cond_0
    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p1, v0, p2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    iget-boolean p2, p0, LExtensions/CRunkclist;->oneBased:Z

    :goto_0
    sub-int/2addr p1, p2

    if-eqz p3, :cond_2

    .line 578
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_1

    if-ltz p1, :cond_1

    goto :goto_1

    .line 579
    :cond_1
    new-instance p1, LExtensions/CRunkclist$BadIndexException;

    invoke-direct {p1, p0}, LExtensions/CRunkclist$BadIndexException;-><init>(LExtensions/CRunkclist;)V

    throw p1

    :cond_2
    :goto_1
    return p1
.end method

.method private listBackColor()V
    .locals 8

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 508
    fill-array-data v0, :array_0

    .line 510
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    if-eqz v1, :cond_6

    .line 511
    iget-boolean v1, p0, LExtensions/CRunkclist;->b3dlook:Z

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v3, 0x1

    const/high16 v4, -0x1000000

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    .line 512
    iget-boolean v1, p0, LExtensions/CRunkclist;->UseSystem_color:Z

    const/4 v6, 0x2

    if-nez v1, :cond_0

    aput v5, v0, v5

    .line 514
    iget v1, p0, LExtensions/CRunkclist;->bColor:I

    or-int/2addr v1, v4

    aput v1, v0, v3

    aput v5, v0, v6

    goto :goto_0

    .line 518
    :cond_0
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v1}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v7, 0x1060009

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    aput v1, v0, v5

    xor-int/lit8 v7, v1, -0x1

    aput v7, v0, v3

    aput v1, v0, v6

    .line 523
    :goto_0
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v1, v6, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 524
    iget v6, p0, LExtensions/CRunkclist;->flags:I

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_1

    .line 525
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 526
    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 528
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-ge v1, v2, :cond_2

    .line 529
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 531
    :cond_2
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 534
    :cond_3
    iget-boolean v0, p0, LExtensions/CRunkclist;->UseSystem_color:Z

    if-nez v0, :cond_5

    .line 535
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 536
    iget v1, p0, LExtensions/CRunkclist;->bColor:I

    or-int/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 537
    iget v1, p0, LExtensions/CRunkclist;->flags:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_4

    .line 538
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 539
    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 541
    :cond_4
    iget-object v1, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 545
    :cond_5
    :goto_1
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    invoke-virtual {v0, v5}, Landroid/widget/ListView;->setCacheColorHint(I)V

    :cond_6
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private listTextColor()V
    .locals 8

    .line 552
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    if-eqz v0, :cond_1

    const/4 v1, 0x3

    new-array v1, v1, [I

    .line 553
    fill-array-data v1, :array_0

    .line 556
    iget-boolean v2, p0, LExtensions/CRunkclist;->b3dlook:Z

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    if-eqz v2, :cond_0

    aput v6, v1, v6

    .line 558
    iget v2, p0, LExtensions/CRunkclist;->fColor:I

    add-int/2addr v2, v5

    aput v2, v1, v4

    aput v6, v1, v3

    goto :goto_0

    .line 562
    :cond_0
    iget v2, p0, LExtensions/CRunkclist;->fColor:I

    add-int v7, v2, v5

    aput v7, v1, v6

    add-int v6, v2, v5

    aput v6, v1, v4

    add-int/2addr v2, v5

    aput v2, v1, v3

    .line 566
    :goto_0
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v2, v3, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 567
    iget-object v0, p0, LExtensions/CRunkclist;->field:Landroid/widget/ListView;

    iget-object v1, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    iget v1, v1, LServices/CFontInfo;->lfHeight:I

    add-int/lit8 v1, v1, 0x5

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private loadList(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "filename"
        }
    .end annotation

    .line 645
    :try_start_0
    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {v0, p1}, LObjects/CExtension;->openHFile(Ljava/lang/String;)LApplication/CRunApp$HFile;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 647
    new-instance v0, LServices/UnicodeReader;

    iget-object v1, p1, LApplication/CRunApp$HFile;->stream:Ljava/io/InputStream;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, LServices/UnicodeReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 648
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 650
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 652
    new-instance v2, LExtensions/CRunkclist$ListData;

    invoke-direct {v2, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 653
    invoke-virtual {v2, v0}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 654
    invoke-virtual {v2, v0}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 655
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 657
    :cond_0
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LExtensions/CRunkclist;->list_idx:I

    .line 659
    iget-boolean v0, p0, LExtensions/CRunkclist;->sort:Z

    if-eqz v0, :cond_1

    .line 660
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    sget-object v2, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 662
    :cond_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 663
    invoke-virtual {p1}, LApplication/CRunApp$HFile;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 670
    :cond_2
    :goto_1
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_3

    .line 671
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_3
    return-void
.end method

.method private saveList(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "path"
        }
    .end annotation

    .line 706
    :try_start_0
    sget-object v0, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    .line 708
    invoke-static {p1}, LServices/CServices;->allowWriteFileMode(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "\n"

    if-eqz v0, :cond_1

    .line 710
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V

    .line 712
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LExtensions/CRunkclist$ListData;

    .line 714
    iget-object v3, v3, LExtensions/CRunkclist$ListData;->data:Ljava/lang/String;

    sget-object v4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v4, v4, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 715
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_0

    .line 717
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 718
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_2

    .line 724
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 725
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {v2, v0}, LServices/CServices;->saveFile(Landroid/content/Context;Ljava/io/File;)Ljava/io/OutputStream;

    move-result-object v0

    .line 726
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_3

    .line 729
    iget-object v3, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LExtensions/CRunkclist$ListData;

    .line 731
    iget-object v4, v4, LExtensions/CRunkclist$ListData;->data:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 732
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 734
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v2, v2, LRuntime/MMFRuntime;->charSet:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 735
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 738
    :cond_3
    :goto_2
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 739
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 740
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-static {p1, v0}, LServices/CServices;->makeFileVisible(Landroid/content/Context;Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_4
    return-void
.end method

.method private setListLine(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 632
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 634
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocusFromTouch()Z

    .line 635
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    .line 637
    :cond_0
    iput p1, p0, LExtensions/CRunkclist;->selection:I

    return-void
.end method


# virtual methods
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

    const/4 v0, -0x1

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v2, 0x0

    if-eqz p1, :cond_12

    const/16 v3, 0x1d

    const/4 v4, 0x1

    if-eq p1, v3, :cond_11

    const/16 v3, 0x1e

    if-eq p1, v3, :cond_10

    const/16 v3, 0x12

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    .line 1071
    :pswitch_0
    :try_start_0
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunkclist;->bColor:I

    .line 1072
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 1073
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->forceLayout()V

    goto/16 :goto_2

    .line 1064
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamColour(LRunLoop/CRun;I)I

    move-result p1

    iput p1, p0, LExtensions/CRunkclist;->fColor:I

    .line 1065
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 1066
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->forceLayout()V

    goto/16 :goto_2

    .line 1056
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    iput p1, p0, LExtensions/CRunkclist;->selection:I

    .line 1057
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 1058
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/ListView;

    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v4

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    goto/16 :goto_2

    .line 1047
    :pswitch_3
    invoke-direct {p0, p2, v2, v4}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 1048
    iput p1, p0, LExtensions/CRunkclist;->selection:I

    .line 1049
    iget-object p2, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p2, :cond_15

    .line 1050
    iget-object p2, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast p2, Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setSelection(I)V

    goto/16 :goto_2

    .line 1039
    :pswitch_4
    iput v2, p0, LExtensions/CRunkclist;->selection:I

    .line 1040
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 1041
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    check-cast p1, Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setSelection(I)V

    .line 1042
    :cond_0
    iput v2, p0, LExtensions/CRunkclist;->list_idx:I

    goto/16 :goto_2

    .line 1032
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 1033
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    goto/16 :goto_2

    .line 1027
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setHeight(I)V

    goto/16 :goto_2

    .line 1022
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setWidth(I)V

    goto/16 :goto_2

    .line 1017
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    iget-object v1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v1, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, v0, p2}, LObjects/CExtension;->setSize(II)V

    goto/16 :goto_2

    .line 1012
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setY(I)V

    goto/16 :goto_2

    .line 1007
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LObjects/CExtension;->setX(I)V

    goto/16 :goto_2

    .line 999
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamPosition(LRunLoop/CRun;I)LParams/CPositionInfo;

    move-result-object p1

    .line 1001
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget v0, p1, LParams/CPositionInfo;->x:I

    iget p1, p1, LParams/CPositionInfo;->y:I

    invoke-virtual {p2, v0, p1}, LObjects/CExtension;->setPosition(II)V

    goto/16 :goto_2

    .line 993
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 994
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    goto/16 :goto_2

    .line 987
    :pswitch_d
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 988
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setEnabled(Z)V

    goto/16 :goto_2

    .line 974
    :pswitch_e
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    new-instance p2, LExtensions/CRunkclist$10;

    invoke-direct {p2, p0}, LExtensions/CRunkclist$10;-><init>(LExtensions/CRunkclist;)V

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->runOnRuntimeThread(Ljava/lang/Runnable;)V

    goto/16 :goto_2

    .line 968
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_15

    .line 969
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_2

    .line 960
    :pswitch_10
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-nez p1, :cond_1

    .line 961
    iput-boolean v4, p0, LExtensions/CRunkclist;->bVisible:Z

    goto/16 :goto_2

    .line 963
    :cond_1
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_2

    .line 952
    :pswitch_11
    invoke-direct {p0, p2, v2, v4}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 954
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->setListLine(I)V

    goto/16 :goto_2

    .line 940
    :pswitch_12
    invoke-direct {p0, p2, v2, v4}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 941
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p2, :cond_2

    if-ltz p1, :cond_2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_2

    .line 942
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 943
    :cond_2
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    iput p1, p0, LExtensions/CRunkclist;->selection:I

    .line 944
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_15

    .line 945
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2

    .line 909
    :pswitch_13
    invoke-direct {p0, p2, v2, v2}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 910
    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    if-ltz p1, :cond_4

    .line 912
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_3

    goto :goto_0

    .line 922
    :cond_3
    new-instance v0, LExtensions/CRunkclist$ListData;

    invoke-direct {v0, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 923
    invoke-virtual {v0, p2}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    .line 924
    invoke-virtual {v0, v2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 925
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2, p1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 914
    :cond_4
    :goto_0
    new-instance p1, LExtensions/CRunkclist$ListData;

    invoke-direct {p1, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 915
    invoke-virtual {p1, p2}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    .line 916
    invoke-virtual {p1, v2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 917
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 927
    :goto_1
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    iput p1, p0, LExtensions/CRunkclist;->list_idx:I

    .line 929
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p1, :cond_5

    iget-boolean p2, p0, LExtensions/CRunkclist;->sort:Z

    if-eqz p2, :cond_5

    .line 930
    sget-object p2, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 933
    :cond_5
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_15

    .line 934
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2

    .line 904
    :pswitch_14
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, LExtensions/CRunkclist;->addLine(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 894
    :pswitch_15
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p1, :cond_6

    .line 895
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 896
    :cond_6
    iput v2, p0, LExtensions/CRunkclist;->list_idx:I

    .line 897
    iput v0, p0, LExtensions/CRunkclist;->selection:I

    .line 898
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_15

    .line 899
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2

    .line 860
    :pswitch_16
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 861
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch LExtensions/CRunkclist$BadIndexException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x16

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-le p2, v0, :cond_7

    .line 862
    :try_start_1
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, LRuntime/MMFRuntime;->hasAllPermissionsGranted([Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    .line 864
    :cond_7
    sget-object p2, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 866
    iget-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    if-eqz p2, :cond_8

    .line 867
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->saveList(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 869
    :cond_8
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, LExtensions/CRunkclist$9;

    invoke-direct {v1, p0, p1}, LExtensions/CRunkclist$9;-><init>(LExtensions/CRunkclist;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto/16 :goto_2

    .line 887
    :cond_9
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->saveList(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 828
    :pswitch_17
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 830
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p2, :cond_a

    .line 831
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 832
    :cond_a
    iput v2, p0, LExtensions/CRunkclist;->list_idx:I

    .line 833
    iput v0, p0, LExtensions/CRunkclist;->selection:I

    .line 836
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p2, v3, :cond_b

    .line 837
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, v1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    .line 839
    :cond_b
    iget-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    if-eqz p2, :cond_c

    .line 840
    invoke-direct {p0, p1, v2}, LExtensions/CRunkclist;->fillFolderList(Ljava/lang/String;Z)V

    goto/16 :goto_2

    .line 842
    :cond_c
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, LExtensions/CRunkclist$8;

    invoke-direct {v1, p0, p1}, LExtensions/CRunkclist$8;-><init>(LExtensions/CRunkclist;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto/16 :goto_2

    .line 794
    :pswitch_18
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 796
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p2, :cond_d

    .line 797
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 798
    :cond_d
    iput v0, p0, LExtensions/CRunkclist;->selection:I

    .line 801
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le p2, v3, :cond_e

    .line 802
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p2, v1}, LRuntime/MMFRuntime;->hasPermissionGranted(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    .line 804
    :cond_e
    iget-boolean p2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    if-eqz p2, :cond_f

    .line 805
    invoke-direct {p0, p1, v4}, LExtensions/CRunkclist;->fillFolderList(Ljava/lang/String;Z)V

    goto :goto_2

    .line 808
    :cond_f
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, LExtensions/CRunkclist$7;

    invoke-direct {v1, p0, p1}, LExtensions/CRunkclist$7;-><init>(LExtensions/CRunkclist;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V

    goto :goto_2

    .line 1092
    :cond_10
    invoke-direct {p0, p2, v2, v4}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 1093
    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p2

    .line 1095
    new-instance v0, LExtensions/CRunkclist$ListData;

    invoke-direct {v0, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 1096
    invoke-virtual {v0, p2}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    .line 1097
    invoke-virtual {v0, v2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 1098
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p2, p1, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1100
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_15

    .line 1101
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto :goto_2

    .line 1085
    :cond_11
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-direct {p0, p2, v2, v4}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunkclist$ListData;

    .line 1086
    iget-object v0, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, v0, v4}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p2

    invoke-virtual {p1, p2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    goto :goto_2

    .line 754
    :cond_12
    iget-object p1, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    invoke-virtual {p2, p1, v2}, LActions/CActExtension;->getParamFilename(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 756
    iget-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p2, :cond_13

    .line 757
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 758
    :cond_13
    iput v2, p0, LExtensions/CRunkclist;->list_idx:I

    .line 759
    iput v0, p0, LExtensions/CRunkclist;->selection:I

    .line 768
    invoke-static {p1}, LServices/CServices;->canFusionRead(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 769
    invoke-direct {p0, p1}, LExtensions/CRunkclist;->loadList(Ljava/lang/String;)V

    goto :goto_2

    .line 772
    :cond_14
    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, LExtensions/CRunkclist$6;

    invoke-direct {v1, p0, p1}, LExtensions/CRunkclist$6;-><init>(LExtensions/CRunkclist;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, LRuntime/MMFRuntime;->askForPermission([Ljava/lang/String;LRuntime/PermissionsResultAction;)V
    :try_end_1
    .catch LExtensions/CRunkclist$BadIndexException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_15
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_18
        :pswitch_17
        :pswitch_16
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
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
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

    .line 592
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget-object p2, p2, LObjects/CExtension;->hoAdRunHeader:LRunLoop/CRun;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_7

    if-eq p1, v0, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const/4 p2, 0x4

    if-eq p1, p2, :cond_0

    return v1

    .line 623
    :cond_0
    iget-boolean p1, p0, LExtensions/CRunkclist;->onfocus:Z

    .line 624
    iput-boolean v1, p0, LExtensions/CRunkclist;->onfocus:Z

    return p1

    .line 616
    :cond_1
    iget p1, p0, LExtensions/CRunkclist;->clickLoop:I

    iget p2, p2, LRunLoop/CRun;->rh4EventCount:I

    if-ne p1, p2, :cond_2

    return v0

    :cond_2
    return v1

    .line 609
    :cond_3
    iget p1, p0, LExtensions/CRunkclist;->clickLoop:I

    iget p2, p2, LRunLoop/CRun;->rh4EventCount:I

    if-ne p1, p2, :cond_4

    return v0

    :cond_4
    return v1

    .line 603
    :cond_5
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 604
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    return p1

    :cond_6
    return v0

    .line 597
    :cond_7
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-eqz p1, :cond_9

    .line 598
    iget-object p1, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_9
    return v1
.end method

.method public createRunView(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 271
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget p3, p2, LObjects/CExtension;->hoOEFlags:I

    or-int/lit16 p3, p3, 0x4000

    iput p3, p2, LObjects/CExtension;->hoOEFlags:I

    .line 272
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget p3, p2, LObjects/CExtension;->hoOEFlags:I

    or-int/lit16 p3, p3, 0x2000

    iput p3, p2, LObjects/CExtension;->hoOEFlags:I

    .line 274
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p3

    iput p3, p2, LObjects/CExtension;->hoImgWidth:I

    .line 275
    iget-object p2, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p3

    iput p3, p2, LObjects/CExtension;->hoImgHeight:I

    .line 277
    iget-object p2, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p2, p2, LApplication/CRunApp;->bUnicode:Z

    if-eqz p2, :cond_0

    .line 278
    invoke-virtual {p1}, LServices/CBinaryFile;->readLogFont()LServices/CFontInfo;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    goto :goto_0

    .line 280
    :cond_0
    invoke-virtual {p1}, LServices/CBinaryFile;->readLogFont16()LServices/CFontInfo;

    move-result-object p2

    iput-object p2, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    .line 283
    :goto_0
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result p2

    iput p2, p0, LExtensions/CRunkclist;->fColor:I

    .line 285
    iget-object p2, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget-boolean p2, p2, LApplication/CRunApp;->bUnicode:Z

    if-eqz p2, :cond_1

    const/16 p2, 0x50

    .line 286
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    goto :goto_1

    :cond_1
    const/16 p2, 0x28

    .line 288
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    :goto_1
    const/16 p2, 0x40

    .line 290
    invoke-virtual {p1, p2}, LServices/CBinaryFile;->skipBytes(I)V

    .line 292
    invoke-virtual {p1}, LServices/CBinaryFile;->readColor()I

    move-result p3

    iput p3, p0, LExtensions/CRunkclist;->bColor:I

    .line 294
    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result p3

    iput p3, p0, LExtensions/CRunkclist;->flags:I

    .line 295
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    move-result p3

    .line 297
    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, LExtensions/CRunkclist;->oneBased:Z

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "kclist - oneBased = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, LExtensions/CRunkclist;->oneBased:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/16 v0, 0xc

    .line 301
    invoke-virtual {p1, v0}, LServices/CBinaryFile;->skipBytes(I)V

    .line 303
    iget v0, p0, LExtensions/CRunkclist;->flags:I

    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    iput-boolean v3, p0, LExtensions/CRunkclist;->sort:Z

    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    .line 304
    :goto_4
    iput-boolean v3, p0, LExtensions/CRunkclist;->scrollToNewLine:Z

    and-int/lit8 v3, v0, 0x20

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    goto :goto_5

    :cond_5
    const/4 v3, 0x0

    .line 305
    :goto_5
    iput-boolean v3, p0, LExtensions/CRunkclist;->UseSystem_color:Z

    and-int/2addr p2, v0

    if-eqz p2, :cond_6

    const/4 p2, 0x1

    goto :goto_6

    :cond_6
    const/4 p2, 0x0

    .line 307
    :goto_6
    iput-boolean p2, p0, LExtensions/CRunkclist;->b3dlook:Z

    .line 309
    iget-object p2, p0, LExtensions/CRunkclist;->rh:LRunLoop/CRun;

    iget-object p2, p2, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget p2, p2, LApplication/CRunApp;->hdr2Options:I

    const/high16 v0, 0x80000

    and-int/2addr p2, v0

    if-eqz p2, :cond_7

    const/4 p2, 0x1

    goto :goto_7

    :cond_7
    const/4 p2, 0x0

    :goto_7
    iput-boolean p2, p0, LExtensions/CRunkclist;->UseSystemFont:Z

    .line 311
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    :goto_8
    if-lez p3, :cond_8

    .line 315
    new-instance p2, LExtensions/CRunkclist$ListData;

    invoke-direct {p2, p0}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 316
    invoke-virtual {p1}, LServices/CBinaryFile;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    .line 317
    invoke-virtual {p2, v2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 318
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, -0x1

    goto :goto_8

    .line 322
    :cond_8
    iput v2, p0, LExtensions/CRunkclist;->list_idx:I

    const/4 p1, -0x1

    .line 323
    iput p1, p0, LExtensions/CRunkclist;->selection:I

    .line 325
    iget-boolean p1, p0, LExtensions/CRunkclist;->sort:Z

    if-eqz p1, :cond_9

    .line 326
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    sget-object p2, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 329
    :cond_9
    iget p1, p0, LExtensions/CRunkclist;->flags:I

    and-int/lit8 p1, p1, 0x10

    if-nez p1, :cond_a

    const/4 p1, 0x1

    goto :goto_9

    :cond_a
    const/4 p1, 0x0

    :goto_9
    iput-boolean p1, p0, LExtensions/CRunkclist;->bVisible:Z

    .line 330
    iput-boolean v2, p0, LExtensions/CRunkclist;->enabled_perms:Z

    .line 332
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x16

    if-le p1, p2, :cond_b

    .line 333
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string p2, "android.permission.READ_EXTERNAL_STORAGE"

    const-string p3, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {p2, p3}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, LRuntime/MMFRuntime;->hasAllPermissionsGranted([Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, LExtensions/CRunkclist;->enabled_perms:Z

    goto :goto_a

    .line 336
    :cond_b
    iput-boolean v1, p0, LExtensions/CRunkclist;->enabled_perms:Z

    :goto_a
    return-void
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

    .line 469
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 470
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :cond_0
    const/4 p1, 0x0

    .line 471
    iput-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    .line 472
    iput-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    .line 473
    invoke-virtual {p0, p1}, LExtensions/CRunkclist;->setView(Landroid/view/View;)V

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, ""

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    .line 1293
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1274
    :pswitch_0
    :try_start_0
    invoke-direct {p0, v0, v4, v3}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result p1

    .line 1275
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1276
    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunkclist$ListData;

    invoke-virtual {p1}, LExtensions/CRunkclist$ListData;->getStorage()I

    move-result v4
    :try_end_0
    .catch LExtensions/CRunkclist$BadIndexException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1286
    iget-object v0, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v4}, LExpressions/CValue;->forceInt(I)V

    .line 1287
    throw p1

    .line 1286
    :catch_0
    :cond_0
    :goto_0
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v4}, LExpressions/CValue;->forceInt(I)V

    .line 1289
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1265
    :pswitch_1
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v4}, LExpressions/CValue;->forceInt(I)V

    .line 1266
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 1267
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget v0, p0, LExtensions/CRunkclist;->list_idx:I

    iget-boolean v1, p0, LExtensions/CRunkclist;->oneBased:Z

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1269
    :cond_1
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1241
    :pswitch_2
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1242
    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    iget-boolean v2, p0, LExtensions/CRunkclist;->oneBased:Z

    sub-int/2addr v0, v2

    .line 1243
    iget-object v2, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1245
    iget-object v1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-nez v1, :cond_2

    .line 1246
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    :cond_2
    if-ltz v0, :cond_3

    .line 1248
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_4

    :cond_3
    const/4 v0, 0x0

    :cond_4
    const/4 v1, 0x0

    .line 1251
    :goto_1
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 1252
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gt v2, v0, :cond_5

    const/4 v0, 0x0

    .line 1254
    :cond_5
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunkclist$ListData;

    invoke-virtual {v2}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_6

    .line 1255
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-direct {p0, v0}, LExtensions/CRunkclist;->fixIndexBase(I)I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1256
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    :cond_6
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1260
    :cond_7
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1217
    :pswitch_3
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object p1

    invoke-virtual {p1}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object p1

    .line 1218
    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    iget-boolean v2, p0, LExtensions/CRunkclist;->oneBased:Z

    sub-int/2addr v0, v2

    .line 1219
    iget-object v2, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {v2, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1221
    iget-object v1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-nez v1, :cond_8

    .line 1222
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    :cond_8
    if-ltz v0, :cond_9

    .line 1224
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_a

    :cond_9
    const/4 v0, 0x0

    :cond_a
    const/4 v1, 0x0

    .line 1227
    :goto_2
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_d

    .line 1228
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gt v2, v0, :cond_b

    const/4 v0, 0x0

    .line 1230
    :cond_b
    iget-object v2, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LExtensions/CRunkclist$ListData;

    invoke-virtual {v2}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1231
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-direct {p0, v0}, LExtensions/CRunkclist;->fixIndexBase(I)I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1232
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    :cond_c
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1236
    :cond_d
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1212
    :pswitch_4
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget v0, p0, LExtensions/CRunkclist;->bColor:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1213
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1207
    :pswitch_5
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget v0, p0, LExtensions/CRunkclist;->fColor:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1208
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1202
    :pswitch_6
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgHeight:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1203
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1197
    :pswitch_7
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoImgWidth:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1198
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1192
    :pswitch_8
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoY:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1193
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1187
    :pswitch_9
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    iget v0, v0, LObjects/CExtension;->hoX:I

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1188
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1179
    :pswitch_a
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1180
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    if-eqz p1, :cond_e

    .line 1181
    iget-object v0, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    .line 1183
    :cond_e
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1172
    :pswitch_b
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    .line 1174
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1175
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1165
    :pswitch_c
    iget-object p1, p0, LExtensions/CRunkclist;->ho:LObjects/CExtension;

    invoke-virtual {p1}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    .line 1167
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1168
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1154
    :pswitch_d
    :try_start_1
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-direct {p0, v0, v4, v3}, LExtensions/CRunkclist;->getIndexParameter(LActions/CActExtension;IZ)I

    move-result v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunkclist$ListData;

    invoke-virtual {v0}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1155
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    .line 1159
    :catchall_1
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1160
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1147
    :pswitch_e
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1148
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1142
    :pswitch_f
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1143
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1123
    :pswitch_10
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    invoke-virtual {p1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1124
    iget p1, p0, LExtensions/CRunkclist;->selection:I

    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_f

    .line 1125
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1127
    :cond_f
    iget-object p1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_11

    .line 1129
    :try_start_2
    iget p1, p0, LExtensions/CRunkclist;->selection:I

    if-ne p1, v1, :cond_10

    .line 1130
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v0, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LExtensions/CRunkclist$ListData;

    invoke-virtual {v0}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    goto :goto_3

    .line 1132
    :cond_10
    iget-object v0, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunkclist;->list:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunkclist$ListData;

    invoke-virtual {p1}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 1135
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 1138
    :cond_11
    :goto_3
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    .line 1118
    :pswitch_11
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    iget v0, p0, LExtensions/CRunkclist;->selection:I

    invoke-direct {p0, v0}, LExtensions/CRunkclist;->fixIndexBase(I)I

    move-result v0

    invoke-virtual {p1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1119
    iget-object p1, p0, LExtensions/CRunkclist;->expRet:LExpressions/CValue;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public getRunObjectFont()LServices/CFontInfo;
    .locals 1

    .line 479
    iget-object v0, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    return-object v0
.end method

.method public handleRunObject()I
    .locals 2

    .line 453
    invoke-super {p0}, LExtensions/CRunViewExtension;->handleRunObject()I

    .line 455
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    if-nez v0, :cond_0

    iget-boolean v0, p0, LExtensions/CRunkclist;->bVisible:Z

    if-eqz v0, :cond_0

    .line 456
    invoke-direct {p0}, LExtensions/CRunkclist;->createView()V

    .line 458
    :cond_0
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 459
    iget-boolean v0, p0, LExtensions/CRunkclist;->bVisible:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, LExtensions/CRunkclist;->firstTime:Z

    if-eqz v0, :cond_1

    .line 460
    iget-object v0, p0, LExtensions/CRunkclist;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 461
    iput-boolean v1, p0, LExtensions/CRunkclist;->firstTime:Z

    :cond_1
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

    const/4 v0, 0x0

    .line 485
    iput-boolean v0, p0, LExtensions/CRunkclist;->UseSystemFont:Z

    .line 486
    iput-object p1, p0, LExtensions/CRunkclist;->font:LServices/CFontInfo;

    .line 488
    invoke-direct {p0}, LExtensions/CRunkclist;->listTextColor()V

    if-eqz p2, :cond_0

    .line 491
    iget p1, p2, LServices/CRect;->right:I

    iget v0, p2, LServices/CRect;->left:I

    sub-int/2addr p1, v0

    iget v0, p2, LServices/CRect;->bottom:I

    iget p2, p2, LServices/CRect;->top:I

    sub-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, LExtensions/CRunkclist;->setViewSize(II)V

    .line 492
    invoke-virtual {p0}, LExtensions/CRunkclist;->updateLayout()V

    .line 494
    :cond_0
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_1

    .line 495
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public setRunObjectTextColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rgb"
        }
    .end annotation

    .line 500
    iput p1, p0, LExtensions/CRunkclist;->fColor:I

    .line 501
    invoke-direct {p0}, LExtensions/CRunkclist;->listTextColor()V

    .line 502
    iget-object p1, p0, LExtensions/CRunkclist;->adapter:Landroid/widget/BaseAdapter;

    if-eqz p1, :cond_0

    .line 503
    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
