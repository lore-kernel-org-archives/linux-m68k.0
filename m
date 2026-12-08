Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762643;
	b=KU1SHtKl91wxqkt8Ha55tBT7NrheCrf7cRJng+6Hnl4XhugpkMzrGnfG8Abt6lpCCC0u
	 wlMrq70BuicFKpVXF5PP0I21mzp2TGTYHKCCPltV4Hu0sWxalONFU7H8GVJQc1Inje0t9
	 2i4oA9Qrj3vQ9nSMHNw8EvpQc5/NNt9h8O2bxIKOjBOG5LxGJxJVydYa/c8hUrYr7gD0o
	 yMzH+n3oQab8+lLIPBGUkbfCIjXyRU7wp8+SuY6Q/Y3JETVg/lCK5F/Y3G4PKdqrfe/zu
	 yAABaVO/cl++xsLEUmfBKtif2KUoG1hRKfa0Eqrf1nJSvvks48D3uLOKxeFK61gy8kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762643;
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
	bh=s1h418qnoYWbGcWgcl8YHsK2YQ8S3vtZieekx4FOXj0=;
	b=EQvWeFpGze6eIsg5BHZsh3+REsWpsouryrbYXOm74lLciJywB0z2vIt0oi+ALa8lpt8m
	 IHBpY6juzTzsX8ryM9DixnJCErNiNXOutB81KjYtMBDfR2tnmFSp21js7GXqjEhniON9d
	 /QGTRuMlZ1AFxyH82inUc3765BAXaXLn5hHYs/tQsorrlyKKDZDsOPFi7WPG6yiwaLROD
	 Xc+8Sgt3we8Q+9qQWDIficbM+leAta+xQ8PJS8sZXYNDTRAfQeCfHTxv0lO8UVBvl8TrD
	 +0JiHKfyNZZzmNFtpr82KkDpCWkLiXgaEOyOSC0VSVEVgPq/MzvsWj/6+Do/E6a1uYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMEbNJdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.43
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013043.outbound.protection.outlook.com [40.107.159.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA0D606A330
	for <linux-m68k@lists.linux-m68k.org>; Tue,  8 Dec 2026 20:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMEbNJdH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uOaKk9afrW+QcVc/1hF9Q0MLYsq7vIvD7PxxRPebRpck4DqPlyPa325DFNC4b/FAvo7tEdchAKbrle/asruBx2CCMCANG1K+o/eGpPuiQW6AJjSKGa/6k6N6cTIL4PSeihCpYYAzeaDlUnXOpYQqX9AxDJESJcwgABuTH30XEwQDBprgdJROPzvDbMo2XS8orMY7EZiXnmboMIGVEwnvfNOO6hT/cfSkEvG7hZeaESC1zklEtNnVn04zIgbCU3MyPt+4lXtaf2K1S+1oISizGG6d00unxY5AbNrfkmTw3QKcEO9OPtfXRr7y+ARlkTFeNAiI15T4noWvCScGCH3zVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s1h418qnoYWbGcWgcl8YHsK2YQ8S3vtZieekx4FOXj0=;
 b=Uu7Ft9QzVW53kbvXx27csgMaFcMuWld5rtaP1NsK1j6imR+u9mzawAl7er8RJhuKUXWwqhgCtRDsuxjYsc8xqd4shwAS6XuBdgTRQ/ont1ANolfxIpIDk7QHWHLOwNKlvFBBMcuro/ax4flKot6kMdyyL4tQasfV/K+NN5ZifEXsuHfqMnlYwdaE/BR3L1wG5PZ1sZ241igE1zXJnHSGUu3N2+juR7TRQskCf2Ma8EtI7Um/8KFmV6OnufRWCvIXcC/kHTFo4mLvt5NrurxuI4XkJGDbPh+bsc5NayYJcMmkdj0yYryGlIpFQWKhlrDO4vhBn4576rGsOrbiuLZ6JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s1h418qnoYWbGcWgcl8YHsK2YQ8S3vtZieekx4FOXj0=;
 b=lMEbNJdHexZYax5BA6FI1hw/umF19HrKg4THvxQPv0vf8155oMkpkHfDTe8sxBmCJLxuGLp0wgk468t1EPm7qMMn5v+ErUsgttQ6XOcyIPyR9qL5/pv7D2yOIGoDg093iFJV76pVaE//Nou2HsIZrlmeWeZqOOriPSOvnG7/otAmHmH6P8h04+0eDkHEv3rwI6oE75B+lXMEmBq1RhGvWeP9PGsPPDD7YCSzdvK3QCOxvDAvGC2de7zn3psXcwm/rtTyGRPFObUm7rcMsdhdTon/fYYvaW6UqcrPmiYqtvKlZeN3BUS14THo42LGhztyy1UhUnxLBtyRESjX6tJXkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7208.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:43:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:43:58 +0000
Date: Tue, 8 Dec 2026 14:43:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
	dmaengine@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2 07/11] dmaengine: mcf-edma: add platform device
 id_table
