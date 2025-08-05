.class public Lcom/clickteam/special/SelectSnapshotActivity;
.super Landroid/app/Activity;
.source "SelectSnapshotActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;
    }
.end annotation


# static fields
.field public static final CONFLICT_ID:Ljava/lang/String; = "conflictId"

.field public static final RETRY_COUNT:Ljava/lang/String; = "retrycount"

.field public static final SNAPSHOT_METADATA:Ljava/lang/String; = "snapshotmeta"

.field public static final SNAPSHOT_METADATA_LIST:Ljava/lang/String; = "snapshotmetaList"


# instance fields
.field private mConflictId:Ljava/lang/String;

.field private mRetryCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 70
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "layout/activity_select_snapshot"

    invoke-virtual {p1, v0}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/clickteam/special/SelectSnapshotActivity;->setContentView(I)V

    .line 73
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 76
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "snapshot_list"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/clickteam/special/SelectSnapshotActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    const-string v1, "snapshotmetaList"

    .line 78
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 81
    new-instance v2, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;

    invoke-direct {v2, p0, v1}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const-string v1, "conflictId"

    .line 84
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/clickteam/special/SelectSnapshotActivity;->mConflictId:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "retrycount"

    .line 85
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/clickteam/special/SelectSnapshotActivity;->mRetryCount:I

    .line 88
    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_0
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "adapterView",
            "view",
            "position",
            "listId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 96
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 97
    new-instance p2, Landroid/content/Intent;

    const-string p4, "android.intent.action.VIEW"

    invoke-direct {p2, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->freeze()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    const-string p4, "snapshotmeta"

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 101
    iget-object p1, p0, Lcom/clickteam/special/SelectSnapshotActivity;->mConflictId:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string p4, "conflictId"

    .line 102
    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 103
    iget p1, p0, Lcom/clickteam/special/SelectSnapshotActivity;->mRetryCount:I

    const-string p4, "retrycount"

    invoke-virtual {p2, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 106
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Finishing item at position "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " clicked"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LRuntime/Log;->Log(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 107
    invoke-virtual {p0, p1, p2}, Lcom/clickteam/special/SelectSnapshotActivity;->setResult(ILandroid/content/Intent;)V

    .line 108
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity;->finish()V

    return-void
.end method
