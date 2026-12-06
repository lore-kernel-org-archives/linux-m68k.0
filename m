Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585180;
	b=r4koymi55PQUvDLbdaJSH4ivl6o4hV5cnxO0g72nnTTRIEfDTvTG4aaVuDj8mFz2eByO
	 uDbaezX5ziIxQsls5x3C/zwIxljOE1W84RK0/c/BLkVDVi0InVoRgyuglfzXUzhMLzQMw
	 t7Uqf8h5pEttx2uBK/juTH1NOjZSNA9+fun8HPUDKusi8KipH3DkUnZHW0UTuvOwCnJSC
	 T7hTmXSVs0J/gXQe2Dm6nWTzBfZ94kOQsYDSf/GV+CNHmb1NAnai7RTI8iv8V1WyRlJ79
	 RcekxOcw3TIM+uwfjItebwih3vCl1IYKAAHU+onHJC30ng2eWVT8QvPlZeO5RY4LgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585180;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jhfjyv6A9CQrC5hOhsMfuP/wVno0pFL8VrUPKppRLFo=;
	b=KHnEaOPJlAI+YupgBMU+KhGpLTlSj/2QVveOfrk3h1OaC2ti/Hs6ltSiAaYLvSfdTkMa
	 bAjl2ePmHug+XpMlokx3/l3qdzyoNv30EC4GP47b6XOJHSW9I86ELPVUobQc7PoCdX3+c
	 hoVV+U+No1GMbxzvP6344sGo5Wf9nHs1J5wd95uFKCv4UPCxPTxT4eRWO6edtA9pw6COp
	 9R6itCFGlkWn6U7a+hacjhlw5vRJ03YdjNGyBC3NBJVuJBUrMErjmW4HiOaJlbMWi/8vR
	 O4/xlYXqkyrdOPriCYZMSfbzytmeGV2i+gMDkcgXV1LB/fPXYKvkwI2iNh7GdOqGgzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1HWieo25;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C33606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1HWieo25
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C7F1513801E9;
	Sun,  6 Dec 2026 14:26:18 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 14:26:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796585178; x=
	1796588778; bh=jhfjyv6A9CQrC5hOhsMfuP/wVno0pFL8VrUPKppRLFo=; b=1
	HWieo25aTFQPl7oZtRIOZq/k74q2RXaKmCnw192PEhSyPrGygWr2Gho/BeuqiWzZ
	c/Mds2WGPNdyZn1Ghr/NYqQGtriXQEna9Cj1B/G7UnwO+jvY+bGqKUgYYMsKZT9Q
	gHqZwl2mjB88J5fJnkeF3yevv1DrdHKDmnS0AqEKompWP2dOOExu6mULvqJef1xZ
	2lScTSND1FhdIwQu07oaSWHCBZ+M7GJM52Msh1UntyL/+BQPeYnc2oupTL26J9PS
	jdAmG+qbZFL3X71LZjYc0lLhBVCsjUqEBhz8JzqImWJoZWCYa6TOljOKzhStEq5N
	3kGP/xL4n2lIfVekOly5w==
X-ME-Sender: <xms:17YVa_rlHvdbAF6U3GBaBW1xiPxM1QEhrD-giDvXK9nk7MjB0e8s7Q>
    <xme:17YVa0dbzaTggT5xE3SPlLEPfHi8Ll9nTuN6o30e-a00kD5doibZNl5AYm0a5taJp
    p-bGX8SVJbLpF6Exyg5n_r9FJEE3wnbEBNAPZV82BTykHLHvnrbv1o>
X-ME-Proxy-Cause: dmFkZTEFmMvHvx5LL4jIP6/Mt5KNIhVwsXsUQ7mUSjwUUbUXZBMlFxm8Tuyy4KeJS1RHAF
    1ARFfNFh+XU102zJwfEXiHqFbvLk4sF+pasf2KpOwkSG3vPZdqd5VnxLTfg5W12jv9iiuw
    eAI6WOM3zkaIw7th9d78ECx+TTnGaY5y5+rXGD4zWanEkBA3apa30jJ41nfn6St+gs9mVz
    XQHWrQYIadpftLJZ1+dqOi4v7dFwnDGJuYEbKULI7cGczjIoAv+jjw9TN2uHcjtq8mAwj/
    eeLlQpglT2iohLm7C2J+pm45ZRujb9YHIXiU2d7nXUf2kgQje7auRVxodu0s5Xn2PjBCbn
    74MJD4CeaG+n2x+2dtjnLEGyLVHWKxgVvi5fWvmhEqMtonOWSr5qRKMIt6WoZqpkTG778L
    3y7F3mBn0gszrwztgwokWTWHtQhT0hEDZfrIkkE5cXlk2rKw6HXJeKGCBGqN0JFvKXq/rX
    rhwO99TpFOfRTNGq22obiiJAIyCktfxopsPrptujRkn00UT+5BDmHDf+KhiDdmKA/U83t1
    zpnDFyiTERYMikD6BL+lLFODfDCs6D2K3z9Ds71j5lCiOaUsKBJioQZtRDWyu8ZmVCHsZC
    St9SfbehXhNBCdBOQEEdW+w40gx5Hs38kLoouVGi7nT3kdKuphCifP8fhazw
