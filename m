Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702649;
	b=quTM1sCajNuIg8s6mGsc2qai8HpB7xOWeVJcZRBQwNT2e47617DDCiXrh2h4gEC7OUAl
	 HR+BU4xe5s+HY1UteyY0DlCexcURabCaiDDaqRM19UWeNaob787zV4E8euSHsI1wFv1Di
	 RC/nfzL7rGnXZxpAePzL8FsFg153kbq6RiAfXkXBTtvV1p6Ix3P9iEqpqhXhfi6QhbQ6W
	 D21QeaZMdlRTHEvtG/vdS4Kc762/UghELDWkzshTpi3GG8veWFlFhCB4IsCDFsr//q3IR
	 L291sT6SVdCjQFxTA3q2xK2KWovRbt/S4c2JpxFgLnlzzbccglqcSRfSFwsd98wZwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
	b=nAUEAsAw/zeX5UzBJsMb27fhzDmioToeJLJRtxOG6J307PYGbcJI6ix2pj7QnDxNET2n
	 wyZ3gCGAZUNxadk89+GzBchgYBBQgYxz1Zv0/2d/TTcArYeuoEgXvyGS3BBF9QhVAZxP0
	 x0rz3xsi8hNo3gJORVqLTVpWiU5ZO+LSxC0xhdy4Kq6U6ykkpWn3oghZzXrY1kXyMhWuv
	 cQXKSqyhTj7xL3C+ORyWhYoTLRQb2tsvLxk/Oy1sDmpGbUbAawgxlb49Xhcgu0Z+/uicF
	 pv/CMj9VmiBP9tTmW2IkXTtw8C3cSTim365FZrMROzq1zKbYRaUZxpYQKTk6TwUERuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFy3KP4m;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537B9606A684
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537B9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFy3KP4m
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so4144053a91.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 30 Dec 2026 23:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702648; x=1799307448; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=RFy3KP4mrcNLe//nRGljNCASDLTVUbKgrvt1ON0+zFcaTudKJjVedRT1WY18yh3IiW
         YS7sDycwcGqWGJ4N8+7BZhDXUNevKGOIrsTYTSrxg9jUBhnQPcqnzH39M30avxOGUnUt
         0nIIibkqUEyccae4CjVe/bZ1zYm/4xOltI9MkQbE/FzxaaDF1C9VELToHiEeWXnCse3k
         qF1cFj+NSzwzjnAjUATGE0VD6upPcdZUUpHF0D0L74ARoZMuK4LuCjBidvH4krtCCGy/
         SuXgGHfwMOK0o0IYqzlYHvMOCzxhEX1pXdF5Lz2jVVi2s1apIpdEDz/eU1bkOFThRbwo
         TSCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702648; x=1799307448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6RkjOFz7MPunz0eWxPn8i9yjZuly6Xy4Qh6TEdoyeg=;
        b=Gl6JgBAtB27VU4BNisJFsu++SUssLCUQIaLtt4fOHVIjg6NkzroP1qQd74cfDH+qM4
         m4EiomJG+jXoSi56ADZtMJ3Vb/V1ShnLhcJobseS0+jQtj4P+/wz7/BrPuxv/SBO0P0Z
         grhuDqsEgPNrqD3Dp47yOkzlbGHK2Cb/5b8g/xnv46yJfjdGRqnBR4C6bAj91HfhGZO/
         Y8HBQWTXQcWKvWgRQvprsWPzgvIKtzkpUXZ3VMpR0uQn6WH6fnomYfWmrxSiUPO91CEq
         rgxGDfFSFIQK3MWckhY4mh4LV0talYVu9ngsU3Q/LQkF41nKD8yKdPxgwnDEggnc+5cU
         KliQ==
X-Forwarded-Encrypted: i=1; AL+hErGFAHbj2PG87n360GJn3/BKrbUz+SxIJkUWttLX9BV+QdZ/VwOO3u2J/3dZAVJE69FQA5iYpxuLdR/K@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEmwAw2vmE2VuHVqj4XWWxMs7dMHPLTSTR77gh82jhz1o3HTS00
	HkLZ6pgUMamG4Hv3dVnIs5gQoLf2aVXq9xmk4p4FzWnj1K+Yt+H+wKGl
