Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741704;
	b=R8ArRUuO47DYtItaL01O4+ka3uKGWZdo5wCVeta+DSXrWjuvV/NhRO/3ANtA+2MGjlTA
	 A4yM/NCBb3S57RZe9Pu8AJ69GKPt2sL3XmBqyeIKUFqy61WIDEmwaEVSvwURmHBKJSHJy
	 WEgfJiPUylBMBHfGbY/y5jRCu+e6cmJkqaaTCwLdnDoX4+k8ZS416lWkOKrSZn8kPAf+3
	 3Hjp1Wi/ydQcTdspv9kaHgmdrO9d71ho/wTaDWcLfBdzqmzmWQgqixkJbRywTcaH+yIgr
	 XLwyU9tbeUA8NkFR29a4ORZ8KrBL5PmLiIEBjVcldXNVFHEgaXzps88kdrwbnd5p7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741704;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vd7c4StS/IJpExdh3RqXIT5c8pTVl7EYLHip65EA/wM=;
	b=kH7E/qBvTf1SYcuHybpFouajTpo8wLGOdpKAW3+AwTHi7wHhatj4zQTC78pNvPnrntma
	 s8PZ1K3xRZGlCFC+QJ7UU73ZqT6bjOWZrgOwxYJHHMnraxWjW99c0oHqPpIk/XgsqUNPE
	 bQiXxpGI4Q4rITG5IsRya2lcAANuu851x0y2tQs2v3HrD8U8h4t4tInswqFS1h7+lhm1s
	 qglqAgegYl4eYsO8ir0YG1GudpfjNK8EyP/2rXwIAEJcNOJqFExo+XRz6GWtwntpINg1G
	 bqTX71nlDAOVwH9VEJyG0+mEgO9dlvlZnhqrkPjoq8PPnYZ80mJ4iZlWm53sb6iXQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UslyWu4N;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559DB606A684
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 18:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UslyWu4N
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2FA641B14;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670651F000D1;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741703;
	bh=Vd7c4StS/IJpExdh3RqXIT5c8pTVl7EYLHip65EA/wM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UslyWu4NbRHt1vn3BeqaBgNL/mmS1vf2emlqM4aDZJXpfb55MS5keIfadorMreoHy
	 4QRiQGFKFAL21BVT+ab04EFk3Fe9xG0pFiLJqYTtP72IAUcu5m4iQEagtFCaXkx8wr
	 iVqtk/9VIzUUKYc2X8x8yus6U6LbVpy30IRRd2irEoez4LtwSyiD5whrmXfv/Dlh+V
	 Etew5Va0/WaqpGh9vU/DfVMiOD5cWyUS5XZ0OGWUw0qPrLaFredXTEkrtbDt8VU9SI
	 1DzcmSNe1Ztj8r3ST39XSrKCGjkZRpdQtppf1sxm9dqgyMxk67VunHms+LZzMxNMYY
	 qLsntZFtUyqdA==
Date: Thu, 31 Dec 2026 10:28:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Finn Thain <fthain@linux-m68k.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, netdev@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: macmace: free IRQs and DMA rings in
 mace_close()
Message-ID: <20261231102822.55dc8de6@kernel.org>
In-Reply-To: <20261231073810.2236865-1-0xbeac@gmail.com>
References: <20261231073810.2236865-1-0xbeac@gmail.com>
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

On Thu, 31 Dec 2026 15:38:10 +0800 Yuansheng Yang wrote:
> mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> and dma_free_coherent() for both rings.

Please stop sending this. It's an ancient and likely unused driver and
you can't get the fix right in 3 attempts.
-- 
pw-bot: reject
