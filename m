Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230282;
	b=fPQHyMNldSa7/3mu2DQ2tMDFR26EwdsjKyRRgZ35v5w0Mxi+JpUF08SnmMnCwCiKG3Jg
	 6B1cYPHYhBHs1Y4+gla1M19fXvof7RbUhcoOf5dkDuHA6vdntH8SdSWZ0dyEd6ikTw24t
	 v9opndrMlBErHIJ/kY54SFI8KVkhUEHe8nNjkEYqkPUKAchRqXK7W+Y3DSvd4HrIrH105
	 AWvj41F032VDYMDyeu4sTPTF+FrHhV/FedAUwakS0waFa9D1C7HkYteWknRJ5UbgU/zbS
	 hUwwKqSKxHSECXCgxWbxwXvFaowRFlzxNctGlBGVBXGXiCDwVLnG4CqCA/4fSLFewkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230282;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TwvtqIJkB8e/ds9orISuILar56/D410XKrcuGVrub5Y=;
	b=PHN/XEZDJmdVkhjpZ0ZUEqaLYBipPCa7dzzUTyT6tLM+QYxbgYXKT6ot92Sgvt3wdL6K
	 zWkm4e3fUPo1LeJ9Qndc2CBo7frGPXfLSlva2FvJeSZRWbIrvBpYb2CV/JU5Ltk+/pIOV
	 MDpsMGe7I1wXiH77rX9lDvq0PnRP8yScco86oJA/8EeXCOF6teivcM01VZXb1QVsVWHsp
	 6e52t453NUhV0k/LHCgNcwn8EF/a51vwZnMjbejDrnXDyaXSlPe3ieQLfDK39rYGIwKS5
	 vHnYeLARdlSVEMaYsmEovvJsvi9NPMI9sUgcEBdht/A+GyLChCdFRhoKIyatngK9qFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uh++6nZC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012033.outbound.protection.outlook.com [52.101.66.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B20A606A322
	for <linux-m68k@lists.linux-m68k.org>; Wed,  2 Dec 2026 16:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B20A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uh++6nZC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fKYLAXy4ltnSWANnfuC3G0XvsJ3Px76ehnSbolpNuFTXtIaxcPdca5zEa28hpL00v5xjnx485ONTy+6hs38Fp1gw6GCjmwTOb/DD2Kz/mtEMN10g8Ua8efTbE1GxmK0Os6oGxUmcA4jzk9U1c6TFoIMTfZ1rdwy6tY2KKI3iLwWjdCoJHctdgSx4Hj12Ev6QEW9lupMzwlQgHF5/CS7+IvbbvDwztpgBXy0enLi6Do/2/85IoFc5nE1BmiGI15KBI+Zeor+FLpZrzFfwSE+DWX4OYBCs0RODxK3PvO8pvieeKygjfbxZjyFLaiMlDk3zbsVSQ+EqF4/ZRZJFfWP0pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwvtqIJkB8e/ds9orISuILar56/D410XKrcuGVrub5Y=;
 b=XWutSP91OY3o4Udu4K4iJegtdDQ9l6q2KtiI5XlM92GV/54BcYIOrlqyG2Ohj1qTL7SNLMzd0TnP7EwuCZ6HwjQpZIAx589Pd+jwZNwzxYa9eztg/q+afn4ReAEGsgHEvOGBRRhhBF15drxJbzKcuj6pvhQKDaKGhMuROgbAVqDRGD3noKrH2eq8gBXKBeMZyyL2Is56GUQ0Fil/OcI9acrkhvVZm2Wb5m118Fvd1TuLejb90eGUVOPs5twIg/BbyoKneOAMHnE3zJv7dRsHJp9muCQoK2IGLVEpLqWF3JwKSHQOz559YHY1KhDpYzQxW5a5L2Muc3rh3pEbZrRR6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwvtqIJkB8e/ds9orISuILar56/D410XKrcuGVrub5Y=;
 b=uh++6nZC6+eM6O96Gz1r4u/D1a9DQbgmllGVkumo8VX6BqYKYMdEzWANcFQE1jxi9IPivNvtd3cFzpdCTLf/MJWUn96ToYZtB91WfsSCHp2jKYyetRWSvSR/RGMUu3kaxfOyqXELXa7NGZTIzyyY5VoMX62a3FQCjtffZiAnEcHUDMgLz4W7NHPVpKQheCAnlUy3yjPjVm8bX80elZ1tYKQpQ2qFAnfRgx10Pe7eP/lgoaubmKDWT16A7Gvnti5F3njbG/gkf/NSnZAcIerPRHukyYSNyachWvzrnXr6AtEG3bldsTqXjnSleXVN7QG5w59ahjOCIvUgv8xopbjCJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8560.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 16:51:18 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:51:18 +0000
Date: Wed, 2 Dec 2026 10:51:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>,
	Frank Li <Frank.Li@nxp.com>, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
	imx@lists.linux.dev, Sashiko AI Review <sashiko-bot@kernel.org>
Subject: Re: [PATCH 09/10] dmaengine: mcf-edma: fix wrong error handling
Message-ID: <axBMfL8qPz2QfTd_@SMW015318>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
 <20261201-wip-ks-stmark2-dma-fix-v1-9-99748ff19937@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-9-99748ff19937@kernel-space.org>
X-ClientProxiedBy: PH7PR17CA0040.namprd17.prod.outlook.com
 (2603:10b6:510:323::26) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8560:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1521c25d-a9a9-4b95-b119-ea713db3923f
request-id: 23796876-81df-435e-9741-08df50947c4a
X-MS-Office365-Filtering-Correlation-Id: 23796876-81df-435e-9741-08df50947c4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ePL/cWOxVFoW1ZSlPdMNb8h/a1Fpr9wfarwbSO3Ijm+9ZS5bY3Z/pqzw4rYD6mm5rzSlBVMPnk3HH8P8HlGM2orkwcxZlss92Ko+/EzHhWWBYTanjIH37kRyx46SmhJVJaZQVLaMHB1FkwgpwM7elb++ASxpL5lQNg+WsGxQTZSA4b8XOojfDD5L//miZ2s/ydjwD1pzQpkl4DWjHBILm5KbRRWeQgbW92vGhsP84vBKJsYYkyo59D/g/qkjhlEeDzQaTQ8IfS8yDx+MpYWeSvM2NSxfzZaTgyreMOhd4RDWV5ZVjIadW5cztqMkUuETdlnaSLeOIHt/qN/ZAoCquLfV/sDzHpUVcBT/hx44gfnQavO2rq53cCy1NWbFNdEI5u/o9KGnnuVjIcv2r8gdlgOd8ESjEtVh2QHkjEvYSxiw2E7+K41QGJ/CDf5Ywx4C7I6hfrUM+TGf1M49VAgHvboXKIjm31eut6X3UQLVrWD/noT0260A+xnvTyAY+QgvUpOqTeRs+17toYe8+jUIC6MY1rqEX17ivgJ+0tHOUP2uTUx2mLKqwPiFATbjvTSE/QZiy5lxWQ+1J1fReTExr5n2QZ1PM9Fsft3LYYT9pwI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ugAYYpTu3zqLD95PT08Ee5+Dfd0pbqas5cyZCO4UUVr0XyKxS5F60C14HuBU?=
 =?us-ascii?Q?q8oP2G5DzEUECqopO69Smv/W5Xx134Q63xWpN/P58kvjzkZowRFmCiQUt44F?=
 =?us-ascii?Q?8oak9aD4QH97UNc4utdrqwvuDsBSF2xeGaX/k0YkJKoA4JVVBkD5/Nc4To1m?=
 =?us-ascii?Q?99YztgjRPvunu7jU53skf3Mx1Lc5LJ5WTLBZgaAmYbm1/io/97Y1ctzMQDfe?=
 =?us-ascii?Q?4vbFTLRvtdiUUrTJCM9t7KNEjzDw/JpHjUzXVa8hABMkHBpakNaxHHP8KPQH?=
 =?us-ascii?Q?BIkDcDNEMEBBlm6Xo2olWaXghbuaghXsYurjxk+K4pBZRDYbEHn4yr0OU9nN?=
 =?us-ascii?Q?F5PqUTUJFaxU2py4FygISSjfUYxJXOeTUd+IXsE+3ZlpOXz/0OlVu+OsP/D+?=
 =?us-ascii?Q?b5wZAxOdiOTU87eezDqnP90myNXH2yV4wVoViiJtgY0v0JYctRqDbLm8GZxT?=
 =?us-ascii?Q?xMCHBA5pmEu0UocGWIbAkzNNNnMdYHri20aPzESQ6CUftW2D4zKFdNU9MPLT?=
 =?us-ascii?Q?L/aWtIYa2laaiw1z8abUuDCaHT3+Q9lBJnv56K9dJdbzulOhw0K7pWaag9Di?=
 =?us-ascii?Q?4HhWbwUgLPI4ShTsiRHryrj0bkxevMVvxtj3sd1/8Fpv3CbIhDGLffJKS0tj?=
 =?us-ascii?Q?PzcFWnn3uy79wr8xGX8NS36PWMBc3Dd3H59JumcLyRTrSjI1q/ivVdbGSsHd?=
 =?us-ascii?Q?Rn5FqivtvkQQ3VzsOQf0gMdC98jcavS3AK2C9D26zL1s86iiJa/8Aj/EWKrA?=
 =?us-ascii?Q?gYLklPpAp6gHBjE7yMvO8k/znDPO6p1n4RNEehLgyyB9GSlJNgvPJaeKqN20?=
 =?us-ascii?Q?6p3rtI9nr102Og873rc8x+pPhesm9sOTAI1eEWL9FL80Td4muLweqM1zDahZ?=
 =?us-ascii?Q?23a60ilLC0pPrXCcTFLISbnwwNEl7644lISZWUxGFXFKLHkuQhPx3+5/PBg6?=
 =?us-ascii?Q?QBT1yy2gHLhu4wjShIOIvogbzKGefAepML0muNA/FB3Gm84gf5X/rjas8S0v?=
 =?us-ascii?Q?9SepILhFNL3MiCoqTo9zKO8oUs6sKOimEMfAnKY9Rv4MLwbiXhfN3yE+Klk1?=
 =?us-ascii?Q?Mayb2GEGuVPgSJAGcDZ7zt3bYWm5/zMW/n0icA3AuKubcMluwoUR8na7KwVB?=
 =?us-ascii?Q?vYrmTNy6jhNBDTlNBS6D03OaNRa/33Oep1lKSJ3o9BbfEyxKNXkSNSEwwJOZ?=
 =?us-ascii?Q?4t1pG0JFCr1FuX7S1Sw/USmL4QpJJV7WGe+8b+xdmICcbVtxQDxEwNopDpqp?=
 =?us-ascii?Q?ud9hg+CyfxHhwBvcbzIGoJylvJD/p0T2WF3uZJ+H1OCzuKB15nswzhpVEitC?=
 =?us-ascii?Q?JYI0Y7oQwAd/hYGxdSzda2nLdsh2aqPJm+JLyKwZUgYelc4knyIazvjockUv?=
 =?us-ascii?Q?PjYdcxj8Zk7tV/Vv59wQeDX9wN5ujYwK8vR224eOSGn/MxEWgAR58QtGpZgx?=
 =?us-ascii?Q?Pd6hMCFg+MHyEvwjn2oGt/7mXRB6rR4jdqXZ9Tovnj8qYlGcqnQ7hU9YJkW0?=
 =?us-ascii?Q?FOSYNtDnrGR+ezu2z7K0V9C1WUZ3gH5nNM1/sbVyVeZlrfhpqCpWgLs70hXE?=
 =?us-ascii?Q?5xz+lorkjVPhMkcwFJXGv9mmxe04hWtc+VeRSLLbTIEcTlWifOoMa+c9jZdI?=
 =?us-ascii?Q?M24FHro9Wg8DR9n9gXHgYmJdLjj2I/MDLruT1GF6QwCRdP2ow2NdwfXr2vFZ?=
 =?us-ascii?Q?wGcv2uqrlrz4dTOgG/zUhQ0eFLqqQw8ZkGcANPqvZRGskoyJ3YoHRiw3uAuE?=
 =?us-ascii?Q?DS97izhU541CFN+rjFMrL+C2v3MFFNxETbKAdvh3lxcv6CO8y+VD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23796876-81df-435e-9741-08df50947c4a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:51:18.2654
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kONdMT83+V+/56JmX3LFOEQd+kXjI3thlUiHylVlLJWAvpOBKHd+J8vcpE9GMNdmSAeU6UOmRtnhiiXZG3QCOJ3mIXRmKoRM1kq9Mit7Qo+scZrZXEahPmRD2HCIiuK4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8560

On Tue, Dec 01, 2026 at 11:40:20PM +0100, Angelo Dureghello wrote:
> [You don't often get email from angelo@kernel-space.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Fix wrong error handling on error interrupt.

can you talk a little more detail. such as previous code miss check high
32 bit channel. Fix it by add check errh beside errl.

Frank


>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 23 +++++++----------------
>  1 file changed, 7 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 281919f59612..60940c891409 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -42,29 +42,20 @@ static irqreturn_t mcf_edma_err_handler(int irq, void *dev_id)
>  {
>         struct fsl_edma_engine *mcf_edma = dev_id;
>         struct edma_regs *regs = &mcf_edma->regs;
> -       unsigned int err, ch;
> -
> -       err = ioread32be(regs->errl);
> -       if (!err)
> -               return IRQ_NONE;
> -
> -       for (ch = 0; ch < (EDMA_CHANNELS / 2); ch++) {
> -               if (err & BIT(ch)) {
> -                       fsl_edma_disable_request(&mcf_edma->chans[ch]);
> -                       iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
> -                       fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
> -               }
> -       }
> +       unsigned int ch;
> +       u64 err;
>
>         err = ioread32be(regs->errh);
> +       err <<= 32;
> +       err |= ioread32be(regs->errl);
>         if (!err)
>                 return IRQ_NONE;
>
> -       for (ch = (EDMA_CHANNELS / 2); ch < EDMA_CHANNELS; ch++) {
> -               if (err & (BIT(ch - (EDMA_CHANNELS / 2)))) {
> +       for (ch = 0; ch < EDMA_CHANNELS; ch++) {
> +               if (err & BIT_U64(ch)) {
>                         fsl_edma_disable_request(&mcf_edma->chans[ch]);
>                         iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
> -                       mcf_edma->chans[ch].status = DMA_ERROR;
> +                       fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
>                 }
>         }
>
>
> --
> 2.56.1
>
