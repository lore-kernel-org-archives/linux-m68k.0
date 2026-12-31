Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721160;
	b=PRPS/9Y0KWZLhS45puK7PxdfBGOqfNqYkK9COd41x9BkKftacFx6UVT2yYylAZ61v/zb
	 i1U4luoUdYV64A/NXyFRyKx1Qc+6jXSPLfHVphdHIM9Ie3NwyWaETpZn1FYs4BohljDav
	 gYEqpV+6YPYY2x3qV+cC1szlUQNbEoWA2rSMmhlMdIH5WAwmQVrgGap4C1rcQEWEH/Vdt
	 CiNes+kotgfRwXnoUQ4ZcD89ekZdf7bjV17/0vWIQiu3udEphDJclUC1QShaE9g4IM7tQ
	 GLVK7olOKI5QZ7w6YD0Nn10y8ZW4+y0sNAFdxjJysKIx86SbGVcvaEeKmeVe9+YxEQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721160;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5ssmjndedVqQmyI/AxryP+nzhpCOUSYTgNhhbfXnEDs=;
	b=YcKyGh1xDEb0RJi7vCCQAnuDKcriDnuv0LJeIQ9B1cfoRnL0aXliMIMa4zShFWUUnqLH
	 Gl2u8FQmbGrBRKc1BatT0g04ci5TOWfb074Po1xZqM9nYDUPjMLhPbk+WPEdk6Xt/4vF2
	 t5bk9cRvCHAF3ngcljFHvi/5SkYGe2IaryrmfsC1EYI6GGaoO4nIPKqre6xzo+tVSszao
	 dTZUxME5HHn67IiBb71g6MMobeVzhBjwbKItBqGqHZVpSyBZvgsy4hPZujOF6zmLzUz3c
	 UFQXV6UzvLldNKbAHqhgrodmpBGggQj63EBnY9Z1p6dTlEERsiBwKIkafeGT3LOvjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KGat4mnD;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C7F606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 12:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KGat4mnD
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 047B41400052;
	Thu, 31 Dec 2026 07:45:57 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 31 Dec 2026 07:45:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798721157; x=
	1798807557; bh=5ssmjndedVqQmyI/AxryP+nzhpCOUSYTgNhhbfXnEDs=; b=K
	Gat4mnDymMIImAY7PxqErpc14rL1xlot7BuY59F28Zq2fKQ19SyaRAyXXjSqhV68
	ycH8ORzX+nEE/4fEUvlkJIuzpeKw1VWvhA0402lNdK58HUIxBX4IH8dxU92wa8R+
	XXuydQ2wxp31HpMuy3jKrBUY861+CUaPbbeIVc/DtvHgk2hgWJVKkjuttcwOxKRg
	rJ8863kS9Ftc1HCBxacAVqou54MSIdclKKt5nk0ggB5RvLNRR6lO1m54oQcD+7SB
	Q2fJbkkkOUFB3KyXOF4Li4/EMsWDaBUs1v16N8ZRCT7zwjy6OSiUtuGbUkntUZKU
	UYNRWtUNQQxLZAk37HB6Q==
X-ME-Sender: <xms:gk42a8xYoRg17Z32F6Rktq4Lk_sizHY2fh9kVGaQn66ofUCQOPfgEg>
    <xme:gk42a7HqGBLYbND9rUye1A2Q9jt3uT1Mv-66Z0yVpoJDkRF0B1w8oA6DxFm60HZPD
    YmkEgChfK-gBi2ehnCFIaLqpc0xBIu-5x0vsHAkHam35DCfXnmNR07O>
X-ME-Proxy-Cause: dmFkZTFhTscsqXNveaBpCINxTejQkhZyRaUo6ufUtuiVYRJCmoJpSvwUplnSWXBIG7sogG
    sQtjxEJC+7lz9uhwFsbfj0Tf66eVKYNYLVxZGAEnU0aNjdf2Lk022hmUu4TaFoBnQ+OJvW
    ZKenecOVxRIU8YZ83f4YnizsbOZ3ThvvGL3yFPIz12jUNmTp/aiOToWBxHyTjh5rkBllFN
    /RcRt2yC4RjEsP6f2R9J8o0w6fhmfP2acuny+hAVsg3WVouBbyMgbZE3wq5XRV1HYSMKfN
    5JGuBtazmZO5H8O/9N4dO4v2p1aJ3QGpildRJVqFOB3Xtq/wNUH/+s/bAHIlLjkRGw+jdR
    9v86JM3N9br7cMJKy1PZbPuUO83UbNIIqpZYk32qDw9Z6yNjvs+3ZQeUrqrpfoFUmWhNY3
    60ydNRJNJKJic+VdvovMYK72tuiWIE24g3vMNbp9p4GHn0lug7A3pv6g41LnibBQCKUlTb
    AyAOad6wbeSBr9+NbEaTQeAJazsNvWSeOZrsnCI9IBHUqrfeTO4eFB2nmKbDXMHxSjBHC0
    V+G4F5TXQhc/dmQcip6tPnGf/OGmAhqF4th4udKJp3Ys6ZqegtmFa2fKhKD6FpAp7Dlc72
    6FSTYgUGon8tHqLpEZ7Uqv8GghL6oxPw2cZgkYuJanwLRWhUoxhStuNDMw6Q
X-ME-Proxy: <xmx:g042a_0lPc_6fsAXGPtsEIGV800FzEQK7k3OVKYlsNUEOhJ6zvVk0w>
    <xmx:g042a_mkBx4soFVFgpmc0nnfJtcIiuR8bouglLjP17EpYnwJXOo6Sg>
    <xmx:g042a_-wGuDtoK8z5FtQhsSiVGCloBZo2xLLkRPJaPfIE3HpoJCRWw>
    <xmx:g042a0rQcrewBNO6uZ8szgxGgTN-T0ilmFb-nwr-M11SeE7K_qZUvg>
    <xmx:hU42a1dA4wGev4SQ65TGj0wUaHazf_ccN4pbjpwjAvmhefsA-mU6fFRz>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2A4D4F8009C; Thu, 31 Dec 2026 07:45:54 -0500 (EST)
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
X-ThreadId: AyNJjfPy8iiB
Date: Thu, 31 Dec 2026 13:45:33 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>,
 "Sam Creasey" <sammy@sammy.net>, linux-m68k@lists.linux-m68k.org,
 "David Laight" <david.laight.linux@gmail.com>
Message-Id: <3f5c8cf1-716b-4f1a-b885-dc6746a7295d@app.fastmail.com>
In-Reply-To: 
 <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey> <20261231111407.075434c2@pumpkin>
 <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Daniel,

On Thu, Dec 31, 2026, at 13:28, Daniel Palmer wrote:
>> I've never got around to wiring up an AT PSU (an old one designed to deliver
>> all its power at 5V, not 12V).
>
> mmm my Amiga has a lot of stuff on its 5v (motherboard, memory, 060
> accelerator with its own memory, PCI bridge, modern-ish GPU, G3 PPC
> PCI card) and it's working fine on a corsair modular SFX PSU.
> SFX is still too big to be hacked into the spaces on the broken macs

Why not use a smaller supply? SFX = 750, 850 or 1000W, but that is
overkill: they all deliver only 20A on the +5V rail, and the lionshare
on the +12V rails, as most modern ATX supplies do.

> and sparc stations I have so my plan is (eventually) to make some PCBs
> that replace the PSU with a USB-C PD input and a bunch of buck
> converters.

USB-C PD can do 20A +5V, too.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
