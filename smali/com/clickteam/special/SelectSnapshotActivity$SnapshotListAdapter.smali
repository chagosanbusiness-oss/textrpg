.class Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "SelectSnapshotActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/clickteam/special/SelectSnapshotActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SnapshotListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/ArrayAdapter<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final MILLIS_PER_DAY:J = 0x5265c00L

.field private static final MILLIS_PER_HOUR:J = 0x36ee80L

.field private static final MILLIS_PER_MINUTE:J = 0xea60L


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "activity",
            "data"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "TT;>;)V"
        }
    .end annotation

    .line 120
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "layout/snapshotlayout"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method

.method private getAge(J)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timestamp"
        }
    .end annotation

    .line 166
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 p1, 0x5265c00

    .line 167
    div-long v2, v0, p1

    long-to-int v3, v2

    .line 169
    rem-long/2addr v0, p1

    const-wide/32 p1, 0x36ee80

    .line 170
    div-long v4, v0, p1

    long-to-int v2, v4

    .line 172
    rem-long/2addr v0, p1

    const-wide/32 p1, 0xea60

    .line 173
    div-long v4, v0, p1

    long-to-int v5, v4

    .line 175
    rem-long/2addr v0, p1

    long-to-int p1, v0

    int-to-long p1, p1

    long-to-int p2, p1

    .line 176
    div-int/lit16 p2, p2, 0x3e8

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-lez v3, :cond_0

    .line 179
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "format_days_ago"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, p1

    invoke-virtual {p2, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    if-lez v2, :cond_1

    .line 182
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v3, "format_hours_ago"

    invoke-virtual {v1, v3}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, p1

    invoke-virtual {p2, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    if-lez v5, :cond_2

    .line 185
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "format_minutes_ago"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, p1

    invoke-virtual {p2, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    if-lez p2, :cond_3

    .line 188
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v3, "format_seconds_ago"

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result v2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, p1

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 190
    :cond_3
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object p2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "moments_ago"

    invoke-virtual {p2, v0}, LRuntime/MMFRuntime;->getStringResourceByName(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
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

    .line 127
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "layout_inflater"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    .line 129
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "layout/snapshotlayout"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getResourceID(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 132
    sget-object p3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v0, "snap_label"

    invoke-virtual {p3, v0}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 133
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v1, "snap_age"

    invoke-virtual {v0, v1}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 134
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const-string v2, "snap_icon"

    invoke-virtual {v1, v2}, LRuntime/MMFRuntime;->getIDsByName(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 137
    invoke-virtual {p0, p1}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 138
    instance-of v2, p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    if-eqz v2, :cond_0

    .line 139
    check-cast p1, Lcom/google/android/gms/games/snapshot/Snapshot;

    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/Snapshot;->getMetadata()Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    move-result-object p1

    goto :goto_0

    .line 141
    :cond_0
    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    .line 143
    :goto_0
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getLastModifiedTimestamp()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getAge(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    invoke-virtual {p0}, Lcom/clickteam/special/SelectSnapshotActivity$SnapshotListAdapter;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/google/android/gms/common/images/ImageManager;->create(Landroid/content/Context;)Lcom/google/android/gms/common/images/ImageManager;

    move-result-object p3

    .line 146
    invoke-interface {p1}, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;->getCoverImageUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p3, v1, p1}, Lcom/google/android/gms/common/images/ImageManager;->loadImage(Landroid/widget/ImageView;Landroid/net/Uri;)V

    return-object p2
.end method