Message-ID: <axhsBS9RJHAJU4zm@SMW015318>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
 <20261208-wip-ks-stmark2-dma-fix-v2-7-0256b3500e53@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-7-0256b3500e53@kernel-space.org>
X-ClientProxiedBy: PH2PEPF0000385A.namprd17.prod.outlook.com
 (2603:10b6:518:1::7c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7208:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7864a10f-77ef-4629-9429-2c2a9cabbe05
request-id: 587357c0-f06a-415a-2be0-08df556bfbcb
X-MS-Office365-Filtering-Correlation-Id: 587357c0-f06a-415a-2be0-08df556bfbcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	tQJWQxzbbzQm1cc/DK8E1oCU+B81QTMB/sVYVwr8H7jTKmIi1CigC3WDMmEsSA9QM9Mux5sruHroLeEKGPxcKS/zOHI/UtoqrynTkBH/NHDXojQ0uQrwwX2Togf7pSnJkMgAKqWVoUKMSOpiWOuQlckZXm12Grp8rDb1Fc+rLod5Rxa4NiHs8WsMUC4fOxrsMHiVuqGoVg09snBr/SxiLB6nIUwzc2HhOkwMrHzFCyXspnoweClzK+htQ+Y2b4HM9URt5s45UeVIx35CVfxpehGbRSIckUopIJEyvMZ0YTKYdhcu1WqFt2OyT05YVPlT4ZUmrzMvZcaRMVZ2bv1qHR8HrmGMCR2Nl15gujri2lgedWnipaVXHYWalcx3AffuYcql7AVuwtDypdsYAXezBetpqbkBZ4nUzEeynWb0l7VAyNaIH6JbkYmNpeyRkk7QVXXf923uzniwYkJgR8qlaLC5f70VoS8sdfveT5uroc7Jjc7H3fSgJLRcOaHyqyZJt8eCH0kpDzKHUJIzwdytTepV+yWyRvjbQJLLFUtTtYWK82JjSJH7fU4q3xcsG6iYBmKDMZ2ku9DPb31D6SXWdCoz3P5+P35RypmPZuHTMymOzHEMaI0QOaE6n5pfcLyGaV67TUAbJKDLhcMqein6gCJqRFpw3h3gWmyX4R8GQ6s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o7Q73eowNUqnLpmMlavIVrOZpVj+i/tJDTGpgbL0S/Xw95hzwgrwCSQvmCIE?=
 =?us-ascii?Q?gWSS+IvlwdrarSY5KuLf6LxaveXtBvlpX5dC8n29/E26o952wmpBfdZA7B+A?=
 =?us-ascii?Q?yxDSPXIazXhN8jfBNwHwHl4w0sTJjZcOOLwAyCa/PLk4HHlXoXM6CMjrFSRY?=
 =?us-ascii?Q?SShcUmZW4n0spZXkq2yZa+Gs5fk5MFDCAtXGX4x31WM9b1SXOY0xXtaWUS9l?=
 =?us-ascii?Q?iOnrN/bpx21B+kXMsDY+3a9P/gZPQaCtKrMgyCTO+35WbMrniPFbUOXGIjMI?=
 =?us-ascii?Q?yoD9eyE3cDSwGXH9FEgGx8+Iy5gAIT4ihUM2wwvj7rzB2WuTINanVeIjzb/l?=
 =?us-ascii?Q?4h0PeVSv0SEJPC7XhZnzpa8gSRqv6PBGIF/XpWb3c2MI4EZlEDMgBpFmE3Vi?=
 =?us-ascii?Q?bnfYu6Lwydrz2A7/KZI/s5GpzNnOUbfjbzjdYbURg9gqEMtDrlhqz0wz1+6y?=
 =?us-ascii?Q?VkwWgtStxkOWjL7B6U/F50BwyXg7dyVtL8IKUCXaC2/fvX6XjbrINnbKB+X0?=
 =?us-ascii?Q?mHBesAogySsQ32mVZB0ikZIKjJRVpCwazohI4uJUMBpDTbbG/c7iYJxINSFh?=
 =?us-ascii?Q?X9uh85iqmP3PYLJ47ykW/hDJ+n93zh9wxsWqxYlx2KdrLY1nlKYuTbTK8SOI?=
 =?us-ascii?Q?shJ9MdlFoc9mmIiy9woGPFUDdyox1TcH9UajLfNfD6yOo8KHTOhBnzTHIu3P?=
 =?us-ascii?Q?rwFwU3dkoQwic4gOcwmqg6yUcVFEeJvf+FmYmPqxDEG7KQaXpGSaO/xFzFjr?=
 =?us-ascii?Q?TRRpCC8Ak/jJB+nUQXqVAmHYURFOOqC/P+ORwb3mf/W0fxZH+elxkbBYn6QO?=
 =?us-ascii?Q?51/ycxxQmMSluQRVyxirTpLisdwd+P6o+/sSumgpzJkNc7RwNkLUmvY1zZkD?=
 =?us-ascii?Q?gCy0U0J4+dJ4kggQf7JkbjSpiaGObWcRS/BoERsfFHlxA+VMk3xcipZpwtGW?=
 =?us-ascii?Q?AEH14vZeyCs6FMfA6jVNAb5zlQ7lqsbUyCGGSIdhsBrQbSQx0ORXFb2r1KeY?=
 =?us-ascii?Q?jzbnrYMsdMVL3kRzvzhTFxuJSdQO1rnS7I5SRd7DHCuh8tbf7JmR8xc6NXhV?=
 =?us-ascii?Q?zrVNKltYuLfQz4yPfkXhEINzDyKN1e6I6EOjVOhKiYHhKGegMu/giTLIXAPi?=
 =?us-ascii?Q?tDZ5TLi7FGoa1+Mt0iYrKyoyJisLVKw25bDLNOuSComzWN2oK07i2WE/R6Bw?=
 =?us-ascii?Q?iJcg7+WMvWGeXmTnHJ5uwZ2uSN3Ls8mrd5v73ieG10O1Y/rFgMz0xOiH6XAP?=
 =?us-ascii?Q?xSKsARyYhocIKqnu0U4iWR5390DVNoiS4G04Lp2C7dHdjlSgqg2xf0wP8vf4?=
 =?us-ascii?Q?KNZaS683bmTnOk0AUN45GbTv/TIE9sNWDGW5vHgi497RraU0iOwhXbB/i7L8?=
 =?us-ascii?Q?dLTYFeC1C2FLO9fLwmV7ywIZhG4Pkpk3UL7INOHa4VazNiRqtzU/sgH3livP?=
 =?us-ascii?Q?Q8nJCPMBFcd524ixD/8gUo6fzejaPTIpb3pWZC9voK/ofrWqh5i104+kLIWg?=
 =?us-ascii?Q?Z3SalgbSc3uLoO9F87j1t+KjwLxWJAAggFTfsWA2RmOKe7e6zwbNJKNIqZDr?=
 =?us-ascii?Q?ggoFq8EXR9s09PO22d9XQykZ6+7tKUzKIA5O/MANlFGNZzDW5+fX8TOhGT4f?=
 =?us-ascii?Q?P1pJQeDlw8oO7SXJV8QlKZ/9ZeAnAFz5YvWmevfg3iepGVnwB9I373OAFHkM?=
 =?us-ascii?Q?cnEKySEcXrT2vaSLokWffDNlB7IE14kJp4E4LQCAD3w+ARsA9mZ7aAxp1VV5?=
 =?us-ascii?Q?E22rL5hgzA8wXzpsYSJqjmRslxc05/DuaT3sMa4KblmyFoPIUvAe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 587357c0-f06a-415a-2be0-08df556bfbcb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:43:58.6255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 29V7885bVw5KMWPKEp3XehpgPyN4XQAlRIvx/oA1+oEhtUlOovOKXGHjxc/nn7RLU2vQUQD2CWFjofyY2qESDM+lagc2M/HIJ+pBBjvI0AynGsTWcZEWb7sPQAB2NYvH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7208

On Tue, Dec 08, 2026 at 09:35:11PM +0100, Angelo Dureghello wrote:
> Add platform device id_table to match arch device name.
>
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/mcf-edma-main.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 4efd1a27d371..b5844a8d765c 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -261,12 +261,19 @@ static void mcf_edma_remove(struct platform_device *pdev)
>  	dma_async_device_unregister(&mcf_edma->dma_dev);
>  }
>
> +static const struct platform_device_id mcf_edma_ids[] = {
> +	{ .name = "mcfedma" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, mcf_edma_ids);
> +
>  static struct platform_driver mcf_edma_driver = {
>  	.driver		= {
>  		.name	= "mcf-edma",
>  	},
>  	.probe		= mcf_edma_probe,
>  	.remove		= mcf_edma_remove,
> +	.id_table	= mcf_edma_ids,
>  };
>
>  bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)
>
> --
> 2.56.1
>