X-ME-Proxy: <xmx:2LYVa4TCdlsstHKmr-EY7roa8rff3dn1c06lAMnZT_QrHNUHB9EMjg>
    <xmx:2LYVaxO4mbzXnDw5NuivZQ22ZHsX_I_BYoUaz4yowpJ0Sd5k8dBPbg>
    <xmx:2LYVa5WFQxzACfN71NR2AJM4PiFP0EtTvDlx_gvv0km2jS8lTnf2yQ>
    <xmx:2LYVawelTCktSao1tka1yNkQXMI68c8Xp9tdSAQ21OcD9xsLMVYRfQ>
    <xmx:2rYVa71EmjQhq3pyHuhYUigtX9vzLv_1o80Q6IhNYI3PMYOSgOmtvpua>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8CE44F8009C; Sun,  6 Dec 2026 14:26:15 -0500 (EST)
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
X-ThreadId: Ai7BhWdQCPRB
Date: Sun, 06 Dec 2026 20:25:55 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Graeme Harker" <graeme.harker@gmail.com>
Cc: "Finn Thain" <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Message-Id: <9327edda-202e-4c89-8231-8cc29d577c9c@app.fastmail.com>
In-Reply-To: <20261205082807.1348564-1-graeme.harker@gmail.com>
References: <31cf41a9-a2c2-6ae6-b12e-50e54875d0d1@linux-m68k.org>
 <20261205082807.1348564-1-graeme.harker@gmail.com>
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Graeme,

On Sat, Dec 5, 2026, at 09:28, Graeme Harker wrote:
> Finn has measured the patch on his LC 630 (thanks again, Finn) and has
> left the remaining choice to you, so here is what I would like to send
> as v2, if you are happy with it.
>
> His numbers bear out the udelay() half: every udelay() is longer than
> before and close to what was asked, the remaining 2% shortfall with
> interrupts off being calibrate_delay(), which this patch does not touch.
>
> For ndelay(), the patch is faster than the old code from 100 ns to 4 us
> (1.17 against 2.49 us at 100 ns, 5.63 against 6.07 us at 4 us), and
> never short, but it has one real flaw: the constant 5 that I copied from
> x86 is 16.4% more than 2^32 / 10^9, so long ndelay()s run about 16% long
> (46.9 against 39.2 us at 40 us). With his loops_per_jiffy of 107776 the
> patch's formula predicts 46.6 us there.

Taking longer than requested is fine; returning too early is much worse.
Simplicity (and similarity to other architectures) is IMO more important.

> For v2 I would keep udelay() as it is and change only the ndelay()
> constant, using shifts so that it adds no multiply:
>
> 	static inline void ndelay(unsigned long nsec)
> 	{
> 		/* 4 + 1/4 + 1/32 + 1/64 = 4.296875, close to 2^32 / 10^9 */
> 		__xdelay(nsec * 4 + (nsec >> 2) + (nsec >> 5) + (nsec >> 6));
> 	}
>
> That is 0.044% over 2^32 / 10^9 rather than 16.4%. The shifts truncate,
> so a very short ndelay() can ask for a fraction of a loop less than the
> exact figure, under a nanosecond; __delay()'s extra loop covers that.
> I have checked the loop counts on the host against the exact figure for
> loops_per_jiffy of 17792 (my 68030), 107776 (Finn's LC040) and
> 170000000. As before, ndelay() is good up to about 250 ms, where
> xloops * 4 overflows.
>
> Short ndelay()s still pay for the 64-bit multiply in __xdelay(): on the
> LC040 ndelay(20) went from 0.40 to 0.61 us. If you would rather avoid
> that, the other choice is to drop the ndelay() change altogether and
> send v2 as a udelay() fix only.

Avoiding 64-bit multiplication in short loops is definitely a good
thing on m68k.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
