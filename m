Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582129;
	b=sbFGwhKVrPaAbJI2ovBfao828Iqt5SKR5ypWuIDKkT8v2uRST/9lot938gswFftx8qfq
	 40kF6LIHWpi0GxUb1C1hWrgVN00EfwsY/uofRM5CJMg5f+j3AW+kjaBo3O5Sd1NsUjjsP
	 jNNicQZgDHiGMVpnyfYgaazccSkVLraH54SZNmqKhKv8lkPehGsfGVlC+wG0am88RE3ML
	 H2XBy7+po9sfKITk6++45hSvRPL8C9vvJO1R+szKvMe+7UO0y4x7YSVKv/JJqpB/zC/DG
	 3Bv8vgXqooK3xmVw13yJUTUCFHLOzwnGQV+99wX5+U93MP/FuDVS/Y8xSvd0MZPG2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582129;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bKtfDa9cGae251AUuuYTsTku24KQl413nDHvRK4tnGQ=;
	b=0qjaIVuPMtV9GmznWokJ94UHCH9CKUBu+H0QJ6PPSfAPEdCXOa7KB+TbeHixWW8FJCBK
	 MhWgVtU66AUK6IFyQdLc4Q9ZHow+skh+AYaO7g7j5WMp09iQgNLD+3VX22nlg0cN94Uvc
	 b07nKWY1GqiD4e/Nv5DhX0R2uY8r7YqciafhTCNF2A37ilClGFLBn7S2ZgOqcdDMArvqM
	 9Z0gjjTbJ7eiYqGgFc0zaPFuXUaTIA0dhaSrdc4dQJAA6nUtD/eU04Y+GSuPWCcfRVdX2
	 d49dVNvX2kDxagvHPIlZOuIHpg4a64TYR6W55eVtjBB2WLioktOC1opqO0ruaL4H9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IpIbDLnx;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AED3606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AED3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IpIbDLnx
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id CC28C13801F2;
	Sun,  6 Dec 2026 13:35:27 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:35:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796582127; x=
	1796585727; bh=bKtfDa9cGae251AUuuYTsTku24KQl413nDHvRK4tnGQ=; b=I
	pIbDLnxYOxvUVfvv0CBBqh21MRPekSnphPQ4SaApDOZZzYmvf9vEfg4mBw1p/FFV
	QsZP2OaopiRVnHXpY/5jd3Qg9UeE5CtaSEcFJ22PwCQ7c8dfAW84Jt2uv4K5RqYO
	tRyNodBeEcwc0/zmMZNHvnipti6QfrWDSWeiJvfyYQabO7OV2oE2iSVTtPdaxCtr
	ZbNHgL2MvcACsUbKAnYoJaF9ENyRBit+vHi0UY92NYJPYRwwfPmChYYcRuKrh5HA
	yRqL4BCniB01WObltMZY7Rv5y9mouChrqfThdVmkHQhMpxVIUGv+vFI5uLXirGKK
	u93+sEKRERAt96YWAojGQ==
X-ME-Sender: <xms:6aoVa82lKY7ntKI7nX-FRs9ET3mAQcS0fj6pruwxQqoH12rZik1BrA>
    <xme:6aoVax6aPG00hOkfBnKlfHJiMAptH__AEoz-jXRYc7vhJWMBumR9KMjvHw7Qv20It
    FPIaKmaGt2qokuxboUOYc4xEhRhx3SnnSC9VHPw-9_7f_98RS0Lv1I>
