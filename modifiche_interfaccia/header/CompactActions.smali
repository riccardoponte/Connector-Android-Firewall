.class public final Lcom/connector/firewall/ui/CompactActions;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function3;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;
.field public final toggle:Lkotlin/jvm/functions/Function1;
.field public final clear:Lkotlin/jvm/functions/Function0;
.field public final refresh:Lkotlin/jvm/functions/Function0;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .registers 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactActions;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iput-object p2, p0, Lcom/connector/firewall/ui/CompactActions;->toggle:Lkotlin/jvm/functions/Function1;
    iput-object p3, p0, Lcom/connector/firewall/ui/CompactActions;->clear:Lkotlin/jvm/functions/Function0;
    iput-object p4, p0, Lcom/connector/firewall/ui/CompactActions;->refresh:Lkotlin/jvm/functions/Function0;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactActions;->state:Lcom/connector/firewall/ui/FirewallUiState;
    invoke-virtual {v0}, Lcom/connector/firewall/ui/FirewallUiState;->isVpnRunning()Z
    move-result v0
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactActions;->toggle:Lkotlin/jvm/functions/Function1;
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    move-object v7, p2
    check-cast v7, Landroidx/compose/runtime/Composer;
    const/4 v8, 0x0
    const/16 v9, 0x7c
    invoke-static/range {v0 .. v9}, Landroidx/compose/material3/SwitchKt;->Switch(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/SwitchColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactActions;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactActions;->clear:Lkotlin/jvm/functions/Function0;
    iget-object v2, p0, Lcom/connector/firewall/ui/CompactActions;->refresh:Lkotlin/jvm/functions/Function0;
    move-object v3, p2
    check-cast v3, Landroidx/compose/runtime/Composer;
    invoke-static {v0, v1, v2, v3}, Lcom/connector/firewall/ui/CompactHeader;->menu(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
