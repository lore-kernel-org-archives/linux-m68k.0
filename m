Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573696;
	b=ajd/L6LzPLiKz+QhsuKuh1eAERLM+xY+iOmMLoE0NO+kcm4UXPPdyI7xZL77tMnJi8Dh
	 IDoOONjHy9xO65x25+A1nbNjkK/B+1G4IAFn8bVRyiPoFaeKIDSCeRsMmHHdFKQo+esTK
	 R2Qc4xRjHmwb1HAdBWsbsYHMIj5xwjH2IcZ8qNBVnpPyB5XiEOOI/nZtZQN9rSdFN90D/
	 G4GjvjSv5/VcIABxZ5IK8irzk4PnGxQf1ji1RLq42i9uHW98fJWjcQvulxpi7S/X7zVjv
	 IHHbW/HY6OlSpBv4/3pkSP24ec/nUZ/l+d9UKu4bPm2DyYDiSFxFVVYC3gUlLP1c9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6oUQXysLaiPeUhGzOjytV5jBMWt614IMK1T07pGE4Zk=;
	b=NJaQ7E2/hE0hbmRfw6LqL4XfFJmGgp5w7pFnqMhiSfojf5OBs5HJd+7NJ552tRvzJSnu
	 Iu9syxxEjzi8aHsh6erCNq1ILT1590prB5BlUAjwU2K5a9lrA3OJUTK+44jKJ3G6yQgw8
	 mQwoCCWGuV/ug3nGkGTi/ZDrMG9OE+WtG4RFzjtDHXVRf2/2HR7P++/HdFCzqxdn/+Gb7
	 md/8MHKK8LPqJf0so4o1vmRwTORxzBAM+vAE/Ym1/QlnEjzgA7T1AvtSalpUDg4/fcJkf
	 X2JOt0t8FmV66SYn8yrOqWmDxfUTIqxxqI8kZV3GbL7auRkc2mf2JJdkl6OOfYAj0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rdK1y2Xq;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7381F606A321
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 16:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7381F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rdK1y2Xq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 74CEB1380133;
	Sun,  6 Dec 2026 11:14:53 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 11:14:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796573693; x=
	1796577293; bh=6oUQXysLaiPeUhGzOjytV5jBMWt614IMK1T07pGE4Zk=; b=r
	dK1y2XqEKGH35QTcJu4CJJE9+yOze/yXuTB1NiNgdJEvwphSIibBEbZkez/ScQLQ
	LFFq0wuHeRCDCyQi/Bh+n5Xax4H/EZPIFT61iuP+7wNXSWTfLrgdueIXQsMwrenQ
	+wmWB4vUPg6F0jdIuD3QVCAy8eSdY9vHL8ErZVRAIn3kGDnPdwT97jV9ZXfdGjYA
	sEl5AzXGB4YCqUrO6W8IBa39P1MOriDCfkpL8Eg7mZY+EzLSlyqBDYJxDPWUOI/K
	AEqSlMoq0ueiyldpswzjZs5VdOTzEXRSMPmYWoyM6bKtpPB0FEUtziszBScLfn/5
	NCtAS6JWvxESAlhAxAgQw==
X-ME-Sender: <xms:-IkVaxU7lTSYKvtWj0uYIDk155s1Hq0NMZkqm-DthbRNn4QxGHfgAw>
    <xme:-IkVa8bZif86W1dWtLNM3ZXtJ2p2R0ZPeBT4XZ9QDFwZFXW2zxfJf16_4EoGTOXOS
    Fkc6pDV69lOTYtMssSoVLSECOqk8yVC08Lw2vQXnYpQh21q9Gm6Qs0>
X-ME-Proxy-Cause: dmFkZTEL9o/EM+RWLVHq2/2xvG6Wa8ZHz08+keeByVfLcsdtxwho0X9+dM4wEvI62wQ+w9
    hRy5611Nry8ddH779DuHDYbvE/zIOO7a2kQvxzM5fcCufVdV+gaOQW6PSjBSkr1w49ZGxn
    y6u4fAmvt/1ZjfEyFvCJLyxKTfBu8oz+STT/I6j3QzrInlFlU4ebwpj0/Klb0svZJt8pbi
    PSUMYk6vHu55/r8uInxqA1KoX+Pav2WUcnODFp9I8dZWqVYGXvNOA5vFEzOC9lEVPgJ3S3
    24Ez2Wn2dsy1fnpU91W3qKzFagFxKzaC89ADj2DRsjumEMvZcqjT1Wt2kJhai3ZAJUaTl5
    pdJJOHIUqirPwDYwXyKlRqn7aP0AVjrMC4ZaonWqVsj9USZQiJdOcMEWaDgcdE2EudXYI6
    yR5WJSWF1X4WZ4zMVf49Oe3Adw4btRA0a9RbWLPX4O9eW31u38Dahcsj3fyVeFyn/lnJDz
    mlQ4KppCKFNAdXCZ7GgA9Cx5HFY7B19lgc7tvIrU+VMPbTvxXoKlt2Vy0G3B6B31BtqrjY
    LnTIdTMn8Yoq+yaMdtSY/IOCcTVy+2PLQMBeKDFAIyiCawvPmkTfVFQIzkRiF0Ct4PjN/V
    dNLojxmdXoSvoXVjgD3WOn9DnyA46EZO16v7En5f23kWC4zSBLNUE3DSuVTw
X-ME-Proxy: <xmx:-okVayF3A4eNEDH52utfUhtmb9OvVbnYvnIyR1mJzqwRekXUNtLr-A>
    <xmx:-okVa14_oTwn3inX8xya9yamLKs5chkG70w9IfIH7KLkJkE5D5gDyw>
    <xmx:-okVa_xDXCXn0s_R0VXdaDpU8vtftoGTnc8EwtCIS8QDlLCe2CcpvQ>
    <xmx:-okVa8MPOg8OFYBJ97GAau38FobvT1w89INdZHtRG_WTmseokwAkKA>
    <xmx:_IkVa2hbfvThd0cfHICTTRhghefO92vJK884DvMPJroBAxdWFgeDr5IS>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 32399F8009E; Sun,  6 Dec 2026 11:14:48 -0500 (EST)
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
Date: Sun, 06 Dec 2026 17:14:04 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Thorsten Blum" <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 linux-arch@vger.kernel.org,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>,
 "Arnd Bergmann" <arnd@arndb.de>
Message-Id: <751392ca-2bbb-47e1-bf1b-39ab91af851b@app.fastmail.com>
In-Reply-To: <20261205122309.104396-7-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Thorsten,

On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> The legacy UART I/O port addresses are hard-coded in many places,
> including architecture code and serial drivers.
>
> Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
> by using them in Alpha and m68k code.
>
> No functional change.
>
> Thorsten Blum (5):
>   asm-generic: serial: Define legacy UART I/O port addresses
>   alpha/serial: Use shared legacy UART I/O port constants
>   alpha: Use shared legacy UART I/O port constants
>   m68k/serial: Use shared legacy UART I/O port constants
>   m68k: q40: Use shared legacy UART I/O port constants

Thanks for your series!

>  arch/alpha/include/asm/serial.h | 12 ++++++------
>  arch/alpha/kernel/smc37c669.c   |  5 +++--
>  arch/alpha/kernel/smc37c93x.c   |  5 +++--
>  arch/m68k/include/asm/serial.h  | 12 ++++++------
>  arch/m68k/q40/config.c          | 10 +++++++---
>  include/asm-generic/serial.h    |  6 ++++++
>  6 files changed, 31 insertions(+), 19 deletions(-)

Any specific reason you left out arch/x86/include/asm/serial.h?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
