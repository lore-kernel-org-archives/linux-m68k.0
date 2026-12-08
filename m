Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762814;
	b=LQMjxcknn6pMEjtYYJ41hzRYB2QdI3qHpbT/ArrHRPfMDJPoqZOIlo97ozfEJBUYEtOa
	 4jzLvu8EbaIURKA0IFX7kunSQ7Fs+SjlZrRiTOD+5Zm818ItRZ+FCCxHJHLf5SQTD1DOx
	 u7bNKjtVZhSKB3FlLA3DENUrJUz8+gzQ1ykkGm97XfjmWj5wPmQ5XdI5rYtBP7q3Cw271
	 rHO+Fr5U4Fq7jr41aZzy/Ya0IHxGg4oWbJAbWaSm4bvaB2CbpW6R5z4nIBKxja37XuU5A
	 +xdiAegzdFg5poP5c0W5x4XVCrBaZKBvixVqXje7Sg7+Ix0kMURV5JNJ6iuDwBUKE8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762814;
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
	bh=O2MUlkyMAlgOYI7bvb0c+QWMGwU4CfhyAtIn3MrsnjQ=;
	b=vliO1oQJy6vxqZLEyUWksiDvdSX1qMwrFZePYriKnwTQ5H72x32e4xYUXiDpgihSzzaB
	 HWHFocicQLOEJBUo420TCWlHPO0yWmdoFGe/FRMUVSVBSoVaHo46ugG0wCn+p6vgrd4vn
	 A6zh4Yi2CT72beWTr7uBbKZfll+gS5p/j9eGUNfiR28V++z1cXrfpmb6hGMZo/zmrJxcB
	 UvqPLsBEzCxFwxkqdF5js3Vc5mTq8eSjNc3U6sq/cIHr31wIp8a2hHJ9BaJZGUfvEGBgR
	 jbkxM4H+Ap2+jOpt4kU783SAPCH/M82kviYJxOkZ2Iosw0TRtusBY7O/sdg5oZAwxWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kDhvF9gE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013007.outbound.protection.outlook.com [52.101.83.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFF6606A32F
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kDhvF9gE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TsB5nRfBRp4qibetzDtM57f1TNwwWbXpGmECZel3Y7AEJhWiNYb7xwejXFP/fm2cHBpKav7TPTr5U9vurBfqXTsuB+6iuVnBwO8GhCRPtv4xelevAHYMY2R9xjtElPAm4D+gMopT9tkWi9Y850cRd38WzNMcT7VpAHZOErJ7KqHZL0qtAGw/V36cYvRCV+Reffi0Doh9MUeFmjy84jVftXIualp819eRIPujxO1UaailKWybPIfJgEpzXprN1SvoGohkA/PRVf+GvZrcTOauyn3bMus1TmPMx3QzIZvB/FkBUMNqgVnGZGCWZiW6psmVcBC5WsvRWaq5S5UhlKoS1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O2MUlkyMAlgOYI7bvb0c+QWMGwU4CfhyAtIn3MrsnjQ=;
 b=evhD3Hpd7eiQ74Oz09eCpP+LMF4pazM++zrzkAl6XPFM6aiFa3521eBrinWbazdiMB0WnKA1d1iw2nn1lVy11FEq+obNcyRwHEpHbILKJYAxk767ONQFFM+ZFY9nUgnFWVYjFR9/tPvvOYaAcjYwT/p3+6Iz5Mn5afXHGigH7vtIPajIELBLWV3z5NeTF5xWd+3zgvSwyO73yAUVHLpZmL9d+QX7nEkYNclKGauSkpH/S/XxuT0oGMydOInn1RPObX497MOIUS5H0KqYB8JXjo3oxuD8FqfBgt7MEXtrxhEKaPvm/EwkRaFuJLxN8kPW2nZbYNKv0kVoHAHohWxbDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O2MUlkyMAlgOYI7bvb0c+QWMGwU4CfhyAtIn3MrsnjQ=;
 b=kDhvF9gE+zSHZrnJ0BvU5fnJqjfAeR0S7O1ldlrlews6ZPXVqS9581pfpfBfpc5NP8Ky8DMqvai4GxnzDFeCk/GY0fer965ks9uLXJdq4c9z4neHU3OzZk8XkAaB14HiM8DmwMVnWfZlIq9Wy2O0nLt7vLAMCH3KVF0kEBYmF6ymcwcir4QEd+Rq6iXNwuIkrh9K4DaQxeiZ0beqt+TDMIgr1KHHw5WZwpa7qR4NzVRBH9KholtAbTQtsokPSqbDFprRH2/m2KxFbleS4NMEKmWFY0yDIQPwzdGwVZ/k/rT7CpXxnNmlD6hJbHmWGni0tjgyDzUM5vjKcpNkuYTASA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9333.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:46:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:46:49 +0000
Date: Tue, 8 Dec 2026 14:46:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
	dmaengine@vger.kernel.org, imx@lists.linux.dev,
	Sashiko AI Review <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 10/11] dmaengine: mcf-edma: fix wrong error handling
