Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230014;
	b=5eY3YB/dNwqxD4/metgLxWXU8Ayu9UPP6Tl6mc6rB8pPZxdzrHPYJiEKkHDSe1aKibUH
	 Z2ukVrB57WtEE/MHammaRA5249w/b7BswWnoxbICfqJXRtU24bdne7t92UO01pQh08xj2
	 vTXmq/opeYrgF9MhITF0SPExarTTR7p9rwcMcjydsEjimvYyRRqJr/t8r8E0eiOuPCKjL
	 cjOGOUV3wytYVKFllSSaW5kvqhWgOa9OvvHLuUb5R96qXINZlqo/e+5UBP3iJ1lG//TAk
	 P5YB6BwL4YTY2aWBnlwk5EFsB2r9i+3FEMJIP+BSa2jab1DeObiP3srGm6/LRoRhdOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230014;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NbIvj5k+TNnvuaO6D78xL6gi/NVafw89tHFFmGWHb2Y=;
	b=xQlQHtkeTVKbjcm0f6DOke124j8Ysd+M1+b/P7zlc/Z4wTp1OjgYYw525ud4GP9o+ZFa
	 d9AIN0ER3Bcd72WQFT+3Fz4FfOj0I91W0plSSvAyVfd6RViAp/AtW2Y5fLzpSDfaOiYfg
	 swJsMRgpNcMww44u8pvQVi/VEEC6wJNi5qY3HSV8DFjdRT+/8ueMMsJx1feJuuIplbHQ1
	 RdLuhmQDNZ2lGDltZdP6yZ+wRjmVRC9HtKtyiphzIlJVOaU36Mgi8h3gb+DAonnjZ8MIk
	 FrNCPZ7EXiP0C0ET7JJbNog+SXe+m+ghWUrx11h1lDBV32c4fMhcQh1D7C7ejoulXMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="S5m3J/E+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.56
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013056.outbound.protection.outlook.com [52.101.72.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0C2606A322
	for <linux-m68k@lists.linux-m68k.org>; Wed,  2 Dec 2026 16:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=S5m3J/E+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M71v0Of2B1IQRVIAxsYE7u1TLWT+FdUh5g0R2QWC/VvXRPl2mWiWcl71li9zj5+/uZKI0t48qeKDxFpxIdhLIUttUal+eR2Uu81/83JzYtUJW+KIUZ6cecunsc+u3yb2kf/ESUBfoQiUDZMd5N8/i/I8HKk64tNqVPc3V6b0fA7FlgtlwtRyRThK6ZkTQyc2aOUCVoEa/O2OPXyJOw1NDPKp9urOhy6EyVxcoAD5B4CXXNWnTS7IZT7pPFiDdEcO3KGwark8kq540bfz5t9OzZdV9igyH/wEJybYnDXGFNCmfz2zKOfj04eBF87bxVAmQPpbBrtNIJFsXALdyG7L6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NbIvj5k+TNnvuaO6D78xL6gi/NVafw89tHFFmGWHb2Y=;
 b=jEEa1GCNjR16uz59Nz0sqYFvdvcmyPiy99pTE8nf02FWE//lsBSOFeMhrhQj5mVX7P4bwBhIEWU2TS/4m6sx+WYpjJYXf4SCpGKflc8bsshF6kheO+RGrHWfwDUnyBi3Y5wQx+EhMplpdKgsxlqHGWe3hv9YH9ZmTZwWIIbaLoKNX+tpyUqTY1iPHtMaIGUHQ+RfvjPBnfQVPwvDFHUJbi6DQfSev7zu+SaYXx3Q1l9oE/vIQnJCd0AQjqePDxpo0nHOa0Jauv/bymAdrdjNhevPX0mmM8i/Pne5HKwiJf9p99fjX33c9vmW82e6J8uiYYzgxloP8Lw2XWAF03723A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NbIvj5k+TNnvuaO6D78xL6gi/NVafw89tHFFmGWHb2Y=;
 b=S5m3J/E+xkd5sRY1eZnOi7aWeTpt1Gb/lokMUY6xFmGEcWCkYoJFFdiXgH3rCuP/ioWHhtCB/Lqt2AJoj4WCbCHUQdjjFovw8phi66gWpV8DXVEt+b+7dlXjzDNqGzEM+x1k3alathBr+DVLDLnkbiDLMasF5h8KlXgBUFPSp7zccdxuJTm+ws/hCisWxQZ/MBFVVIHTy4StZ8ctwexoS1RqOESv8yJAiypkvFvuiOYt9hwn2fJ7ORRMdlz0V8bA1EzhNh8fgRacp+3MASA5+DJnP62ys61UHvBioBZGkhxfAeUsT0MmVo8tdCZ4vpLXJONe+m56zBHs76xqoc0alQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA2PR04MB10508.eurprd04.prod.outlook.com (2603:10a6:102:41c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:46:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:46:49 +0000
Date: Wed, 2 Dec 2026 10:46:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>,
	Frank Li <Frank.Li@nxp.com>, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
	imx@lists.linux.dev, Sashiko AI Review <sashiko-bot@kernel.org>
Subject: Re: [PATCH 08/10] dmaengine: mcf-edma: fix wrong BIT() usage on u64
Message-ID: <axBLcOuMZC01HhjI@SMW015318>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
 <20261201-wip-ks-stmark2-dma-fix-v1-8-99748ff19937@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-8-99748ff19937@kernel-space.org>
X-ClientProxiedBy: PH8P222CA0024.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA2PR04MB10508:EE_
X-MS-Office365-Filtering-Correlation-Id: b9ab2a65-b266-41c8-4ca1-08df5093dc21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|376014|7416014|23010399003|4143699003|22082099003|18002099003|56012099006|261022105027099003|11063799006|10067099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	ocNtx6AXlcl51BhplOVRoW8PFrb+cSeEtFF5xTxHKEpW6DxyYc6CKwQpu+cxdd2kiCGoeGOYwwAsSz1e42knuTgK9HXEuk8r1MiY7kqHzflpVOmt+j3IDB1yxXcL47vpGF1ouWEyBRRW3HTEXgj8azZps5x7HUB6PJfJeXCswGHqJjpgwd/iRHA7U4IPy6WqH2JAoVYh8OjvKe9CBktIwdW/U1E0rhI/9XMPIa4UfCc+sNuZMz8KGusKRV6XqB0tXv3k5RBgteAb2Xg8KdwxdgOHtGBxU85tf7HmAzAaLOjdxujO2tjfC70rkzkUeFPwWO7PQmVAO2Wx3ovFCaaJhQFSVpUXKAHPZVAg4Yh6l685cu7orLT4RYQILqFgDCAdt7zWI1qzk5IlH2aASbBUCTSQ0bdaOsrCSxG+QKalJ9LHJgBDi8k7waDOU9si1p6cMpoRsyC/on6qcYjnNz3EExZaHhg0+0l5ZKkAqhwNEM8MvwKhCL89hp/Gt7tm9EQ35mt69b1BtgcfOoHVc3fVVI7U73bOaPDuQeTa9vczEkiw3jmrpXOCtc72sjeMnGu32S6sB2FO8F4nnrPcsfdbc51t/T68B4+1J6sqkzi9Opo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(22082099003)(18002099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4jDY4zVKU6J18Q/CKZ20dQzEtydcxvIEKwJhFjqyV56bkV0AfEVBqdZtKZWY?=
 =?us-ascii?Q?X3QlJZSRO5m6prkP9Y34OVSzBjhLMIVACDIKDXkRIkTPLuuo5hWbACwhTQLf?=
 =?us-ascii?Q?STLVYN5rkZ676r/n9U4o4SDwAC6hbBPIoxVZjyyzTuPHbgoPFYgD0CArQkMB?=
 =?us-ascii?Q?mNjdcqaW65WFNLvQwbgrWARZQvvYCcCsdzJ0L0ucxKOQbmeSV841RqH7eulp?=
 =?us-ascii?Q?G2B1ZuRpsP0OmtC4By1nCXPcCqWKsr+yLGaCJWoc3xNm1E8lezZPgVtAC+yO?=
 =?us-ascii?Q?9TqEWVAtUWBmA/ujhXPDoQhNPcbKi2/Xz5/pdXjds1cB7ZqWrNAhZG9bDps9?=
 =?us-ascii?Q?Qua0/TXbmtaIXX+Og52Zpgj7C6du5wSUw1lWTOA80Ks6EHVKhtuzZ+NdUkji?=
 =?us-ascii?Q?G8rS/x0y+N8OBs1XF03qKo+sHNZjyN6dGnaKbEfN3qIqtmqwc8mnPE4ScAwd?=
 =?us-ascii?Q?k0wukBOZR5BgLZKLph1SacMlEtx/cILgVB2negM6aJ5xFKngjxjUq1JOAf3F?=
 =?us-ascii?Q?tnGUG6/bcKyxJ78YIfJ774Kb9JBfrNtaALJCdcZUMRkTTSqJTahsYU6gOVqs?=
 =?us-ascii?Q?v+eEefiqWdaLeZGsOkKUiUsK7raaRenliPU5orHOU31nBY9u9CsFkjX2CTQi?=
 =?us-ascii?Q?SL6RqozgmZ3RftFKB6MOMMTRVmzeOOrGb/eRvhDzGWGSwaxnROGFSLohrMyn?=
 =?us-ascii?Q?q1StGvWYCunhGgZ64rYPVSR9+oMXoHYywNExWBzjwm/3i3Gy/ddu/Ngc9xoU?=
 =?us-ascii?Q?5AcMNe5S34WWT6EgOeEgkmdtvA6HD1BQjW05gto5ak7bQ4gXEKBQwwMpHDPM?=
 =?us-ascii?Q?4+PDA31FQhpp0WXhx5/5mbPYWd8+9QygI2C1bmvaGsefmhy+cg6OrD5WdbQw?=
 =?us-ascii?Q?UGSRMqpobRk8eOJxJXgWXDeUwqWJZRy13frt6x8dmElIEU8e8kXvFzMrnnSO?=
 =?us-ascii?Q?QQuxpN8eOF48TUHPNfSy72+HtBymsnAhmyEPGbjfGgG52M9fQWMpiQOa3d4a?=
 =?us-ascii?Q?vkH+skhHaILV2ihyhZEofnuDFn7/KLkE4oxKwVMf/5BjOXL6p9XGtK3XolrC?=
 =?us-ascii?Q?4arbOQH+YLNLlmkgCiAnyFuCxCxWS11T9ax7DGvEBvAqB7CZ87cz5cXy6Bur?=
 =?us-ascii?Q?f9SLgCjrOJmGR+NhbqrLEZqtL5lrjwhEoqzwCMSkpvPRjYEdNO8V/ZSaQzIJ?=
 =?us-ascii?Q?nyElKxeq2O2Q7xFft/UCEc2waaVQLOmUw5FVnJsFyF71wwgEZGYAXMXogeDJ?=
 =?us-ascii?Q?JBztCUrgh1YTVjZJZzH2vjB6/WIaE8MYhfRyN0gaOe0xDawNKHBaL709ZXdG?=
 =?us-ascii?Q?nfWReHvWn5Rdcso7ZU+ZusBBLiPt95UW7bkXM7WshXAiRqqj72urGnWhGbbL?=
 =?us-ascii?Q?wiMX5tRZRs9qevr9ZohfbGv2naKxhBBA8MjYxfixQBVvew5et3AlAN2bCMZL?=
 =?us-ascii?Q?iL49+oXfW6IMqZy7s//vlgGMo1Q0EeQ2VYyuw4TPWVfUepkYfvHrZBvsYhuY?=
 =?us-ascii?Q?Ym8OgeMecnfbtLtK7tcY8M43P1+uTo7WDYZw0i4gTqCmK6YT+1MMUaD4YVdU?=
 =?us-ascii?Q?v6VCOpEVmVUrl08wRPRrPK3n3BAm5i09N7haOWMF8G49xlMjqJrhlGC2yc6p?=
 =?us-ascii?Q?r8PmnVEy5Z3d+LMwVag7eTt88BAIpYP2XirIVGZ4MnTzi8W/skF4XEIK9LfA?=
 =?us-ascii?Q?av5EETfyLAsx9hFlPOaHlaDk6uIO1gixrrS3MLemosku0t9qp4a3YlyCdpoo?=
 =?us-ascii?Q?RZwCvgXTvqoIGDwVXI4F2LKqGmaQ/9oSzRGJyF2N4KoMX8l6Q0Z7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9ab2a65-b266-41c8-4ca1-08df5093dc21
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:46:49.5719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a6yoxhsScwAr6gd2lts7NuWFytqRPikS3IxqSV1rmaEjSEVoatHzMwFFWGhrhJGU1xdb+HzhBUvzcKMIEj3m3FFW6W0WMM2Wu6bzUzNhIwj4rR13eIgF0xFkYIRR3Vtk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10508

On Tue, Dec 01, 2026 at 11:40:19PM +0100, Angelo Dureghello wrote:
> [You don't often get email from angelo@kernel-space.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Fix wrong BIT() macro usage on u64.
>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/mcf-edma-main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 4e46110a2a98..281919f59612 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
>                 return IRQ_NONE;
>
>         for (ch = 0; ch < mcf_edma->n_chans; ch++) {
> -               if (intmap & BIT(ch)) {
> +               if (intmap & BIT_U64(ch)) {
>                         iowrite8(EDMA_MASK_CH(ch), regs->cint);
>                         fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
>                 }
>
> --
> 2.56.1
>
