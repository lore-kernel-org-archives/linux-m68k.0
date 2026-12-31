Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760082;
	b=JR77ckGnuXbl8DAsFAUjSS0FHiYJoEK27ZDRe3RPIAdZlpI5ORojVM5/yS++Lz8Guc0f
	 3flI+JC9YLa52fBxmJDH9VwGDMawnQc8RbY9yxt6M5f+25evS96Ae+bBoQhDOYsgoN65Y
	 rYWrDV1YnptkGDrI1EcnL7QQ3IET9AA5WOHoNkYMrAcAeTC0bWMWGKqcliEcL5XuBT8tc
	 yDTjLQFsaflON0KldBMN7f9Yn/O83Pnarn1/ETthG0Q0JqBrKvT9WbyH7FGjyhKY5x22D
	 wUy1xiU4PR3UO+88XOi6nDwXCbzeM0KLrEBSPd8LE2akorqE1EvZ7v5c1no9oUttxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760082;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sIdl0JloHhkKYGlGxI3WLojGEHiAh2oISZUfp3mgRjw=;
	b=gM1OIUdzl7mvet0MNE2cKK47FHSc5peK6waa7WT13ZS2hWr87Z9WEB2wPtKJOJKYCXAR
	 tfo2Kst6KU+3Oj0Hdb5Dev+qfecAsZjJWGlFGugCsyzsd6WD7ustGrDv+PkFxVqwbWUjw
	 JcxB9170mCHs1bLylo9YKDqIMIe9PeHAM6hksGdfu9Et2P8UBPuTiJrcUVAgtIf5FSq0F
	 Tm4I0G0151m9NJlXh+WM7kth1kQI6SKZnNuXEQWvs/0eM2UJFqqoMpsnbeyefJpVeASmj
	 rI3IBApgKjlYoTvbJH4QAsMNeiw1HqwUGptPQ7zrnnIduQj+o8vD6LpAY54NMK12uyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngc9BjyR;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C12606A68D
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 23:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C12606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngc9BjyR
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40565600E4;
	Thu, 31 Dec 2026 23:34:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7AA31F000C4;
	Thu, 31 Dec 2026 23:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760081;
	bh=sIdl0JloHhkKYGlGxI3WLojGEHiAh2oISZUfp3mgRjw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ngc9BjyRwwr+lcE2sZqiplDVnCcyXJj3XGi/Uf0wZ6ZV6LMCH5i3HF3d5K/I+HFaR
	 AWDsgIeWLcNqO1kiI4XqGuSDGiXQCWA1qQUN5mVU0xmhahF3VvvG2LU59IkQ0EIG6p
	 dKmQ39HmuxUQyTO1KiejuT9aBRDD0ERC2cFs/1txwDrvEN2OQ+GGVYYNBQJFTCEWLV
	 g0hdQBJDsooCwJufBmOLN0g5T+j2QS7nYhbptewHKl1X99CqWCFv7Zs2QgqG6qknYG
	 H6tO1A+7dWbj9FZ0mTb5tnJQSclegm0kg+1Rq+DTdWF8rzoVrDjwpnS5J6jrmclmrq
	 /UEK+SduzN+kw==
Date: Thu, 31 Dec 2026 15:34:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Finn Thain <fthain@linux-m68k.org>
Cc: Yuansheng Yang <0xbeac@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Geert Uytterhoeven
 <geert@linux-m68k.org>, netdev@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: macmace: free IRQs and DMA rings in
 mace_close()
Message-ID: <20261231153439.2b7d6e1b@kernel.org>
In-Reply-To: <a87ffae7-1dd5-3045-537c-192583ae4b0f@linux-m68k.org>
References: <20261231073810.2236865-1-0xbeac@gmail.com>
	<20261231102822.55dc8de6@kernel.org>
	<a87ffae7-1dd5-3045-537c-192583ae4b0f@linux-m68k.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 1 Jan 2027 09:10:04 +1100 (AEDT) Finn Thain wrote:
> On Thu, 31 Dec 2026, Jakub Kicinski wrote:
> > On Thu, 31 Dec 2026 15:38:10 +0800 Yuansheng Yang wrote:  
> > > mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> > > and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> > > them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> > > and dma_free_coherent() for both rings.  
> > 
> > Please stop sending this. It's an ancient and likely unused driver and
> > you can't get the fix right in 3 attempts.
> 
> I won't object to your "three strikes and you're out" rule for netdev.

Not that, as much as this person has sent us 7 patches for various
ancient pieces of code in last 24h. Mostly ping-ponging with the LLM
review and no human interactions.

If you actually care and review macmace (sorry I missed your reply 
to v2) then it's fine.

Yuansheng, please continue _with this particular driver_.
_One patch / series at a time_.

> But wouldn't it require an actual review of v3?

There's an LLM review coming which will point out things.
The author must wait for AI review to come out before posting next
revision.
