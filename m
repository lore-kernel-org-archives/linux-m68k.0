Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782389;
	b=Mhm2W4j6/RA1qeYe4wVXXOsqnuesO9kM6Xn3us/+5R8RDkni+e1Hd1mD2HOATdp+4XP0
	 khdrULqs3iYr7iyP9TnFPRQmQfUNYUVNKpFTxF83BWeWfrKhT0oa3L7GAoqSVEcT9lLUu
	 yxHYJKyH6S7rrC9ZXnfdlve3jxmGhvDlVHVcMT7L+Vo05f6Pdi9sHkeSS62QrUfntclMm
	 e3y4zQ8YeaqwwTgZVAoIxsxNa8UKJtOwW5iGIfXZjCy8QOoZyEuYrpvJUfW96IRItb1jV
	 nqPrm9tqYKJQX58gIQdL+i9jxQE8BXgW36l8yA63pHmf7Q85Wcvpd/kipGmSyTzmT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782389;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dXF5JkBuEIG4/YnIui4EnpwRzFXijlbiHsFAHbEyYDg=;
	b=eCra4L9JlCLSd2lwq8zfimhaqjwFhvD6ZbU93BcU+cydfVY2DrMo9TmtPEbDgetJQ9kJ
	 ExyLMWWv9dtiYDaSx9RLEUZHUL7PMEQZqYRzM95alSRUQwDgUH4LjoKtk5lSafy9+kxMm
	 kFMg6Az3cvMyvo8O29pjbiXa+rF5GN7ZeZ9mt5qx3NJUHldDZSNeS8C544SbG0jBO25T2
	 Ohf8tYDe+flSr0/KVcD/qP8vPHDEZ0mckI3NHJIbBVe5I/aaQhbCkJlWpavNXxWrAI/eY
	 2aAKNx+XcL9klarrW/pg02hErBtFbxLnDmJX1AocEXBRsRVqV1rbjQ6VLejOrLseLiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=kernel.org;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C3A606A688
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 05:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C3A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 395C0406B3;
	Fri,  1 Jan 2027 05:46:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15EBC1F000C4;
	Fri,  1 Jan 2027 05:46:25 +0000 (UTC)
Message-ID: <9479ee04-9c5e-4e2e-aebd-94c6f9907517@linux-m68k.org>
Date: Fri, 1 Jan 2027 15:46:23 +1000
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/11] m68k: mcf54415: fix ColdFire edma-related issues
To: Angelo Dureghello <angelo@kernel-space.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 dmaengine@vger.kernel.org, imx@lists.linux.dev,
 Sashiko AI Review <sashiko-bot@kernel.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Angelo,

On 9/12/26 06:35, Angelo Dureghello wrote:
> Fix a group of Freescale ColdFire edma-related issues.
> 
> This patchset has been driven from the following error:
> 
> [ 5.520000] fsl-dspi fsl-dspi.0: DMA tx timeout
> [ 5.520000] fsl-dspi fsl-dspi.0: DMA transfer failed
> 
> A sequence of issues was causing it:
> - ColdFire mcf54415 dma support has been disabled since couldn't work
>   properly, due to the default ACR registers setup to have a fully
>   cacheable (non-coherent) DDR memory,
> - as a consequence, fsl-dspi and other drivers using mcf-edma driver are
>   not working anymore (error above, and other similar),
> - additionally, some other issues preventing edma driver to work has
>   been fixed (some reported by Sashiko, except for the last patch of the
>   serie).
>  
> Together, some minor adjustments in the architecture (m68k) area has been
> done for the proper "edma fix" purpose. 
> 
> Important note:
> this patchset has been developed over (and depends from) the patch:
> Greg Ungerer <gerg@linux-m68k.org>
> m68k: coldfire: fix non-standard readX()/writeX() functions
> 
> Link: https://lore.kernel.org/all/20260907134037.1855408-4-gerg@linux-m68k.org/
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> 
> ---
> Changes in v2:
> - Split clock enable and id_table setup in 2 commits (now 7 and 8/11).
> - Improve commit description in patch 10/11.
> - Link to v1: https://patch.msgid.link/20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org

The ColdFire architecture parts (patches 1 through 6) look good to me,
I see no issues. I am happy to apply those to m68knommu/for-next when
this merge window closes.

I am not so sure what route the dma specific changes take though.

Regards
Greg


> ---
> Angelo Dureghello (11):
>       m68k: add DMA global pool config
>       m68k: add DMA global pool setup
>       m68k: mcf54415: add defines for DMA global pool
>       m68k: mcf54415: add DMA global pool initialization
>       m68K: mcf54415: rename mcf edma clock name
>       m68k: mcf54415: align device name with clock name
>       dmaengine: mcf-edma: add platform device id_table
>       dmaengine: mcf-edma: enable module clock
>       dmaengine: mcf-edma: fix wrong BIT() usage on u64
>       dmaengine: mcf-edma: fix wrong error handling
>       dmaengine: fsl-edma: fix missing big-endian swap
> 
>  arch/m68k/Kconfig.cpu            | 14 ++++++++++++++
>  arch/m68k/coldfire/Makefile      |  2 ++
>  arch/m68k/coldfire/device.c      |  2 +-
>  arch/m68k/coldfire/dma.c         | 30 ++++++++++++++++++++++++++++++
>  arch/m68k/coldfire/head.S        |  5 +++++
>  arch/m68k/coldfire/m5441x.c      | 11 +++++++++--
>  arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
>  arch/m68k/mm/kmap.c              |  5 +++++
>  drivers/dma/fsl-edma-common.h    |  6 +++---
>  drivers/dma/mcf-edma-main.c      | 39 ++++++++++++++++++++++-----------------
>  10 files changed, 108 insertions(+), 27 deletions(-)
> ---
> base-commit: 36d2d9084e75ecb2a4412766151856fab7a7686d
> change-id: 20261201-wip-ks-stmark2-dma-fix-24a5931bf6d2
> 
> Best regards,
> --  
> Angelo Dureghello <angelo@kernel-space.org>
> 

