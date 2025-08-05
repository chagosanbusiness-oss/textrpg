.class public LBanks/CImageBank$BankSlot;
.super Ljava/lang/Object;
.source "CImageBank.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LBanks/CImageBank;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BankSlot"
.end annotation


# instance fields
.field public antialiased:Z

.field public dataOffset:I

.field public handle:S

.field public info_backup:LBanks/CImageInfo;

.field public source:Landroid/graphics/Bitmap;

.field public texture:LBanks/CImageBank$BankImage;

.field final synthetic this$0:LBanks/CImageBank;

.field public useCount:I

.field public useCountCopy:I


# direct methods
.method public constructor <init>(LBanks/CImageBank;S)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "handle"
        }
    .end annotation

    .line 51
    iput-object p1, p0, LBanks/CImageBank$BankSlot;->this$0:LBanks/CImageBank;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-short p2, p0, LBanks/CImageBank$BankSlot;->handle:S

    const/4 p1, 0x0

    .line 54
    iput p1, p0, LBanks/CImageBank$BankSlot;->useCount:I

    const/4 p2, -0x1

    .line 55
    iput p2, p0, LBanks/CImageBank$BankSlot;->dataOffset:I

    .line 56
    iput p1, p0, LBanks/CImageBank$BankSlot;->useCountCopy:I

    return-void
.end method


# virtual methods
.method public uploadTexture()V
    .locals 12

    .line 74
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    if-eqz v0, :cond_0

    return-void

    .line 77
    :cond_0
    iget v0, p0, LBanks/CImageBank$BankSlot;->dataOffset:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 79
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->this$0:LBanks/CImageBank;

    iget-object v0, v0, LBanks/CImageBank;->file:LServices/CFile;

    iget v1, p0, LBanks/CImageBank$BankSlot;->dataOffset:I

    invoke-virtual {v0, v1}, LServices/CFile;->seek(I)V

    .line 81
    new-instance v0, LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank$BankSlot;->this$0:LBanks/CImageBank;

    iget-object v2, v1, LBanks/CImageBank;->file:LServices/CFile;

    invoke-direct {v0, v1, p0, v2}, LBanks/CImageBank$BankImage;-><init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;LServices/CFile;)V

    iput-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    .line 83
    iget-object v1, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    if-eqz v1, :cond_2

    .line 85
    iget v1, v1, LBanks/CImageInfo;->xAP:I

    invoke-virtual {v0, v1}, LBanks/CImageBank$BankImage;->setXAP(I)V

    .line 86
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v1, v1, LBanks/CImageInfo;->yAP:I

    invoke-virtual {v0, v1}, LBanks/CImageBank$BankImage;->setYAP(I)V

    .line 88
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v1, v1, LBanks/CImageInfo;->xSpot:I

    invoke-virtual {v0, v1}, LBanks/CImageBank$BankImage;->setXSpot(I)V

    .line 89
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v1, v1, LBanks/CImageInfo;->ySpot:I

    invoke-virtual {v0, v1}, LBanks/CImageBank$BankImage;->setYSpot(I)V

    .line 90
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    iget-object v1, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget-boolean v1, v1, LBanks/CImageInfo;->antialias:Z

    invoke-virtual {v0, v1}, LBanks/CImageBank$BankImage;->setResampling(Z)V

    const/4 v0, 0x0

    .line 92
    iput-object v0, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    goto :goto_0

    .line 95
    :cond_1
    iget-object v0, p0, LBanks/CImageBank$BankSlot;->source:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 97
    new-instance v11, LBanks/CImageBank$BankImage;

    iget-object v2, p0, LBanks/CImageBank$BankSlot;->this$0:LBanks/CImageBank;

    .line 98
    invoke-static {v0}, LServices/CServices;->getBitmapPixels(Landroid/graphics/Bitmap;)[I

    move-result-object v4

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v5, v0, LBanks/CImageInfo;->xSpot:I

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v6, v0, LBanks/CImageInfo;->ySpot:I

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v7, v0, LBanks/CImageInfo;->xAP:I

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->info_backup:LBanks/CImageInfo;

    iget v8, v0, LBanks/CImageInfo;->yAP:I

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->source:Landroid/graphics/Bitmap;

    .line 101
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    iget-object v0, p0, LBanks/CImageBank$BankSlot;->source:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    move-object v1, v11

    move-object v3, p0

    invoke-direct/range {v1 .. v10}, LBanks/CImageBank$BankImage;-><init>(LBanks/CImageBank;LBanks/CImageBank$BankSlot;[IIIIIII)V

    iput-object v11, p0, LBanks/CImageBank$BankSlot;->texture:LBanks/CImageBank$BankImage;

    :cond_2
    :goto_0
    return-void
.end method
