Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231159;
	b=solMVqdw2K/PtDrxcK6bgg/taEdj6P2xlq6bf3SCPSsXKNMBlb5XpvGwvVKHyIhGEOp7
	 wjraVvROvfdV8euLolOhYSCTdx5ZGmJEblj945mSwZLPmrqUIFbR+PRrqO0Cs4ASdtpD5
	 bAcBDyBeYfXVF8WSvM7OnPfL/i/693/igeA8RAbpCr1PFGEJnCIBZCvKAjM0+O58NFAK4
	 +9LUNdWOkMxnujYOUnOhO4MypBz+OUwCNDtg3LATvGQxkZ2D/kDQVATV8p5QcZ++GepAU
	 MI7QoMY16fSrQmJbh23dwMSyWUEIVXX8kVwJNeFKbfobuNliPd/GoL3Jse5UXM7JVYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231159;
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
	bh=HwFFyZbQmUbyPEIc7YZhZvMpSuFnHHh89QGhiyKLHO0=;
	b=h68k3mh6cfAs1b2cCibfbxDYcXo1rRid3e6cs97hoT0k3VFTxpyfzuVM4CEDIkqorR07
	 8yW29PJB6e2ooDmpt/cbUi8lPvQ7TrswTXG+JctrtgWbGPsQDPZFshYH6TJIBtSME6Fbs
	 nojUx3YSL3T6y8oV9bGYOlh0WBRkYMaB7rSdN6PxAo5mmrsXAOBPOKE6c/wlZkEAL6uni
	 7V6S9GiUbKHW5XjQmOPA+R5B6STkoiqmXYuhgUbOEAVQpi96VtG0pMKKtuDxDQq+4egp1
	 sD+a9kEASWmAMV9tVP0Pf5w9H0S1DmA/yUeqs+/uXLiedjVPpL7hpsM3XFVNlM4iRGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fUaqS7wq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013060.outbound.protection.outlook.com [40.107.159.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393A7606A31A
	for <linux-m68k@lists.linux-m68k.org>; Wed,  2 Dec 2026 17:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fUaqS7wq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f40t2iQIQMjmiuVdC7kYvDt9aNMX1dUfG32Gfa7ZuJj35xPspCt1oLOAAxyrjq0XSIq903j3zU7mRUonP5JLZbapxm3Qhlois36NMnTjNKXs8/ganJRcIolCg/zGmTjvxuB6opiY7aO7iw+eR6ZDawzHn7VjhjWDyExJsKqqxY3CZIcuuSfzI3Z7qs7dio9MbxdO1HUG3JcNWR86bUCdz6CoKG6D+tt4uXRYeRbKSIARTpPSk7XnMyB0AbullgwYvQQjfWNOy+cJW2Vq5yhrSlbrWKldBGao0C6fDTbp10AJmv4tZwI8GffKH8o+utDtyeDYoA7kA1SGObKWcyS2vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HwFFyZbQmUbyPEIc7YZhZvMpSuFnHHh89QGhiyKLHO0=;
 b=gRVWX9E8QsbuCunoZiRFZmm4jyBuXjfaEqxxkL6yLLlKkjUB5h137IVGZ1Oy2j9bXLLUu0nC7RwdCTooBJWy6Z+wEMoBn1xUgg+9SyIWxhUWvxp5bXHgfBBYI6CHzViupJZIr4w/MLHwhPtBKgW2c+mOyL3gpLo9cMHrBAlgsPtfAwu5e6nWbsEnKoMc8y+wQwwdkwZbmzcxH1I5jr2mcFSRMKeQZk9O+PQPg/jpq+uzaPw9tViB4irtGh/7VMorxu0L5TJCFE289llh+7HiktfsEKKhxYsV4DexmvXmLrjfF0S7ebp66R+5+vAPBlszQBL0jZldfpvuhJzlyTgCWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HwFFyZbQmUbyPEIc7YZhZvMpSuFnHHh89QGhiyKLHO0=;
 b=fUaqS7wqOu0P4daVfmwsIBbJLMhVCT/SbSc9xKI1x+bZX5sTah86CuNI7yuPwjRRVCfuOwL+nbI+nhqIswVn0q/8WNe+Fmhsw+q4P1sX8vKHq0pB+TW2KiBBa/XvC0KCiCTLbOkKcpLnsmdm+wtnBayPD+NwRnrnHKdlqQsVzvj+Gyis4wKP/4Y71E4R6tT0sE1EzRaVJct/UNn4STJJG9frpEd4qjbjTxR5dvtnN6tvHkofpUZNVy7j69mFhL2NXfpzhyIGjW73aywTj5m/Nvq2FrU1jV0FlC/A5HWykLFOVrq3AZaL9DD236rw/pFgct13oYqRHtGmjVdQTu1pTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB944964.eurprd04.prod.outlook.com (2603:10a6:150:40b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:05:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:52 +0000
Date: Wed, 2 Dec 2026 11:05:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>,
	Frank Li <Frank.Li@nxp.com>, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 10/10] dmaengine: fsl-edma: fix missing big-endian swap
Message-ID: <axBP5xVpMhtPV3Ce@SMW015318>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
 <20261201-wip-ks-stmark2-dma-fix-v1-10-99748ff19937@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-10-99748ff19937@kernel-space.org>
X-ClientProxiedBy: PH8P222CA0015.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB944964:EE_
X-MS-Office365-Filtering-Correlation-Id: 4eb38d26-4eb2-4d8b-74f6-08df50968549
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261026121527099003|261102123227099003|261026140227099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	L4Cj/lT4diK2tZJ9RPj4nPmIjwp0QF+Gwg9I932WeNefMkEvWvvIn4jpQOs2FH+roV7ZgxAyP9/KBgkTMa7ECoiWnnFbmdny6v/PWBMKZZ3r8thUx3pFc0sAjQC6+GiS2dH9H6Y1qSQoWWAA9jy6jphAsuc/3ZkFio1V1XTzQ90+exLDFhRC5e7hze7nvYTlXTnX2Q06KzquAoswS9kaHlsSIUtFIiGMIAmnH+SNDeyRKVMcV+x+Yn88jBROWyEluM7EjN31wXSDpOxCJPayRjCD15ThCo5XZenEvqUFUDegyWl7Itp1FTxTbdg2x1+MwpDdyMBC1fej4D1g0Ha+OkXs+zDAmcHc8vyMiLKFX3waNsjka4sBpAofw853F6YR69YNe9GvtkOdj5d9nW+9aH7vhV8r4qUt4ZssbdP6KsuqNnkBJke1yAaYoPCWQdtD7oKHph/qrxpO4J56J0LxGugKkueurwJ8op0IvV9iG0DUKN5MicEYuIOVBtoIntOvWjdTmSiFYqrD/LO/OXCuDuLcPeR8B25Tnuq1eLorGrPfUpCndZE6gHpA56FBobah+m8GBCy1mOHP5Nx3OpPTgglWNcZeH88RhXz8hUHzFNx3DhhU8nfZelapkJNn4MDY1QlJ/oPWcPtl/YyOh20z6EYR/0ecFEqDj/+AVAoOGcA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261026140227099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?evg9y21ZTZli/h3wUNBKPK0Cm1ZDMTeetLUS3arBDzyuWFgnMstGrwbypRVX?=
 =?us-ascii?Q?mIZYlhseTCSPtkQwOTIjoHUzzP9SOFHeEwJU+Hu84JCV0jqF72ZRHi3d1sSX?=
 =?us-ascii?Q?TrMcHnhWDBE77X4SC3PsCWD9JTmUYGUs6PNo5YotBmCTVh5VbNOjOEfRFUC7?=
 =?us-ascii?Q?+iAcsad7i6wud0bYWTIda4WYY4vAwQkGgfc7WyAL+O1uPO0V7vRQjxRyQcWJ?=
 =?us-ascii?Q?t5AfT0OfsSaevzd4KwgVUNZIRaHPeOfhT4UirTHufHNAzQr0JwcVPgqJ5ICV?=
 =?us-ascii?Q?P+wWd7BDgnl7M1IJy1a3f/InfmZyTCyLktOUqKIMmQ9Gw7nz0dkxPlVdZ1Gx?=
 =?us-ascii?Q?qWrtjp8yeAeJWWmeb41WpeUwBJhTJmGoEeiXy5XdpIiPvcQMDMHCZq6E2L77?=
 =?us-ascii?Q?5nqKnszrxOVISrUPVOtYcVAXLG5yBgqMIZnpgAwzl+DduyiBGFTZaGgup92f?=
 =?us-ascii?Q?sVbvQdFVZSEhGHJiR5fm0V7tkxO0VBLH125IUm2wCePU6LhjmScnJ84lav4o?=
 =?us-ascii?Q?VbAeF4S2R8VxDi5vgzE7fOwuoO2hRyxXpdg3lUqPFHL+BakN7yLIx+POrH2I?=
 =?us-ascii?Q?LCwL1HMj+xx/b6L7CIuZKDUwI9vBH9VvATXvXVlO4J6O9jgWlGDTz3I+UTcJ?=
 =?us-ascii?Q?neXrC+UC64PdmVMrR97aLIWOkPAPzEy2QHPK2/FAf3O6Nygt9VOfN3aU45hu?=
 =?us-ascii?Q?/uUjAIZEn6h/Oupz0Pz/+IilMP6GfOH0rRmDN+pECr9U9todo8VLDkofCHlu?=
 =?us-ascii?Q?DSALpg5hEM4TLw1BJ+/CYJ30B30EKSr9HoVa6wsegmEinN8ZrPIvLcfZhTWd?=
 =?us-ascii?Q?gUmdr6cQnpVLmG0XB1QwxT/EBqtoX92qXk0eIX8FpREr9QXxoBy/bmiLyxpa?=
 =?us-ascii?Q?jnjZNn7z1jaLYB0trqjuIW/5IoFZk9h6du0yINKbbYvvNXD5HRzU9clq9DUp?=
 =?us-ascii?Q?smj5khjanHdr7xJsjHpZQt8y+59LepwJxdEzV13Q9RGgqoN9DT/2wYFQ+4Ky?=
 =?us-ascii?Q?pO6qF+PZvFJqtPnQn94W2+L8JdIgHXwRio5k+HEjJ8b3R7Xt17XBnNpsJi8r?=
 =?us-ascii?Q?Hj3dvUlTXVWHADDX1ZEonL+9wlDm/dOsDDYHHWL7sPUBXda4Pdg3y2y1Mip3?=
 =?us-ascii?Q?ul8GVm80Zz0MmC72EVJHWZvtz21LChLrtJF7a3WcnDl8UTvHDJ6yqIfsNzuQ?=
 =?us-ascii?Q?LcXHG7IIcFGlIkBfHJRJKjWT7VJSfKeDEbNpkstnKP/SRyOuAfDTjORBTtPo?=
 =?us-ascii?Q?OXwPUQ/XSEO1DEOLdureGYmDt6heRhNgMgLpn8BW0kk0wzC3hgwp10Z9RY01?=
 =?us-ascii?Q?RfFtjGgRl1yLeUtvlEerIcadc8ANeYS43r/H2AhFy4unC9zI7xvThJL14SPF?=
 =?us-ascii?Q?IfpnRDgJ1xX0ircGO/JvhiydjwP/SpzZ/hq2iXae6nebWDI6AVOjc3rksklL?=
 =?us-ascii?Q?ucDqqS6vYiAWzpzifPHzz1eLm1vAy5wdeMzb1l1/zkVBexzqHViQatvDHHDE?=
 =?us-ascii?Q?Ve6P3kJLGy5dJ1so1+6mjx27sV9vaHB3lvRAuiuiacXF5sMto7RpmnxyIA2D?=
 =?us-ascii?Q?RONiVdfJTDxAXn42ricYqp05ylpsb861qqbrOn6kW/TBE2no+JhNMlBossEB?=
 =?us-ascii?Q?f3HGXlrBAg2olEX97sIcR6kPxrXdf9TqaMxdW/4YOVN0Qeb4Tb5jaHWKcrBm?=
 =?us-ascii?Q?yS9JuwcMfCFrUsfPjpZ1f4PdSnafwpzZzXLVkq7677Tyo2+7KpTZpPo9xQ2w?=
 =?us-ascii?Q?Q50qnlEaIU1DfyCwgSfGcd/XADdMfCFyEDR9/djoe4P7fYqOZ2xo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eb38d26-4eb2-4d8b-74f6-08df50968549
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:52.3450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pQv/tJheD1Nr37HKmrE2F6fApoI892BfN/r5gL2chywp2YgKuLabdZHCUhe8F5ho0iIBP6AD6lDbn7vLZ9N+5AOtb6YsPZoc9D8G5DrYECEjpUmLGv9aI7JcrC85LCgP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB944964

On Tue, Dec 01, 2026 at 11:40:21PM +0100, Angelo Dureghello wrote:
> [You don't often get email from angelo@kernel-space.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Fix missing little-endian to big-endian byte swap for BE CPUs as ColdFire.
>
> Writing CPU iomem hw registers for native BE CPU must happen with bytes
> already ordered as big-endian.
>
> Fixes: 3f2282931f00 ("dmaengine: fsl-edma: use _Generic to handle difference type")
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/fsl-edma-common.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
> index cbb077e98f55..7e82b0aabc6d 100644
> --- a/drivers/dma/fsl-edma-common.h
> +++ b/drivers/dma/fsl-edma-common.h
> @@ -296,9 +296,9 @@ _Generic(((_tcd)->__name),                                          \
>
>  #define edma_write_tcdreg_c(chan, _tcd, _val, __name)                                  \
>  _Generic((_tcd->__name),                                                               \
> -       __iomem __le64 : edma_writeq(chan->edma, (u64 __force)(_val), &_tcd->__name),   \
> -       __iomem __le32 : edma_writel(chan->edma, (u32 __force)(_val), &_tcd->__name),   \
> -       __iomem __le16 : edma_writew(chan->edma, (u16 __force)(_val), &_tcd->__name),   \
> +       __iomem __le64 : edma_writeq(chan->edma, le64_to_cpu(_val), &_tcd->__name),     \
> +       __iomem __le32 : edma_writel(chan->edma, le32_to_cpu(_val), &_tcd->__name),     \
> +       __iomem __le16 : edma_writew(chan->edma, le16_to_cpu(_val), &_tcd->__name),     \
>         __iomem u8 : edma_writeb(chan->edma, _val, &_tcd->__name)                       \
>         )
>
>
> --
> 2.56.1
>
