Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242014;
	b=dZfq441JOERjeuxyvP/WSejV15W3oPJjQ9enPbN2XKBlRf9yAlsxCrcSlsPNU0eeDuzd
	 04g93lfETg2EkWZCpEnzwl8VS5ZZO6ZWIgydntFwO/VQJw5cNm/UiMBouc0iF0DTEp8wN
	 ltAGtaDCAdbXs/cJ3Q+F3uVL2B5X18tHNyZAlrMQaDM7Q1Mk248YW6XXtpTPSLeO1/8gI
	 X0BoA7EPwVJaj1e/yWWWksgejfnKRV8lqxsDHr3SH3lpCXhwFjGa5sIltGksUqlLN5lDn
	 K3vnSX8Xk3FwkIpuuviAaumX+oYMLE8llWJKFb9/fAaiizdDAs0/WqTA9XPOVCB2gcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xtkmffydtUP7NgGMcrpQyFB3oMZSeYvsLpZ3Ea8v+JE=;
	b=H9M8e0dPHghOsURYJ1szTqMMRl4hAAoFJjqvTDdSgteOlkcj+7IZg9mdvOkuMQbUoN2M
	 KFAU7spjABx0wPWNgsSjo/fAGN/Qp8s5HyWk5WiJl/W+lAgMBV6uOpLApZQkrt8mX7CCv
	 Su6Y0VQbMjtR2VgILezz/XlnAmFS/NagzqFFEaGE9+wdNMoUdCbPC2/9GUWikLuqvEfJO
	 vdA5TLbyPmAMw4rokB3PMXQO97ZJMqLNOS8Vrg+CzEXliiXy7MtlHQe6Bql/q97Dy29nB
	 zlnX6xv7mulvTheN9aekNhKyyL88aQn5DnY+hrJw6/9BLbt9AO21ZLBiTpd950GmRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EdvPHQfA;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BB1606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 09:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EdvPHQfA
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 6E98513801B0;
	Mon, 14 Dec 2026 04:53:32 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:53:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797242012; x=
	1797245612; bh=xtkmffydtUP7NgGMcrpQyFB3oMZSeYvsLpZ3Ea8v+JE=; b=E
	dvPHQfA2iBV3/exVHh2f+gbn9a37M5+JYvGHKkBBAXr/WNyLCrQZxDdSLnvoHywZ
	g4bXDrj9h1Gz9KWhXbME4HTnD4KiPzrofqxGXrC0ySi8eMgz4FOO1nucupsQczR9
	m0Ht8BlJn1/8XggNvVw+6PvADtmNnnK71eIxNFDEhXS0sHwT2rM6EWwRAUADZsTz
	i4ZzXUSCHEoyEPq4WmdKWy/GD4WHPeR64z/+z5idwY20wwrBfjqRZEB8UIBYCT0T
	Zt0kAAQ9RxW5CcwlHLpcB9CRH9xfjLrhTR5dkFHKTB9ozMMPiOFsltaeIWZ5axvp
	5QIIA8e+TBM/YdUl/+WYw==
X-ME-Sender: <xms:mbwfa5UE4oJT9Gk8INqSBLYm1nr3ydjT9OKGPl2jJGGfZk6FqH6bxQ>
    <xme:mbwfa0alRBXjqhN5dtZe7p07RGsC4JKAe3aJBIA9s7VP7d_zRMfjZ0lpEIiDye1ZU
    vXxHBpdBkDy6iNkBi76ngGmo4d8h56B4D6GoENUjBPcHcPTMTDUdpad>
