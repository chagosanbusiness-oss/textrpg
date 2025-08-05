.class LExtensions/CRunkclist$fusionListAdapter;
.super Landroid/widget/BaseAdapter;
.source "CRunkclist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/CRunkclist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "fusionListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunkclist$fusionListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LExtensions/CRunkclist$ListData;",
            ">;"
        }
    .end annotation
.end field

.field holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

.field inflator:Landroid/view/LayoutInflater;

.field final synthetic this$0:LExtensions/CRunkclist;


# direct methods
.method public constructor <init>(LExtensions/CRunkclist;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 135
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, 0x0

    .line 136
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(LExtensions/CRunkclist;Landroid/content/Context;ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "context",
            "resId",
            "values"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "LExtensions/CRunkclist$ListData;",
            ">;)V"
        }
    .end annotation

    .line 149
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 150
    iput-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->context:Landroid/content/Context;

    .line 151
    iput-object p4, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    const-string p4, "layout_inflater"

    .line 152
    invoke-virtual {p2, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->inflator:Landroid/view/LayoutInflater;

    if-eqz p3, :cond_0

    const/4 p4, 0x0

    .line 156
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 157
    new-instance p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    invoke-direct {p3, p0, p4}, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;-><init>(LExtensions/CRunkclist$fusionListAdapter;LExtensions/CRunkclist$1;)V

    iput-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    .line 158
    iget-boolean p3, p1, LExtensions/CRunkclist;->UseSystemFont:Z

    if-nez p3, :cond_0

    .line 159
    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    sget-object p4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "list_text1"

    invoke-virtual {p4, v0}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 160
    iget-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p2, p2, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    const/4 p3, 0x0

    invoke-static {p1}, LExtensions/CRunkclist;->access$100(LExtensions/CRunkclist;)LServices/CFontInfo;

    move-result-object p1

    iget p1, p1, LServices/CFontInfo;->lfHeight:I

    int-to-float p1, p1

    sget-object p4, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget p4, p4, LRuntime/MMFRuntime;->scaleX:F

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v0, v0, LRuntime/MMFRuntime;->scaleY:F

    mul-float p4, p4, v0

    float-to-double v0, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p4, v0

    mul-float p1, p1, p4

    invoke-virtual {p2, p3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method public constructor <init>(LExtensions/CRunkclist;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "context",
            "values"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "LExtensions/CRunkclist$ListData;",
            ">;)V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 144
    iput-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->context:Landroid/content/Context;

    const-string p1, "layout_inflater"

    .line 145
    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->inflator:Landroid/view/LayoutInflater;

    .line 146
    iput-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(LExtensions/CRunkclist;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "values"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LExtensions/CRunkclist$ListData;",
            ">;)V"
        }
    .end annotation

    .line 139
    iput-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 140
    iput-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addLine(Ljava/lang/String;I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "dataString",
            "dataInt"
        }
    .end annotation

    .line 183
    new-instance v0, LExtensions/CRunkclist$ListData;

    iget-object v1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-direct {v0, v1}, LExtensions/CRunkclist$ListData;-><init>(LExtensions/CRunkclist;)V

    .line 184
    invoke-virtual {v0, p1}, LExtensions/CRunkclist$ListData;->setData(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0, p2}, LExtensions/CRunkclist$ListData;->setStorage(I)V

    .line 186
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    iget-boolean p1, p1, LExtensions/CRunkclist;->sort:Z

    if-eqz p1, :cond_0

    .line 188
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    sget-object p2, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 189
    :cond_0
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getCount()I
    .locals 1

    .line 171
    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 175
    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "position",
            "convertView",
            "parent"
        }
    .end annotation

    .line 199
    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->inflator:Landroid/view/LayoutInflater;

    if-nez p3, :cond_0

    .line 200
    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->context:Landroid/content/Context;

    const-string v0, "layout_inflater"

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    iput-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->inflator:Landroid/view/LayoutInflater;

    :cond_0
    if-nez p2, :cond_1

    .line 203
    iget-object p2, p0, LExtensions/CRunkclist$fusionListAdapter;->inflator:Landroid/view/LayoutInflater;

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "layout/fusion_simple_list"

    invoke-virtual {p3, v0}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 205
    new-instance p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;-><init>(LExtensions/CRunkclist$fusionListAdapter;LExtensions/CRunkclist$1;)V

    iput-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    .line 206
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "list_text1"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 208
    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 210
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iput-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    .line 213
    :goto_0
    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p3, p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LExtensions/CRunkclist$ListData;

    invoke-virtual {p1}, LExtensions/CRunkclist$ListData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    iget-boolean p1, p1, LExtensions/CRunkclist;->UseSystem_color:Z

    if-nez p1, :cond_2

    .line 215
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    const/high16 p3, -0x1000000

    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    iget v0, v0, LExtensions/CRunkclist;->fColor:I

    or-int/2addr p3, v0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 217
    :cond_2
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p3}, LRuntime/MMFRuntime;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x1060001

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    :goto_1
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    iget-boolean p1, p1, LExtensions/CRunkclist;->UseSystemFont:Z

    if-nez p1, :cond_3

    .line 220
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-static {p3}, LExtensions/CRunkclist;->access$100(LExtensions/CRunkclist;)LServices/CFontInfo;

    move-result-object p3

    invoke-virtual {p3}, LServices/CFontInfo;->createFont()Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 221
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    const/4 p3, 0x0

    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-static {v0}, LExtensions/CRunkclist;->access$100(LExtensions/CRunkclist;)LServices/CFontInfo;

    move-result-object v0

    iget v0, v0, LServices/CFontInfo;->lfHeight:I

    int-to-float v0, v0

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v1, v1, LRuntime/MMFRuntime;->scaleX:F

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget v2, v2, LRuntime/MMFRuntime;->scaleY:F

    mul-float v1, v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v0, v0, v1

    invoke-virtual {p1, p3, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 222
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    invoke-static {p3}, LExtensions/CRunkclist;->access$100(LExtensions/CRunkclist;)LServices/CFontInfo;

    move-result-object v0

    invoke-static {p3, v0}, LExtensions/CRunkclist;->access$200(LExtensions/CRunkclist;LServices/CFontInfo;)I

    move-result p3

    add-int/lit8 p3, p3, 0x6

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 223
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    const/16 p3, 0x10

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 224
    iget-object p1, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p1, p1, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-object p3, p0, LExtensions/CRunkclist$fusionListAdapter;->holder:LExtensions/CRunkclist$fusionListAdapter$ViewHolder;

    iget-object p3, p3, LExtensions/CRunkclist$fusionListAdapter$ViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    sget-object v0, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p1, p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    :cond_3
    return-object p2
.end method

.method public sort()V
    .locals 2

    .line 193
    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->this$0:LExtensions/CRunkclist;

    iget-boolean v0, v0, LExtensions/CRunkclist;->sort:Z

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, LExtensions/CRunkclist$fusionListAdapter;->data:Ljava/util/List;

    sget-object v1, LExtensions/CRunkclist;->fusionListComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    return-void
.end method