Message-ID: <axhssFaoyMTrr_5S@SMW015318>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
 <20261208-wip-ks-stmark2-dma-fix-v2-10-0256b3500e53@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-10-0256b3500e53@kernel-space.org>
X-ClientProxiedBy: PH8P221CA0043.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9333:EE_
X-MS-PublicTrafficType: Email
client-request-id: f5e6ab2b-c7d5-424d-b5c2-7953950950ad
request-id: 5d60719c-4121-4b19-2cfc-08df556c61d5
X-MS-Office365-Filtering-Correlation-Id: 5d60719c-4121-4b19-2cfc-08df556c61d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|366016|376014|19092799006|56012099006|10067099003|261022075727099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	X6ifBFLO6FFXzLu3PA7rPDaOLMxNkoCO5lmPEDLU2ZwL5Da827mKlJf9tDiUqvAbpIFbHOuK5HiMKvOto6EbRCXfKV6Z66ZzlgQnOiWAWV9VZgNXq/udPf9b156da5qnwCdZ4StOCZic4s2kpXxnswP54Z+cKXQuGIwCFDnJGhNFfG96Fdm9vpdpSdePCYze2QBYDgXABZaFO9znidjnTT+2xpQe4YMjUpByG0ue6qgQel1KqzGZhyI8k43fLWVZMULJxNXwY5kFaxs4wSMcAXSU3/iCnQ30+77Ghy2A4rxflIxaKOPZLS5t97hPKyQFB05uy3Rl/+0leUjq4AFHqav/vOrl3vMe5gtBlD2Z7oKMjIfnkeHJzrhhj6AbL4xEbSXq3QZsjY1rdPEzevS7iT0Kuz/0ERfy6xC5sKSyRqscNy32dxN7NMnfN1PmSV6j3eN5qIyzoeWIsRQKCF9jYQ3dpxiGaFjTa+ZKP3GsbkrAA14xOi7YaoGJ6/cDXlximb3Ae6BwnfzMPb4jIrG8tauAoc4iyHQpsv3/t1FMSzflRpBzyPBFHAljj8si1CmOL3E2RLl7pE/sUklJZEzST6GM9gi1QpmurHyCw5OWbnk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(366016)(376014)(19092799006)(56012099006)(10067099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O5RkrU3eiFt9//gStrl84f0ilzFeMtiBO9uqXc7AKsQ1CXJQky1r0aJaW6oa?=
 =?us-ascii?Q?e78ZmzoOkP3yRax90WZWgrY6U2lJaznaDxixdt0AoW16NHETKd/BvjpTMkcq?=
 =?us-ascii?Q?NE3r+6okA7lv2/XkF6Rq18A8n4BFVt1ukS8izBO8jxvqjNi6e8TwCnbDajBj?=
 =?us-ascii?Q?Q00YkXn9XRG3pPAAteRclEXzJYKnBcfq4B6iOQdlomHaA5eMsh8RNaTgUx3/?=
 =?us-ascii?Q?Hj1JxW7wQZFoBdycwiy9o9m6lGy0UU1eSuzGzlm9OMwJ2vmXpYdIAWTGzDbm?=
 =?us-ascii?Q?09TShTbWnz99VLipdWtWF3mxOZsOloInH0F7fAb3jOXsmAIBl0SEZy4MYkOi?=
 =?us-ascii?Q?53b5fro1GK8rmPZAQMa9VY6itp/ZsJWYxaKwZMVHTA28E1smY/Glw66QkRdz?=
 =?us-ascii?Q?aLubQmHkdD7LPZZNXQk47nojxRB/CsFgjJ3tVpbPdNjUGkpJ5XCbcOzSJeqt?=
 =?us-ascii?Q?OQOnAFlOo2RcaP7b4uKFMfgIyPVesJVE7LZk5wQP5mRKPueKddZuQpIgsEO3?=
 =?us-ascii?Q?kt0FtRGlVFkQCIf+7zLmFDoXUvhHm012QlcESDpFK1sn85cwPGRj7pcE+Fsd?=
 =?us-ascii?Q?GBGkiobzmVCb7x5LDtGdrJf7NgPIZ95ZEnN5h6FiHATRYY4A9LBAULTVhyO4?=
 =?us-ascii?Q?JvSnEmfql/VeVqR/SZFYIlPZ7kCXBysGSTTWavNVQdVi9HhZ53x2GvwPEDcv?=
 =?us-ascii?Q?HIQa6SnyvJ8RqiUF516zGn5s5v357ELiSZqt2l5282eSX6YqW6qrD0UkAzA/?=
 =?us-ascii?Q?eCkGF3NV+w2sWxZKNbcEk8T9dFg6yVkHYiJU02lpQsFmncHqpTkn7d9PEsfg?=
 =?us-ascii?Q?Fyem6imGNCMYwT7zjINPj/YJns82m2djkiUiKhjJo65jkqxMlbUkoALmCDrH?=
 =?us-ascii?Q?8mcyUC/kXC0VOREReXFTlKYdjxH0im+uM3Yc/zNelBep5hK+0XPO1haoWIV6?=
 =?us-ascii?Q?09HqcevoPliGxzjLvgg8HW/U3PHDL10ghs+wE3MgBaxjPYbytImFRdwEwUWo?=
 =?us-ascii?Q?ONFvCtZRewjMyzCvo+Z/eQPiUBAILOHtJBRHnNaAx+tM8UyJnRnRRa9UWt5t?=
 =?us-ascii?Q?5R9UoEBbLqZNatYTny00V+w5EGG6jWb6poo9wcTT9nA49KQnu2vtSc6Y7HvM?=
 =?us-ascii?Q?X/7z+4OJGlRKqoOC/0Hbu1dYCzE/ec9aL8L11buEkTAX9LOvDHdY+CtVik+9?=
 =?us-ascii?Q?Rj977v5uQQ6JX6nyLNs+Gl6JJzlStYdVjG9ELtfPLKmuBRZWhqNkPlqqVYHw?=
 =?us-ascii?Q?zLChttjuYy6Nwb9xl4FrnEcQ8O4Q6QX/I0oeSm7o0WHY3n8Utuej/UfmQf6C?=
 =?us-ascii?Q?Yjm5mWt8U4S7JF54H8CnyfzUcgKevt98pkiKvqgoqMdWyR59S5T4C9KsxY26?=
 =?us-ascii?Q?+qZbHMIydtYCHtHpmaCCn2+kzCwkFbaATqefjLPLvKs660JOWyyl4ZnDomuU?=
 =?us-ascii?Q?o5m6b5d6lr7dpn5WReaeQh85cR+iBxmsP0sx75vUo80fCQzLRfT3MJAgPtUC?=
 =?us-ascii?Q?Iy3zvUrRKmqhgBVUUzmAu01Dc+4EjyyZ516wCTNFM3BLDHS4UJdv7VFbp8+u?=
 =?us-ascii?Q?q56UHSL1sMXT63pk2xk84F+eZSO/6s2+LtHhHRQ+jzGrZdB3cxwIR0U1X4bd?=
 =?us-ascii?Q?64WDVGuf15KRr+zg2GGrh7kadRERd9A7UYzQF7lRhVc3jVU/Jlgqqs5qgzId?=
 =?us-ascii?Q?qu4puhDKnvHwXUWTG7ApL7MMYU2njUEnfrr4uHKLeigGG14AMz4WOInRVMY9?=
 =?us-ascii?Q?P60ZTw6ZfrQUjOiO3n7zuSuZbth7ywxQVnYHF7E9rONKgH4qahaq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d60719c-4121-4b19-2cfc-08df556c61d5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:46:49.8405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fPM8TpLGAnnfMCUbt0otZz3Hp9ZMLHiwpi38CiHnoc2ziiRaXrb2S8vNlzP7B7VWL9Hae2QlQwWybnou2/0Q0jSLmTa+lcmY4IIZKtpqzKcHlp4tu8ZxcDZujeZqNJMG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9333

On Tue, Dec 08, 2026 at 09:35:14PM +0100, Angelo Dureghello wrote:
> Fix wrong error handling on error interrupt.
>
> In the usual case of no errors in "errl" register, previous code was
> returning IRQ_NONE, skipping the check of the "errh" register.
>
> The fix simplifies the check with a single iteration over all 64 channels.
>
> Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
> Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/mcf-edma-main.c | 23 +++++++----------------
>  1 file changed, 7 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 82fadfe4552b..7465ca969441 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -42,29 +42,20 @@ static irqreturn_t mcf_edma_err_handler(int irq, void *dev_id)
>  {
>  	struct fsl_edma_engine *mcf_edma = dev_id;
>  	struct edma_regs *regs = &mcf_edma->regs;
> -	unsigned int err, ch;
> -
> -	err = ioread32be(regs->errl);
> -	if (!err)
> -		return IRQ_NONE;
> -
> -	for (ch = 0; ch < (EDMA_CHANNELS / 2); ch++) {
> -		if (err & BIT(ch)) {
> -			fsl_edma_disable_request(&mcf_edma->chans[ch]);
> -			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
> -			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
> -		}
> -	}
> +	unsigned int ch;
> +	u64 err;
>
>  	err = ioread32be(regs->errh);
> +	err <<= 32;
> +	err |= ioread32be(regs->errl);
>  	if (!err)
>  		return IRQ_NONE;
>
> -	for (ch = (EDMA_CHANNELS / 2); ch < EDMA_CHANNELS; ch++) {
> -		if (err & (BIT(ch - (EDMA_CHANNELS / 2)))) {
> +	for (ch = 0; ch < EDMA_CHANNELS; ch++) {
> +		if (err & BIT_U64(ch)) {
>  			fsl_edma_disable_request(&mcf_edma->chans[ch]);
>  			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
> -			mcf_edma->chans[ch].status = DMA_ERROR;
> +			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
>  		}
>  	}
>
>
> --
> 2.56.1
>
