.class public final Lcom/connector/firewall/ui/CompactMenuItems;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function3;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;
.field public final expanded:Landroidx/compose/runtime/MutableState;
.field public final clear:Lkotlin/jvm/functions/Function0;
.field public final refresh:Lkotlin/jvm/functions/Function0;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .registers 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactMenuItems;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iput-object p2, p0, Lcom/connector/firewall/ui/CompactMenuItems;->expanded:Landroidx/compose/runtime/MutableState;
    iput-object p3, p0, Lcom/connector/firewall/ui/CompactMenuItems;->clear:Lkotlin/jvm/functions/Function0;
    iput-object p4, p0, Lcom/connector/firewall/ui/CompactMenuItems;->refresh:Lkotlin/jvm/functions/Function0;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    move-object v0, p2
    check-cast v0, Landroidx/compose/runtime/Composer;
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactMenuItems;->expanded:Landroidx/compose/runtime/MutableState;
    iget-object v2, p0, Lcom/connector/firewall/ui/CompactMenuItems;->refresh:Lkotlin/jvm/functions/Function0;
    new-instance v3, Lcom/connector/firewall/ui/CompactMenuClick;
    const/4 v4, 0x0
    invoke-direct {v3, v1, v2, v4}, Lcom/connector/firewall/ui/CompactMenuClick;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Z)V
    const-string v1, "Aggiorna app"
    invoke-static {v1, v3, v0}, Lcom/connector/firewall/ui/CompactHeader;->item(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactMenuItems;->state:Lcom/connector/firewall/ui/FirewallUiState;
    invoke-virtual {v1}, Lcom/connector/firewall/ui/FirewallUiState;->getTotalBlockedAppsCount()I
    move-result v1
    if-lez v1, :done
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactMenuItems;->expanded:Landroidx/compose/runtime/MutableState;
    iget-object v2, p0, Lcom/connector/firewall/ui/CompactMenuItems;->clear:Lkotlin/jvm/functions/Function0;
    new-instance v3, Lcom/connector/firewall/ui/CompactMenuClick;
    const/4 v4, 0x0
    invoke-direct {v3, v1, v2, v4}, Lcom/connector/firewall/ui/CompactMenuClick;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function0;Z)V
    const-string v1, "Sblocca tutte"
    invoke-static {v1, v3, v0}, Lcom/connector/firewall/ui/CompactHeader;->item(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    :done
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