X-ME-Proxy-Cause: dmFkZTGwZUyYJrVkxpJfNfq4ho0bZZyQIa8N3kbfdcBO/BVaJa3OjjyY9oTm23qeFlgmTw
    5OHAOmFAdNJOfRSlWkJBpb9AWAGHl8QfVjFnkuBVWRAhOnelR08EOh89Meq9HBwxveY3Oh
    /7gThbybpjaZZ91YMb7PfTOHh5BY9bR7ZSynmMI/EJOtxasF/EtN/SX5E6qGFXKYYgZOCS
    U75v7aNyV4K7cc6TsLlX7PAz2d4SOC22XxtdDp53fs4gHeG4wb5D5+lkLrsn0+/xlLj6ei
    bVe8ySDEXEWebWIBFy9t6jtOtfJC5ES/eSeWEQI04iYUfmfKCp635x5v317jsefpRcORfT
    S1xuqGebdzs4UhB8TUCydWWqNml8vctFuSyAgU4ADIifYrOp+YsBHDfaImTxg52WnvKxf6
    4d0qW+RL43EYquEeKELVTk7Xo/j5ct/NFNfo7G7ir82LzLl51aeZ7UlzBofcOnGqjDvBZU
    JJdvpbvchkaYFMOlv4/P5ql/icQUGxBHkeyiOgFdrto8u9P6RYxJWW25IX01o4Fr5MiCoR
    AlIWmyBv9uOm8Q0GgslJVXdRYjCCxN1Sf8qEBaKmpwVtxcfZv7YDPNRkOwc7wuQYjShY0W
    CJzxtk+gAmTVa2ZJxmyznc3C8HvYs+cYXVcK6AB5mSpcGKoq+oM2nPrajvBg
X-ME-Proxy: <xmx:66oVa_WIP4P5K_iiWpYvQBJFJIAIf9Ie2BINhyfVmgHUfYEhSaOuOA>
    <xmx:7KoVazlsrY_wTOxZDA7KifIyiidsvasTBN_cmDybjJi7RXe-07DR5A>
    <xmx:7KoVa9maYbF-VLWrLgti5PrQ1YRSFJEuU4-AeUQfTalSfGRuQce7fg>
    <xmx:7KoVa7bEbVjyFy9LC_kkTO0KEoL0-evJNcvQZLVFfRjajzdqYWMqEw>
    <xmx:76oVa6DZJZNi8Vc6RCC9nZEZ_ZLb0AdFgnfTQn3Kem4-eLUJ82r9QKDc>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CB2DDF8009C; Sun,  6 Dec 2026 13:35:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AK-OuPmwoefo
Date: Sun, 06 Dec 2026 19:35:01 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: linux-kernel@vger.kernel.org, visitorckw@gmail.com, laurent@vivier.eu,
 "Daniel Palmer" <daniel@thingy.jp>, "Denis Ahrens" <denis@h3q.com>,
 "Steffen A. Mork" <linux-dev@morknet.de>, linux-m68k@lists.linux-m68k.org
Message-Id: <16d35cf8-babf-4ab7-a9ae-e467a9781223@app.fastmail.com>
In-Reply-To: <20261203235521.2914377-1-daniel@0x0f.com>
References: <20261203235521.2914377-1-daniel@0x0f.com>
Subject: Re: [PATCH] m68k: mm: Set min_low_pfn to the start of RAM
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 00:55, Daniel Palmer wrote:
> Currently min_low_pfn is the first page after the kernel image.
>
> Freeing the init sections causes some memory at the tail of the kernel
> image to be freed and become available to be allocated.
>
> Since commit b12d66278dd6 ("dma-direct: check for overflows on 32 bit 
> DMA addresses")
> dma_capable() checks the memory that is about to be used for DMA isn't
> below min_low_pfn so if memory allocated from the freed init sections
> is passed in it'll be rejected because it is below min_low_pfn resulting
> in DMA not working for SCSI etc.
>
> The kernel image itself is protected by memblock_reserve() so we can
> just set min_low_pfn to the lowest RAM pfn without having to worry
> about the kernel get stomped on.
>
> This also means the workaround the virt machine had is no longer
> needed so get rid of that too.
>
> Fixes: b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA 
> addresses")
> Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000, MVME147
> Tested-by: Denis Ahrens <denis@h3q.com> # MVME177
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # Amiga 2000, Amiga 
> 3000 (FS-UAE)
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
