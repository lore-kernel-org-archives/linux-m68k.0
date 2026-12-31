Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755013;
	b=xP2Nf9z4eYd6p3+YfWT9BVH3HPBUC57jh3LJ8P640/d8rhxW45kGxfGjiKa6Cr9hZcci
	 5NjcR5fgB2C3zxRBshqrRJH0lepDpkXgIQ1yGN5kRIOLUcx/O4CWaj6yNdmSSyyVcj/1P
	 C27lcAUtDTFcw/VKX7STzBiV/fvrSo0crcVb7yGNuOszTK2SNLmOTVbJENdW7uRGdG03d
	 DwhDqfWUYI2sahJlKDlTtUFuSM7bhHD5qg0Efcs+CspYTkGLuoMYE3ptEm62iHeJdLfxG
	 65sTAXkEsQVZYzmDknqt3P2pr67uWSJmOi8AjVSp/46yvZrSnUbBw2x/JewmlLJxPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755013;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=NOIkzLcC6RsXK2TE63IuAFHObrf/9hxBXoyGpBtCmnU=;
	b=a8TsFEEJkMGnsGtzgW5jmkA8zQzEwu79AhlHDdqfwrL0kav9+fRXFedFQyrYAFi/yEdv
	 axF4lfreRZgjV7WhPr9vj8PzEtBxDpMTWVM8aqaev4qXs5sfXVnRd6sN8Flte7gm25QH0
	 Or9r5OJJgTvE+BzXnvCGAHy/8fnE9jjeDQtpO83aIWYY+dtfWgiQeGGbh79cImAIvhncW
	 ZStU40aM1CEjYe89jrXZSYI75Yoif+rDOi18CoGp2h/92Em7ge2v4pFfzirQGuzB88mat
	 KyYf+GFzx8ugujZ8TjTu3zQn5k2Ijs3pfJgkd3n/3pkh0WEUFkAoN9aW1IzypNIeG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hn2U+Cis;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28609606A683
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 22:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28609606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hn2U+Cis
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 4B0FDEC0184;
	Thu, 31 Dec 2026 17:10:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 31 Dec 2026 17:10:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798755007; x=1798841407; bh=NOIkzLcC6RsXK2TE63IuAFHObrf/9hxBXoy
	GpBtCmnU=; b=Hn2U+CisR93w21Msssvx+XrlBdgaSlknF50qqb3m+W3mHmH176F
	3/bG5quAHf8G7VOU8Hs/dzi6l83Q1cldw2mkJN/KFb8j2tQEODcfRBXZ2Lo3S+WM
	HkzdIjCqafLY5SRTapJLAG1as7UN8UQMETXg+jHuEWKjn/iuVdAEoQdT4OM+Nh0a
	QEUUAXhEE02/50Sw1TMjwunaquG1R0/w0Xm1SYfCk00XglimN9gb4Xk/YAPryCZP
	ye1lI1ldCLYpaz6YPlmRhIs5r91yN3Dhh3oSNw8wfQzQETahFt11gS7cKLsYbsYJ
	OFydaR1SSvftxd4TrfqsMPWNj3EOLehmNLw==
X-ME-Sender: <xms:vtI2ayb80RvyX7JRPBItUNZUDWuw9in7okcTRwy71IncF-COZdRjlA>
    <xme:vtI2a7b3_MA5GwvHJ66ZtNKossmDPqqV10lmOVzVhGXeAbX6tDHrsywwM9eZBEEdv
    KSszY38YYplBkCpOaIso3nDd6dDuJaPIWnUaAOPVG2FuMFrtsuanGZn>
X-ME-Received: <xmr:vtI2a3xlyzVvyguGtAwZ1FbJ-QpfmN1ppnR3s_qwkraOx-aOBLHc4fot59RY0uFZwCfRpfU84MeL_IdG8rSKwn4HrJIo__R_Oiw>
X-ME-Proxy-Cause: dmFkZTFWXXAAehWP8f01xMHNgHJrYYMCYCR7uG7DEw28xq7YYsQRsLCqHaMOxmANMTqWZe
    yMN7RV3NUO4Isq6nhbtjEpHpOuamBDeXhTLpaWgvQtJXPstGICFKLKJTsF/Nc7LS++VACf
    vdSYPpFeoD08aLaRw8JXsBk8uEOi7lp7B+jixwnXBVLCTPKUR/iAC5Tly74MFsxZeHWlu6
    +GC5jQe/gPF00XswDGMmkw9OC6IeAUtKj8uWOQLAliu0syJy7ujyTsNpy9gJjd4nzuRchA
    d+RYMP6SWHLlyrFQ1IhwGHgfsKG2TXvZLu+MYKSHUqTnwsBors1FSYCA21EWEgO1owsACq
    ULbk0/LPGNf+b3uw9EPBRiZliAaqiqJlmguFqQQpYxG2yhlOBDLoUC0dt3aNDnV3L1QCxE
    uUzkEn0yE9meMd5cPihqPOdOQyHSVL/2lg6IawtwJ9rpjtYlEI/ln0yXRBFDT7GRlmyYdx
    f+BKpxFSm7+jVHLs7Rhpz6e0sWBHnB4ROPZsEkA2gErFFd7I6sKA8eEBUkaQyW1OLS3aTv
    U03Xm6sZYTonGxPkD/b+3s/X2/ig6PowkilZ5qsd6OOJavHPuGfHg39UewiHLC2G/LHAOD
    lW72ymnS36sdUVFpxX6T7j9xb79ma/lLB9iy4IbnyoXvfb5EYj7iEIIBn0OA
X-ME-Proxy: <xmx:vtI2a3euiX1XLfdsotQVYHnr937EYaHR4RybunHspsoD6BlPKgVizw>
    <xmx:vtI2a870jLdE2UMHaUyye81qwttJz4RWJUEsGete3mtMIvhS4PfFWw>
    <xmx:vtI2a8LVVX-VwkA9YejOMufsx2uFqLDEcjqold9xFLERr0RdW-9syA>
    <xmx:vtI2a0yTvpeca6A-dwcrfvU56XrtmRmfvp3bhm45lunTraP7zLIXEA>
    <xmx:v9I2ayUdEN7EvSWlWdfRbTb_ptUqoA3G3yDgWoOe3az4mxVAi8UzTN8U>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 17:10:03 -0500 (EST)
Date: Fri, 1 Jan 2027 09:10:04 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Jakub Kicinski <kuba@kernel.org>
cc: Yuansheng Yang <0xbeac@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S. Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
    Geert Uytterhoeven <geert@linux-m68k.org>, netdev@vger.kernel.org, 
    linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: macmace: free IRQs and DMA rings in
 mace_close()
In-Reply-To: <20261231102822.55dc8de6@kernel.org>
Message-ID: <a87ffae7-1dd5-3045-537c-192583ae4b0f@linux-m68k.org>
References: <20261231073810.2236865-1-0xbeac@gmail.com> <20261231102822.55dc8de6@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii


On Thu, 31 Dec 2026, Jakub Kicinski wrote:

> On Thu, 31 Dec 2026 15:38:10 +0800 Yuansheng Yang wrote:
> > mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> > and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> > them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> > and dma_free_coherent() for both rings.
> 
> Please stop sending this. It's an ancient and likely unused driver and
> you can't get the fix right in 3 attempts.
> 

I won't object to your "three strikes and you're out" rule for netdev.
But wouldn't it require an actual review of v3?
