Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230460;
	b=ldlIhZNJ08o+8/JfmhMF/pYqU/UNA4hP0uXcVFNajcC732Maga51zHvo/YnkpkUiXqv/
	 AxLFwJJS9BC8MfFSA+877c/x3HHzxPYmu+ZRxCuus1J2CVNDjaJWZUEw7ZZDjjBU1hPFJ
	 dbDPvoRQr56a07JWJ5A5M6/0iRPkjqzCfCT4A7aRAH6wDetUoeISttQ+iGxjTrLZ2z+fb
	 HMwL6Rnuhwk0/W5ISTcwHbbjM0YP8sVgJ65vVOVXG6bCUcQJVZ2PoxbeKRix0wi1jItR+
	 tdfIEKEGTO5nnpas3634y+0T/8KKUV4FlVthutalUFGWMfWKduRKFfp9LV167GOZhKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230460;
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
	bh=hEgEHE1e8C1GZZsAupBKfGe9QYUL37eQkswd5hDUaDU=;
	b=ASKV1EWnEBSJ0/latbvw16ql8uYYvmvbkMiyxyNZzdHFBzjiIzP0LaAVCiecBI9UlVXH
	 vkGDGNDzwwudmrGG8dr1uFXs2MhwhVMjqktC2QwgPkAOldtHbDISup6M85uNH/77ehQfL
	 pGdk/qxC9houb45Q85j1Lr9khqc2e5YpWbEIG4rElLxPaB/OznUJ0Gqtd0QKiiVpGFlXA
	 5Y2fvX5vVYC3hUvU2ucGXEoyWxvBFsVbibEhMZ4ssXSt5c5M49xzhX8bm4FxPMSEBHJpM
	 Oc8Eog7AE0asRW81az6E+FEyF4DPtrhrvF0vUyd690FKyB8QMWPGXPbm9ulKaHO+OPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K1q1Nmdi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.18
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010018.outbound.protection.outlook.com [52.101.69.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190EE606A325
	for <linux-m68k@lists.linux-m68k.org>; Wed,  2 Dec 2026 16:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190EE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K1q1Nmdi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bmouAjGzLuO/wOdV0uRFE0vP2+NpRLpiLviTq1XAEE13S2VDTjwpLHU1HlJs4hnx22khgsTXxSgoY+099vdu0fmNwfOllAHb8pIiZGe2BK+06KY+kx+Z1jZqoEv8b+/Pw7lgE0aBYaqsjZyzAINXu1Y5Jza3N1sYX3t9X8OR7lTrJ5nPcnwx1UFvRLeAKa9D+DgUBAxYV6Se0gDx4dNm+2mHYX9F0+PeaHp1uZch79Qsiq3kbAWBxyu60RF9C7NHoctbEm0cMc1RBp0hVFudSQ1u10O/tY62SUU+QX0bJY5PxeaserKuY9soxKd8kd8jDc6a1CIy5dzStfaW6NCVCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hEgEHE1e8C1GZZsAupBKfGe9QYUL37eQkswd5hDUaDU=;
 b=FxlxR6UchM4b4cKZn9fwKcodJrUQ3VGAeJxPNGGkIstoQO6ZJZ9gMAJrl97dhP+vvdyaT2zeRHGPQ0pO/s+He6D1L/e9rLP2lGSSRsVPAVdQA3RJwxiPnzlKZZWrYQj25NQDPdHOT1uwGcRv22UIC/jx0SEazdZ+8TzoOus0mySCBplsHgZCyWwtlzFw9UcVa4MTmxZ1JQtDLNtgv6MqQ+oXofVf+xxJCS6dCEfn3S0jg0ckI0dqUU+/qSGOL/bJS8KUFaFKWC0498KJcB1NBUua4bkTnO91fWCMBruepKmnFVlNVgGsiCxoggAzAbD2qBhghPcTdKG1Wt6cTIc1Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hEgEHE1e8C1GZZsAupBKfGe9QYUL37eQkswd5hDUaDU=;
 b=K1q1Nmdi8tsQM2r5gxay37ABUYHkmEtRVVvJvFMq2PqqmidGgoXvnW/l8Wz0+SA+5q2fpQh8opEjh7DiCpXsHLKcKm5mD2wViwQUJ3kFAz+SsFz5laGYAPoQkdPDZD7PSZD/uWtG816dVtqkN6hMOsjEKZ1Bjl3VU81T0agj0knFVfgJBGsdoG/pP1kh6ABgu8nsNovEqA4m8p1AjbOHQsELp+Cl2eB8HPZPw+ZLTWIva0GCv2pLI/1QQQpaaAEXW5xm31i5BVGOioSv1lb5KMF5CIVYpUINnLIcqPynYWmR58iPWz2aKFIfHN0SidnhRjQDHUj8rIZS7566amyCfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by ZR6PR04MB786831.eurprd04.prod.outlook.com (2603:10a6:910:dc::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:54:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:54:16 +0000
Date: Wed, 2 Dec 2026 10:54:07 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>,
	Frank Li <Frank.Li@nxp.com>, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 07/10] dmaengine: mcf-edma: enable edma clock
Message-ID: <axBNL0zj1sGCPyhq@SMW015318>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
 <20261201-wip-ks-stmark2-dma-fix-v1-7-99748ff19937@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-7-99748ff19937@kernel-space.org>
X-ClientProxiedBy: PH7PR17CA0066.namprd17.prod.outlook.com
 (2603:10b6:510:325::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|ZR6PR04MB786831:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d6f63bd-6ed4-4fe9-ffea-08df5094e6c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|7416014|366016|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|11063799006|56012099006|4143699003|10067099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	gnPbJqAfYokLnYnnPlMNgJ6INjTPexK792EheTRG1+381qec0V9oWZu5xLXWCcHzFtCrtPt9/myn68JWs9AWTdL/daqNJA677ZzfPPw8/ta6OwmmiFfEeco9RYz1iremiza0amWnkZ9Ebfppno7RT12r1TfVbYTQbwsMQx2o30Dy2ZDtvPKN2ywWMGyRROIg3EBfcaOb5U6333YEOcZvY4FAzdT4C+1FV8pPkMCN/XVAPjoHOA60CjARVIwpdANI0vYENXv+tqPLDzKhIGOCPMjxDi1nVOCu2SKczhmWGhdHYwNgqb19xY3uYN+asG5I/EA9G0F0H0fGt6+Xy8ndu9EUUz/ry9m5NaslqAYNIindWZ3p5v6N0RqJXx+3CVupBEBTX3dLPhG+onHrtGHmTQXDMROvE3iA/AG2O93E/g07+jcbR2jJ/UJFBFFckFZDJSm8bu6DXjrRIArecxhm9NH3/iNLnAXh78dnohw3Ww88hP4IrUDkMmFcxlvC4YQTxAQRo83wYFdfRMyIvZwbEqYax5MBqsYLllOCIjTonLnKSA1Ryjz5JJOMt1ggip3QGqR1VbZKUEn84GavybThtlYc+o7jFIQZptjLGs1cP+kgrozCGmuDRSfahz46sD+jih99s/WXh3rwzgO96RPtp5Kzc1WRuOQgG3S6KpGKppc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(7416014)(366016)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(4143699003)(10067099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zUeIwBbx/tKh6hB8VQc9QXpiPdGDWGkpilAG2zpK2uA3KpMhvPf+gWFSQUaG?=
 =?us-ascii?Q?wzZVaCSYgmfPyW1J6lqd8lUfWcs1mWv2BYoPhF/OHxwXDKiAVsvUrJnMBApu?=
 =?us-ascii?Q?kepx3qvMEFDHKdMMfXHi9V61v/fUpO8o5FHRJKP2A+sNqe2f1KI0s21eiJQO?=
 =?us-ascii?Q?s3PvfY1J2Bz2OdXD7yZx5g3V9sfFjt+m80ZbEb8LLAumg2zBeTn7tTfXrnW+?=
 =?us-ascii?Q?cf5zskLGphvTOoj8Aq1lLjJLjwsD2k+R0uqRfSo9ZN5XFo7xZKwxd3P/3jmp?=
 =?us-ascii?Q?9/7ls7JRtzgI6tBPAzp6MlktFSperBhdNPsXWwxWnV8G7N5kCxdl51/3RCGM?=
 =?us-ascii?Q?cb6Q1JoyauIz22V7LX5EpizuXbToZty6uM1ozln1lft5l4Yr3jzuTBk7wqk4?=
 =?us-ascii?Q?5Nj2FzFFa8g6SdwOhiAstOV5tDBJtpRTjeoaUNUwVp6J9OcCV7mwazzRWYAn?=
 =?us-ascii?Q?/6X6op+vUPBDCLq0JVX34q+DuwjFG/ij0oC71nfr25/EyQ4uAjqMewIjbcmq?=
 =?us-ascii?Q?Fv+cpWBpLOeecs6M6sDJn69EOa9o0vb+gXXdSO99jGtTA/DZa0gbiEwFmGyq?=
 =?us-ascii?Q?bOLjTVy0fnGuy+uTHUJlut7yioYSpj+16SxF4UAJF2mdMimBxr72DkGPyXGt?=
 =?us-ascii?Q?W/ory6nkzCvMCDjH4go377PPKSZJxbZ7kI9e3fYWnfSy9wDDebZLi/71GsUi?=
 =?us-ascii?Q?utkyGQA0cmmcWx4BcohvwS1sPWqHqnd6J5WNqwaB05sw7buqcnUUQgrZH0Jk?=
 =?us-ascii?Q?YXU1sfNM58V4gQyM+BXm7kmTUWNHaXzKiTc92boMXeVZ3ABq7Pg0KzdqimFK?=
 =?us-ascii?Q?L4+3XNPVfJM7C8CUWAyg63zFBSNWOouhepjN1VtPnot2UO33saez/l4RQ8gL?=
 =?us-ascii?Q?rHjvTjVYWGQrjSYKhhmOQ1Fa9LRxim7+qnnNNtnfYlPSuphZk0jv4B7k1sep?=
 =?us-ascii?Q?u+pMQzSnobVgamLYkh5mjozMQt2JK+tAnmQ8IMa55KHR0h1QNg+hLUcwZqZt?=
 =?us-ascii?Q?76nskQ/qKjHV7328VhDKCST9VCXPq0bRqvzpF8gAiysRnyFaE3jDgFosWEH8?=
 =?us-ascii?Q?FgUGG8r+RXSSOtoUFHyoixpgWdLIWKLUOtqhVyTa98OLTX6nJMnV5HX0ii5t?=
 =?us-ascii?Q?bmHdxkxQ85DCuVR2YrVwlALn+Re+SNAc5RZydayXTU+0CA8s/2zOCo2D5PoU?=
 =?us-ascii?Q?sZfQLeGibuUNGxiSE8OHl+w4ApFear2kTDVYgLsxqiV/5TS8zfHwvJiCdJmk?=
 =?us-ascii?Q?Px+McJV+COs2lMJj/b+JyaI5UXTBL+fk1DggJsadS9e6z+hqHzlcDcdQseHR?=
 =?us-ascii?Q?Ay8WGGUnUPUU5DwRL0w8vdFzc59fkLgK65HcajCcXnfkqvFfEtLUVOXFWxhY?=
 =?us-ascii?Q?WFavLoR0Nv3AmWL3i4LUAPuAaZUABMUD1YjH772kjLiWBjeNQkyIdzyRn7/D?=
 =?us-ascii?Q?z91kpz/6UrXXDPrS9ERnPOIDYfpcyQirhbi+3AO2qFyukYm9csU/cBSA6ae2?=
 =?us-ascii?Q?C0Xzu37D3cAz5gJweJ5YK/JhfHHrVOZdSdCEiC3dJnX24jWfALREE1Xhha/+?=
 =?us-ascii?Q?71k4+85eM2cVtRvg5mn7042cumNy4JPTYVCYLow4dYx6TacRGP9JOdETAYuE?=
 =?us-ascii?Q?4p4WtGlu65AmVvy4hl+2mtr6u373Z1wXAgstRZU6Rtltw7RftavZx3gyB2vf?=
 =?us-ascii?Q?mg9AOc9vDkB6oOB7yO8MJatJKEdT1ZWgB5Y68K/vN5SVkVv1x8niOXdbpUb1?=
 =?us-ascii?Q?T2jcKWsW/E5pntWV23VM5vYPLU37k1ltmw4RE730fLzBMaEICR5U?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d6f63bd-6ed4-4fe9-ffea-08df5094e6c6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:54:16.9189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I+kOyK/Cmm4XdSWIqX6VpWNtI54KtHN5G+Gi4lPgpSv/tebN6j3aPmpuqRan6GTIVBetjIYmtXmxg52iJDg5YiIh8xh1VYVTRMwzahGrmGLCRV3EKWIKaNnCCCzqSAE0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB786831

On Tue, Dec 01, 2026 at 11:40:18PM +0100, Angelo Dureghello wrote:
> [You don't often get email from angelo@kernel-space.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Enable edma clock on probe for ColdFire (mcf) edma.
>
> Actually, the edma clock was default-enable from the ColdFire arch init.
> To be sure that module clock is always enabled, whatever defaults are and
> could be in the future, enabling it.
>
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---
>  drivers/dma/mcf-edma-main.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 4ed0ce644e37..4e46110a2a98 100644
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
> @@ -145,7 +146,7 @@ static void mcf_edma_irq_free(struct platform_device *pdev,
>  }
>
>  static struct fsl_edma_drvdata mcf_data = {
> -       .flags = FSL_EDMA_DRV_EDMA64,
> +       .flags = FSL_EDMA_DRV_EDMA64 | FSL_EDMA_DRV_HAS_DMACLK,
>         .setup_irq = mcf_edma_irq_init,
>  };
>
> @@ -186,6 +187,14 @@ static int mcf_edma_probe(struct platform_device *pdev)
>         if (IS_ERR(mcf_edma->membase))
>                 return PTR_ERR(mcf_edma->membase);
>
> +       if (mcf_edma->drvdata->flags & FSL_EDMA_DRV_HAS_DMACLK) {
> +               mcf_edma->dmaclk = devm_clk_get_enabled(&pdev->dev, "edma");

now prefer use devm_clk_get_optional_enable() without check flag
FSL_EDMA_DRV_HAS_DMACLK

> +               if (IS_ERR(mcf_edma->dmaclk))
> +                       return dev_err_probe(&pdev->dev,
> +                                            PTR_ERR(mcf_edma->dmaclk),
> +                                            "Missing DMA block clock.\n");
> +       }
> +
>         fsl_edma_setup_regs(mcf_edma);
>         regs = &mcf_edma->regs;
>
> @@ -262,12 +271,19 @@ static void mcf_edma_remove(struct platform_device *pdev)
>         dma_async_device_unregister(&mcf_edma->dma_dev);
>  }
>
> +static const struct platform_device_id mcf_edma_ids[] = {
> +       { .name = "mcfedma" },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(platform, mcf_edma_ids);
> +

this part use seperate patch to fix it.

Frank
>  static struct platform_driver mcf_edma_driver = {
>         .driver         = {
>                 .name   = "mcf-edma",
>         },
>         .probe          = mcf_edma_probe,
>         .remove         = mcf_edma_remove,
> +       .id_table       = mcf_edma_ids,
>  };
>
>  bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)
>
> --
> 2.56.1
>