X-Gm-Gg: AZFdTZeHzHhJEQDXiv90RFxno6Zv/Xp2xUQ7gxHGvIs8oLFKlXp/AszzxvpZFLNK01P
	4uThk+NcZwBwqPxjqnU7RF3RltCEpolc+Qnu/I+/5n6Sv0aj1bSAN0pFPgosZeru+xYCefyLYcu
	iwB7r5tpLYzS8FhfQYpj1uTpg/mzINgY86pVisWrVLqTlGOafZb2/76POCN0ZuM0NpL7/vKecXE
	L4a+dyS/c+txiMhqlazfN9km8BeR1x57srFi03hcy3+2+pbZPgXhF6L8+CwjOAOtzvXZjOvV+oX
	r14keZrdiTBfkfyjsVkRv0s+qrH+QlI4ZBw9qqhbHvyM6x1ZPCdq+jWRWD/gAJBM10PyAazxy+L
	npyBrTzXZlzql3RCkVJ+PpqNnsC4ocGhEZnvOuhXG5hrz/cU3IqYBJwUIG7W5cvLOF1S+oE4cI6
	0Unwqq2xboDU0ieuVwJLbWD5mKIdeVoFd4ueSflot2KTW0RsMB8CQxzxDgGK61a7pejio9+wBJB
	VdHyWKkumcJ2AT57IpRkPvFSRmZ7IaLGUH7S+gvtaFfco5PsTKfxowWx6Li1JowqfMhb3J+K5US
	44R1IrkfnYs4dNhTdplOU47+FnpT16x7Cc4=
X-Received: by 2002:a17:90b:528e:b0:3bb:fb50:21d6 with SMTP id 98e67ed59e1d1-3bbfb5028d7mr16903697a91.27.1798702648112;
        Wed, 30 Dec 2026 23:37:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26555585b3a.22.2026.12.30.23.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:37:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
Date: Thu, 31 Dec 2026 15:37:21 +0800
Message-ID: <20261231073721.2236379-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
References: <20261230071235.1412991-1-0xbeac@gmail.com> <a365e915-a94c-bc1b-ce3d-bb627713b25d@linux-m68k.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 31 Dec 2026 12:00:38 +1100, Finn Thain wrote:
> On Wed, 30 Dec 2026, Yuansheng Yang wrote:
> > This issue was discovered by static analysis and verified by manual code
> > inspection; it was not dynamically triggered. The fix was compile-tested
> > with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
> > (`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
> > and was not tested on physical Macintosh hardware.
> >
>
> I can test patches for this driver on the relevant hardware. But I have a
> couple of questions.

Thank you, hardware testing on an AV Mac would be very helpful.

> > Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
> > Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> > ---
> > v2:
> >   - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
> >     to recipients.
> >   - Disable PSC DMA before request_irq() in mace_open() and again after
> >     free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
> >     on freed rings (Sashiko).
>
> This patch adds a redundant call to mace_dma_off() in mace_close().
> Also, the existing driver does so in mace_open(), so I'm not sure what
> you're trying to say here. I can't find a review from sashiko-bot.

Good catch, calling mace_dma_off() twice in mace_close() is redundant.

What I was trying to avoid is mace_dma_intr() firing before
free_irq(mp->dma_intr, dev) finishes and re-enabling RX DMA (via
mace_rxdma_reset() or PSC_ENETRD_CMD) after mace_dma_off() has already
run, right before dma_free_coherent(). Instead of calling mace_dma_off()
twice, moving the single existing mace_dma_off(dev) call to after both
free_irq() calls in mace_close() should handle that cleanly.

For mace_open(), the changelog phrasing was unclear -- I only meant
moving the existing mace_dma_off(dev) call (together with the ring
allocations) ahead of request_irq(), rather than adding a new one.

As for Sashiko, that comment came from the sashiko.dev web review of v1
which wasn't emailed to the list. Sorry for the confusing attribution.

> >   - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
> >     clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
> >     NULL rings, and unwind in reverse order on failure.
>
> The physical addresses are used by the chip not the interrupt handlers.
> How does clearing *_ring_phys help when there is no NULL check? I don't
> get it.

You're right, clearing *_ring_phys (and *_ring) doesn't add any
protection since nothing checks them and mac_mace_device_remove() no
longer touches them; the open/close ordering is what actually prevents
an ISR from seeing unallocated or freed rings.

I'll send a v3 that keeps a single mace_dma_off() after free_irq() in
mace_close() and drops clearing *_ring / *_ring_phys.

Thanks,
Yuansheng
