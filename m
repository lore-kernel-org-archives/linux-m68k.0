Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762705;
	b=xfgzbvHtTNk42N29NCQ37+OTOvnH3p9HgeD9cvC+yM+vJ5f2Vjg9f0dINa22sSMfHbRO
	 I8uvEyGj9dZJwN0ae0iQz5ZolQCKTQofbCLqclc+dOBilI9j73ZsgzvbHKnpWBSJ15utF
	 PlD8YUUpfUiCci5Esl8B5UYlTL5u/gsuZAXnKPLtecq8r/+ebRH0ufTrih64AmJoCcy9m
	 momc72zNoAyHrLFFl72ABpcrFSdPvAgSMW2cgI3CCRB4luPtfjpTmOmTJ239l66yalOi3
	 Z6e6Cz3e7fhyHQpuSmM889Lo/vLGlONH/CSzZAwEXa+ZV06acX50e9xD/vjRFoBJoFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762705;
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
	bh=oZz8FRZ+G6a5AsD0wtlDFkydjTdoZxTQgcX0JytdhYQ=;
	b=sAzncpaa0chwuEqHnWWg6y2UHrx1M39zwJMAMocO3FaQ1ns0Cqqq6/W8MZS6BEM+BQrw
	 cW64dChJjgUPxZMRUKN5W6/JRYJ0nYbPHPONozlafvm23IR7nJHC3h2U0d5+AWOoI73fU
	 ypkbEv80JfVBsmRN3FHb+wLpOpLRQ6sBP1gbj+rpeTXj2bAiPafa29CrBKc0/CaPBp7m9
	 vB8Y+3SXwcQhN8eIZp1B1Vj3sIjRsRwWBI4pl4qrqS5gXEJmFxbfW1Jnesrd5b994DDHB
	 jNP/MWpjp8KKnX9MQO3e4V1WA7lLBsO/c9j7fsYUvFt427yBzxUeaix0pIspgTfX9xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w8r2ocDY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.12
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013012.outbound.protection.outlook.com [40.107.159.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30282606A334
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30282606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w8r2ocDY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O5hsy7t58A8RYqLfb601z1tfqbJS2JE4y53iJLAirTJdGdkzlV5skmLn2ur20vKNIZMCX0NtPP0gCKLr2Gdj/bvbU9xQyeMgttxntUIC5G0rhKEHo5lMhpEud5lQEaLhFeFu/7iYAN2zgcMBiRiz8akDGrbd82EHKcCXxEMqpstP3QJMdcDHtOqLAzZ378+Pz8ILPL1Mf6c5JoAqSztRUCtOmGz+KWQDZ8/Ng9NuVwbT4+Aaer92heDyU1Y6GRN7UTkndtU3mZNZVmGmuakX93kx6S1zeT5Oxo4SgEJvxcMlV7tBp6QgtorE4LTg++98II25kpN/ulWTmB0HWnNIbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZz8FRZ+G6a5AsD0wtlDFkydjTdoZxTQgcX0JytdhYQ=;
 b=QUiEtMSEJbVoN+pTthJotVgT84hpLp1CrXIBOywZ4iy5NSO1t2J8y7N6AqtruERjXaSvE0OhUaap35In9LSNqIqb+8OWgbA0fbFD7ROym9AtSAo64ftcKyQyW1m9ps0A0n7yvBxOIvm2pxrXnSVx/iID+b1nlGv51dBfjeURBDKbGvC/kFt4V9DCDQw6V2JS4+iDY+IrrHwn8A5LxEe7CxuSmeejbNUewG6Ab3wa12T0cgYBBvPpytbp8UkCSjwoxK0r28lW0l1KsAumqCTDax2pP2C1nY8wolNQtCbCzK0pk/Z+hlZLU/vqbl1d4XUD5Xarla1FBOid+85fkwvzSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZz8FRZ+G6a5AsD0wtlDFkydjTdoZxTQgcX0JytdhYQ=;
 b=w8r2ocDYpCeFZqKLVdb/Tu3Y8BJgwxsdaKznSSoEhQZpCqpyl4vwiYYPojrjZWhH82jmqUOjGnvPTpinXAWTXVSA+5rH3Ci8wDXISCxCLj3KZJRDcxCyeUy2jgKeCD4wge3ELEt42HbKaNG9Baa/YKTogXdtfbIiUrsCpM2CbRW34WuATgdaAfarNgvVmHjQOttqFKQSmf1Rcro4889C8XxcspJ51LiaLBbFvKiEM9KTWAw6qPu9mtPhUlRfGCiwPmbb3a08fmHS0LEsC4veMKn+oBL/95X32sEVLDcr6suFoVmugYb+kU9HySTRDkW1uAJ/t1Td1ESxNlmhnjMsbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MRWPR04MB12041.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 20:45:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:45:00 +0000
Date: Tue, 8 Dec 2026 14:44:53 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
	dmaengine@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2 08/11] dmaengine: mcf-edma: enable module clock