X-ME-Proxy-Cause: dmFkZTEUQpAvMT5cqvnpn5K9EqDr60DZK3CgSux6kYB2ghYa1SkttlfOnGhhaIg6r8i0OG
    q4x/EOMVdoovnCA9qaRLrdGNyVzdLVl8l8A5xQxkgo1U/Gt88vrRVtdExwOO+9g5ybfloy
    8bWpQ0tcNEzMDTCae9U7KAM3X7J4x74pxPWHOxL2J6dAr89e4U1Asyl3o8YvJDqEggmq3S
    9wtTX2H1a+6I0+P18tFHB8mMLBMWsbe9MhaIVfp3MvDPIQejhwx9LLxF0eu/lVnS8XYdnh
    FU3QImJwSqeoI6O1LAyN4kyJCPZUJVtrjxDS+nJcDhSPoHK2efJDGb1JiA8CiIVkDx0zio
    LaL2XC11B8TreTmn1/GPh25xEl2L/cow08MgfRmzSKMsqaC965wbhj+835H5wlFeqdDek5
    z81NRqGZzJeu05uLp9/fvtaW2yz/xVjeAVlj3tvb2cX2YznsT+npFZEfEfq+IFh0ZRxf3/
    BrOSIntKEngnmD26KPcOO+3IK4vAh6TOiUY0lClWrDlokIlRiVyHK+YICrekaPDizblPrG
    eC6RkuJ2WjBPPqyod7p18TvIQXpDIJ3nfwkkXCSmiu5Q3FAOhh5GPneXr7/NvGxyJRx2VO
    OqOqfsnBwiT2AzWZt6rigP2CugynL6CdRdfgEq2BEgLQael41Lj6s8oer9RQ
X-ME-Proxy: <xmx:mrwfa9hQiRqapbSJ6dI5MIH-ze8hOMlstnfgrxHTSqPvCathfKAnig>
    <xmx:mrwfa6_VNYZ_SJYRBYuNbvIvwferlAsvWEsfHoamYWSaFWQH0R79dQ>
    <xmx:mrwfa4p9dJgNPwrrFbe2pkvlQ50Rrw0u0y83fmxbww_1xq9-jdmPhQ>
    <xmx:mrwfayWxDPHxNb_1vW5_N3mPU2UL-E4jw51xhbxEugNz9vCpgswZYg>
    <xmx:m7wfa0OvPx11KOeVSyYPzIQgQ5ZbMks9CeI8qMYOhnjmV0aMz7INOUJ_>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6926CF8009E; Mon, 14 Dec 2026 04:53:29 -0500 (EST)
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
X-ThreadId: A_lPiuIvb9hN
Date: Mon, 14 Dec 2026 10:53:09 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>
Cc: "Greg Ungerer" <gerg@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, "Paolo Pisati" <p.pisati@gmail.com>
Message-Id: <2476b6cd-34f9-448d-8d50-470ece63ddbe@app.fastmail.com>
In-Reply-To: <20261210102644.3643649-2-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
 <20261210102644.3643649-2-daniel@0x0f.com>
Subject: Re: [PATCH v2 1/4] m68k: Add and use wrapper for FPU inline asm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 11:26, Daniel Palmer wrote:
> The assembler will refuse to assemble instructions that aren't
> supported on the current "chip". This includes the FPU instructions.
>
> For inline asm blocks that need to use chip specific instructions
> we manually set chip to the one needed to get the assembler to take
> the instructions and since chip propagates to all of the following
> inline asm blocks in the same source file we set it to generic "68k"
> after the instructions.
>
> The problem with this is that in a kernel built for only the 68040 or
> 68060 "68k" doesn't allow for the FPU instructions. Currently if the
> above pattern happens earlier in the same file (maybe via an include)
> chip will be set to 68k and FPU instructions will fail to assemble.
>
> FPU instructions are a bit of pain because we also need to consider
> coldfire. Coldfire doesn't want the same chip as classic m68k.
>
> Add FPU_ASM() to wrap FPU instruction inline asm and do the right
> chip dance for classic m68k and coldfire, and use it in signal.c
> where the fsave/frestore were duplicated for coldfire.
>
> Reviewed-by: Greg Ungerer <gerg@linux-m68k.org>
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Tested-by: Paolo Pisati <p.pisati@gmail.com>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks, will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
