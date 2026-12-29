.class public final Lcom/connector/firewall/ui/CompactTopBar;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function2;
.field public final state:Lcom/connector/firewall/ui/FirewallUiState;
.field public final clear:Lkotlin/jvm/functions/Function0;
.field public final refresh:Lkotlin/jvm/functions/Function0;
.field public final toggle:Lkotlin/jvm/functions/Function1;

.method public constructor <init>(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactTopBar;->state:Lcom/connector/firewall/ui/FirewallUiState;
    iput-object p2, p0, Lcom/connector/firewall/ui/CompactTopBar;->clear:Lkotlin/jvm/functions/Function0;
    iput-object p3, p0, Lcom/connector/firewall/ui/CompactTopBar;->refresh:Lkotlin/jvm/functions/Function0;
    iput-object p4, p0, Lcom/connector/firewall/ui/CompactTopBar;->toggle:Lkotlin/jvm/functions/Function1;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactTopBar;->state:Lcom/connector/firewall/ui/FirewallUiState;
    new-instance v1, Lcom/connector/firewall/ui/CompactTitle;
    invoke-direct {v1, v0}, Lcom/connector/firewall/ui/CompactTitle;-><init>(Lcom/connector/firewall/ui/FirewallUiState;)V
    iget-object v0, p0, Lcom/connector/firewall/ui/CompactTopBar;->toggle:Lkotlin/jvm/functions/Function1;
    iget-object v2, p0, Lcom/connector/firewall/ui/CompactTopBar;->clear:Lkotlin/jvm/functions/Function0;
    iget-object v3, p0, Lcom/connector/firewall/ui/CompactTopBar;->refresh:Lkotlin/jvm/functions/Function0;
    iget-object v4, p0, Lcom/connector/firewall/ui/CompactTopBar;->state:Lcom/connector/firewall/ui/FirewallUiState;
    new-instance v5, Lcom/connector/firewall/ui/CompactActions;
    invoke-direct {v5, v4, v0, v2, v3}, Lcom/connector/firewall/ui/CompactActions;-><init>(Lcom/connector/firewall/ui/FirewallUiState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    move-object v0, v1
    const/4 v1, 0x0
    const/4 v2, 0x0
    move-object v3, v5
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    move-object v8, p1
    check-cast v8, Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0
    const/16 v10, 0xf6
    invoke-static/range {v0 .. v10}, Landroidx/compose/material3/AppBarKt;->TopAppBar-GHTll3U(Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;FLandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/TopAppBarColors;Landroidx/compose/material3/TopAppBarScrollBehavior;Landroidx/compose/runtime/Composer;II)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