Message-ID: <axhsRUAOxcpVbvim@SMW015318>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
 <20261208-wip-ks-stmark2-dma-fix-v2-8-0256b3500e53@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-8-0256b3500e53@kernel-space.org>
X-ClientProxiedBy: CPCP307CA0009.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::16)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MRWPR04MB12041:EE_
X-MS-PublicTrafficType: Email
client-request-id: f9565631-67bf-4854-89d5-f7a2b8be8600
request-id: a37b581f-25fc-4f7f-f676-08df556c20b2
X-MS-Office365-Filtering-Correlation-Id: a37b581f-25fc-4f7f-f676-08df556c20b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|261028144727099003|22082099003|10067099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	XtS81E6cmTc9TuYGiRmzD/uewlgzgpdr86Xk/A1ny+MpHIzPQiilr582xDeqxikxZhwQAzHSjhZ9Y6CPtKhqRiBhVnhlDrQDaf/EnH/fMzGRJBkOmkf6ceDu3u2Eeai8r/RlUSBM1XgCHbcZhQdZy85h/ePVJo3sV3zuHkjSvZG6+AfQACR+K/pliVoA2QNJRKd+obrDPGYgtyoUiYFf8dDYQC+kXKiOTM71F1Ik8wlxx5vZS5gUB1GcMy3AzFu+jsk6fH9hqz8CMchmAYF/R9iubvzGpYXHEGN7MWtivYIfJZeyGSNDFbEBXWGRz1GAJJP9CmlM8jO22O8gwq+zRkISr+5TIrxoDxD6wmyx8yV5Ut1sT37MW8BcNVWz66ftNLqMR3d0AQiL8ba1WfW6ilQuPZU0Rmpf0+QOjRrNWKRL58qgrfYS0VzR7iBlBBrGJaoNsCP/RMxlhA794FvG6HQoGnUEDuqtFi+D/AgOD0jiZYW95x2ND62wRA+iwXUL/ULvHZHinVXIjA8YQU2x6OGiwCfoD2EyFwF/vlr2YgUjaow4iqQYPWtHcUpjqbD8NuC2cJg1FJkMlWOctNQlioGwcutjaWiB8W6TTrZfwi4MXf7CGkNMTbi50msVlEZSiDYzmk67zWbsq66RuuhxpgdI3s1nJULaNWglyd5q5lE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(261028144727099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JOzC10HnjTDgukN0ck3YPICkE65VlGdEXiX3Q4UXZPckdN6PC/hoEdhZ7zUm?=
 =?us-ascii?Q?usiP1mU+CttyMY9T8SLIyS2jQYwboZSp/rDXWSj1EsWsKkcwtlMdVJmfQLJB?=
 =?us-ascii?Q?E08nnQ7dKepDchpyEqwPYhm5pqzjTqROfoBp6Mx+yD7+/kQUB0Lw+dSfP57r?=
 =?us-ascii?Q?P+FQWfbb0ebeLRBcqhnqFYVp7J+2XOXwkI1URJUCcO3Kr2onH51UGuNzC4EF?=
 =?us-ascii?Q?rUi+fNaXmV2RvzSGRt6I9f+HYywzy3nlkJwAOxQbPWnayCxJs3ZWLKc9wnVt?=
 =?us-ascii?Q?fnHQI3LV6xFhC7YBh+Sgosedo50kXh/pYOeWEGlQkAQSfFLzU3/im7JYpT2V?=
 =?us-ascii?Q?fMt3QDM8Y8XBjlu1MudnnOmNkxNWPRUeEIfg23KgI15Tq185zZBjY0WIxjpc?=
 =?us-ascii?Q?TquL56fd1ij79ITk2hk7Jmi5Z30kINspOtL2VofzJRN4rNDvmvZp3fSXUrPq?=
 =?us-ascii?Q?dJPJEbWdyiK7kv9SX43ZD4hmkY2M9jhluSjyDsox0/yePmucRno4a8NKQKVD?=
 =?us-ascii?Q?0w2jbl9Zef2m2Z2nZ8m+PJdRW1LOjsLHtWM1GUg1e/k8NWe3kJAj4dMLfWTe?=
 =?us-ascii?Q?i3uBWbRf6SfQci/huzRIuSKI2aac+ktro1kZSRD5bNiuFz/+v6DJjlGjsvdS?=
 =?us-ascii?Q?5abXcm7vpgj2ooFUygKsc2Fzqda0NFwaKJEvJ1mJ7D5mnCm9mo2LphHYqVCU?=
 =?us-ascii?Q?oMVYulxNPEjAfsepJuulXNFuhk68aQRR6oJv04/R/aN0ZGOwbdALqggdBW59?=
 =?us-ascii?Q?yBmxtjsgKZfYTkiwalM5cnTJjMm/bVQKQPeL8O+iy4LIItdoY21RFdj8MeeO?=
 =?us-ascii?Q?9upn5aGWonNAMubohdW1HLSiOw9I1iYF98wEuxSyfMZtGJY5APIxLUS710f8?=
 =?us-ascii?Q?Qo5fJhdTW8IzqEtAZersCAcsr/XYP4Fx8WpFHorsy4OUwVT5kx1niuSF88GC?=
 =?us-ascii?Q?olnxcfImXWAion3x2M/AtwaRCsEDumQ18SaquIKNSJ2Q3L1Geu8nNt72M8rz?=
 =?us-ascii?Q?9/0cr1G1LVVLVhYt6wfxzF+yuzHEJYdrNzFI8Pc17In2+fRostxGkZYBHxxb?=
 =?us-ascii?Q?MCmJsUitaBWijZSrxxHKkaUlWJLa9RoFM2sfAtCmWRwyA7zeKM8+5+zgTOGE?=
 =?us-ascii?Q?HF+PXih80HAHGx1i6rMf5UUkCTLlvNRQqCaNO0PC99mAT1Zhqech0uVDt2y2?=
 =?us-ascii?Q?+PhtkPXGEgVwhpXotiBaz4sZNdcLvbNTy2DDqwosu+YRPaz1b/b0sbCqkFVq?=
 =?us-ascii?Q?RcHLoSA+TBBxaE883pOJWKFqOXdOy7unufecm9y5yBPi9c4Dt4zTc+mroLzC?=
 =?us-ascii?Q?JXCtNGCFhx2rgakbG68NCHH5VjCJiDjC7sy1AiHmiRWA1iZ1MIg3w5PvXrpq?=
 =?us-ascii?Q?JphpzD5sSjDpF72uG3P9cyV8LjQs0Hwu8D7/oziu1MJxKelKeytSg3D4swYd?=
 =?us-ascii?Q?hJCOZ4jxhzkwJX+wDIYPO3THoAgI7kyIwr5HlDF0/pEA0YYhZWhDbif7NQWv?=
 =?us-ascii?Q?QID2jWGXOMTTJDuDjxbchKK7Jx028T2IiQZLo2epjbA0M/Cf7lDRSRc7DR6a?=
 =?us-ascii?Q?kWOXHCZu/FbqGFNrMp+2tCa445inlvmqlCLXseK5mI/FFRi7BjlJVETCW9jw?=
 =?us-ascii?Q?u+pFTUlB0g4Lmb1Qj3NoDGiAJNYBCB6NV3t3+LpMUri2UWX/tX+Pqp18y6jP?=
 =?us-ascii?Q?0h6SOZEgWQLRmbu7/QzrZINBlYuLLzytaroEzsISFxhlA7vbU+3E+81yrhRx?=
 =?us-ascii?Q?5/BfE/vAmrqSZEZPTAp43tCdA45qEBP4TVTK1psnMhwBuRU7gNWz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a37b581f-25fc-4f7f-f676-08df556c20b2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:45:00.5719
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JvdN9JHtg4MOeB19p/25/QjySLzYs+k3MY6oUo5mGsH/5rP4LkPur9XygHQC/Mch7BsHzqNM0Ck+Nqn842/qtmlvU/9ZHrNMjEJ9fJ5KUrMGlotBTrlMdduJ2MpjIFbD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12041

On Tue, Dec 08, 2026 at 09:35:12PM +0100, Angelo Dureghello wrote:
> Enable clock always, independently from arch defaults that may
> change.
>
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/mcf-edma-main.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index b5844a8d765c..cf2048bd77bb 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -3,6 +3,7 @@
>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
>  // Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
>
> +#include <linux/clk.h>
>  #include <linux/module.h>
>  #include <linux/interrupt.h>
>  #include <linux/dmaengine.h>
> @@ -185,6 +186,12 @@ static int mcf_edma_probe(struct platform_device *pdev)
>  	if (IS_ERR(mcf_edma->membase))
>  		return PTR_ERR(mcf_edma->membase);
>
> +	mcf_edma->dmaclk = devm_clk_get_optional_enabled(&pdev->dev, "edma");
> +	if (IS_ERR(mcf_edma->dmaclk))
> +		return dev_err_probe(&pdev->dev,
> +				     PTR_ERR(mcf_edma->dmaclk),
> +				     "Missing DMA block clock.\n");
> +
>  	fsl_edma_setup_regs(mcf_edma);
>  	regs = &mcf_edma->regs;
>
>
> --
> 2.56.1
>
