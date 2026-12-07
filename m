Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636193;
	b=oi9p6HAYuW0AncN8MqjRFGO3rOufgkOELTyJrVdcl4ZRo6jr/YHkNPB5yue+VLI66Pf9
	 bQHE6SMoOitxfxl8wB3ve2Ty/qnJ0a1xWlUpXfQXzPvwPLJ8xhPJfUC4EAZSOfyl1pJhB
	 S19nnhm7CEUybQVvYCLnHxUAXNfooPzA5Xxrm8ZYHQ19chHpExH+FH5tjQzmz8FdbCrsS
	 FaKvrfDjs7ugqoOq5JpyVOGRGnWK76Olq+R69oUby81S6RwPcYABg4PdVYCvnfa/9BA2C
	 7iGV67TRQ58EqHoktcoST4tI0hZqe5C7kaKKby+D9lIayNWVPj1EFj220AAdVfpIYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636193;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=XWZIDfKplId+UestKaTYwwyOnZski/7KUKMKJrec61g=;
	b=uV/SGm+zvJMGYbRMtBPPhJB7f8Vd9W8lRo5/GFuTp3KeH7gCBPYIChdpCniQt3pT+5sz
	 ac9H4BTNQlq56+JSsrVlBkR5Zx+KzhqADNGHjVym1L5KYnWavD6ThYao1bDrceR50mqzG
	 3SOpj/Fx9DgA0vSVsSyRrpW+liPbyw5/e32kKK5t9Cs9+EgIo/pN4KxLhJ8FMOmKuDqtY
	 hFgsHxaL+ApbJIQ70diRCbU/cnyLlzyaKkphy/k52+Ocl2lFn4ZmxByuHkoQ3uGZEqJAJ
	 WYFHGWmxWHkuJOoBwTf/rOC+2Frl5FHJtGM5gEKKzczK34AleIoDFTEgk4HxBsXtbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QbBsquVt;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E705C606A333
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 09:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E705C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QbBsquVt
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 0AF031300139;
	Mon,  7 Dec 2026 04:36:30 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 04:36:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796636190; x=
	1796639790; bh=XWZIDfKplId+UestKaTYwwyOnZski/7KUKMKJrec61g=; b=Q
	bBsquVtKqJw1fYEhnYMMnU6DyxuUtfIsMH5IDX2R+NFh/TqdTXtgDzxfAf/xpGgn
	5WB0qAKAaUBBe/4l/RX8FMd40waEBtLRMFY6CgJ5PqhCxMDMpzhCFIVDmvQDl2xb
	e59/voaYves31h+M9/jqwT4a4+/C4pC3pl92Yh4p7xbOFbaeZpC7ASwYlajuPA2y
	hjMFfAGwdgtx6LY6gNVCFzFOBf6WI0Kdfuw+CP39iELuqyWGC8m0nznK2sWv2m61
	PKWkxYTiQc0I/RZY2woDpaGUHnDkseu1djpMQ6xz/Kh9eQh9Rw5IgwM+UCrNw1F8
	SsVDlMpYQpVH2hVQIlR6w==
X-ME-Sender: <xms:Gn4Wa8X5wuaqrya2Da5ONqSf_rkwDX-x3bii7fcOuANNpp4IqAOiHQ>
    <xme:Gn4Wa7YqlmBSV9mdhnqQpCw82r5bBchvDBfdOhmknhW0ED5NdL3DEMlKdZU8rOtae
    GmloH8emzzh5nSrqpA4Tggku4vXD5zdgnYvInhvopIzYr4I_osNU8qc>
X-ME-Proxy-Cause: dmFkZTEEUBtxZnLVw6zZrYyQxJwzHSMx7N3TdZJzxX0KWpAQzMPeW6ztmI2HL1P/n2v0NO
    r7g8ZLbmXIfbqMKsKXPXU1+a7clRL597g6ozq6U5JrXrZTkMb/BrGb5KC6arQDArGEHbJW
    4FITErOt0wmn7xqJa1JjVTCMuTEWdtXgBpXvJR1ZwaQ58sw73Ow80EdOEwCpbzC76GfrqD
    NB6TYpNq0ijft7m3wACOxv28/hWO+HSFh5WSmlpIhggi/UR+Y852jCrzQO6jh2VgPQtfmL
    XaEyUHIIuWh2ldL29OgFVyWD5PvAXiwyIFoJiPorD0wh6U/cDGtaY6+kDxyx117G87vie9
    C5DviIhBNi+nNrESSUrdzD9BlRrJ+lhCIXfNsVY9ym/3vztmlCIkFn6sDQsuYYVNkYWWCY
    SRB4bnLIYvxIMmtN5JK9+lQMdfb70S01uak07R6EQRrKrQGesExr1yoGdTsRdnyA1SyNKq
    HtlcD+5gvxvv+H2f0kMbzezEqOJGYprRPQLIW4efcv/E2EsDnn4hs7J/2xY7l+8mCNm10K
    RVvNLq4NaejCIDEmE5LML4g9H/0tuJ0VIoMhpg7+EB5DAc1MYeE1Js2/IB4SBHSx0989No
    efflXjSDMY2qjdtzRY0ioMRD5c0sDYpXIkLHhic4y56PvbRiAdqnYB8u0aPQ
X-ME-Proxy: <xmx:HH4Wa33qkK_Zfnc5LJc0I5wjyPal_ZRqGVFj0yp6gi3VHE-9Hqjw6w>
    <xmx:HH4Wa5ImEbVKvTuBchzng1gK6rRVOTmI9Y2V4RSKJ_ulP02TvbF37g>
    <xmx:HH4Wayhwqgfg9rnvi6MJsXdDzo2houGOJEC1lqFt554fd1N3_1N8HA>
    <xmx:HH4Wa5AoOFJ46CYXSUfFUee9sCc73jv8TvM4xbr1T12jpEbWx1Jspg>
    <xmx:Hn4Wa9ZWG2QPmf62XR0myK9HF4H92SPksmEkbwaoQ_QgwsMGfj6TzB5O>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D5490F8009E; Mon,  7 Dec 2026 04:36:26 -0500 (EST)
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
X-ThreadId: A18ay0U8nVZk
Date: Mon, 07 Dec 2026 10:36:06 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Magnus Lindholm" <linmag7@gmail.com>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, linux-alpha@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>,
 linux-serial@vger.kernel.org
Message-Id: <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
In-Reply-To: 
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Magnus,

On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> I found two things to fix:
>
> - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
>   symbol is SERIAL_8250_ISA. After correcting that, I also built the
>   full Alpha kernel and modules with IRQ autodetection enabled.

Indeed.

> - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
>   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
>   built-in jailhouse.o references serial8250_set_isa_configurator()
>   even when the 8250 driver is modular or disabled.

Indeed. I got SERIAL_8250_ISA=y with SERIAL_8250=n.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
