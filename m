Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582709;
	b=lOkJsF2JowWBVMjL9gwAIN14iNI1QG467ufd+XNfk2QZHqQn1qtwJ6h/kQu8db5204vp
	 w9PBqBCLD1aWF8BkD/WE92ej3F+fcM3hisyuyYlbh918XiME0iqLgmiIzkgz06M1wxxg3
	 puW3hyaw2Lv1842nXoC0KaHiskz+WbgIDgvfFWpaE314AQiMIymc7tm//s+Sh4cv+/iS3
	 y5SMSPjcRC4u4eMyR1c+gp9tC9TWwb6DKXnbHIoxOs8CFwenH64Ms5hViG+l5WiaCDRiO
	 DPJoedwYZmIoA9pQTsZg9Rk8emrNYCGfI1jNo0fTfqvwcxIqlGGZ+Jy3CAy9o/qWZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582709;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YbOHwkHxfJ3bTM/CfB2rjrAf2WFQAP5itGxA9F9YLEo=;
	b=x02V2XhaRaaAyFX+wpJ3KxqBKiPkUY9DGF+K4X3nr91GWBfsX1GdiSqI9IHtSsY+JSTL
	 GFFXwWWolUEybSdG9bNeaok9dr9uJ+8z2Pn2OKMsuzbSwXkc2E8ECSn8Cfm3CGg4dxntK
	 aiPPiWrxKOCO3wWI1iIS1aFManasnAz4QZWUAKPmTPlUA4yQbLdBHSXAkyRiPqHmyPksj
	 nqb4+b8LG0oEWhMdcY8fz6w0FNw+n/29fTwQEWRjWnsCvlai/G12QK0fTgZtKLUxqYVBE
	 Sb3CNzdSf5dizwVVdVZsW7d2Qxzx6iMXhKfhgW2cfL9VmDLg7vzjRMNsXh/qEAKnXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBOv6TYh;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F76606A322
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 18:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBOv6TYh
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 54E9913801EE;
	Sun,  6 Dec 2026 13:45:07 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:45:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796582706; x=
	1796586306; bh=YbOHwkHxfJ3bTM/CfB2rjrAf2WFQAP5itGxA9F9YLEo=; b=O
	BOv6TYhp3JdKImzY48CcF4RyjsFuGQm6QItOXHevJuQVsL0CwXhIdhb7o/Ibw9Ez
	UwaEmTcRukzHLhfI1zT4QJBTls9X5IvXz9e+87SvxplR7JPWGVdBSe6Yd+BTIoCe
	v17ZmM04UjSNWt+lQwWXqCXxMeKsd1M4Lt1eOgQ02EVSEvvrapNHXTx69crBJHGD
	LL8DViqyz9bIDNFpRPrv0f8slHMGWgg9POw7w/J1XrKLQqzsr3iikz2xQ4u3zX2T
	0KKJIiN0Xbb/r0lrSLUqYnOJ9ATCPbSaJuu5OreMKZCn1vGo9JlR/tJZ+FQb21uz
	ZM06l/wQs4X8Oqx5qVf9w==
X-ME-Sender: <xms:MK0Vaz22oup_HvKVsXx5CpDt3srLxcZZZ_L2qW8loJBCyT7yOJiOMA>
    <xme:MK0Va845zdhMCG7dM7MID-ueEUj-g8bcQB9pRbf29FDI_VxY-zrKtYnCRQowHPdBJ
    VX4QKbBh5Ef19JUEpEDCTIUu9u9Rrs3ffG8GX75UDVLQpW6YX6RHQ>
X-ME-Proxy-Cause: dmFkZTFai+oLuMtpbj35V3Ki30NQtrOSpuhAG8yDJ99b3Zp8Rpl6JYuiZrAXOMvpPtO/cO
    OWiRFvXYsl7HWewQ4xaLRQxssYel5bEIlXvvzjxZcRLtp0jRB+9qVc0B3PeB+Pma4Acc3R
    IY80xurG4ISAy6rT5kRtLg1v99zVmpt1ASFiyki4rM5P2gADwQutfrPqiFPFmUfV1nWFJ4
    5QUGpl/w2W+N92h3R1UCxxMPws2phFWzRuNc8pxpCmrFrL/HpG2YO4MPPvan0x9Jpm1H8Y
    SITpW8Pl7ybWmMSY6xJX8EMysWZLyV/ChlpMZLOAoyuj6EeivVhnuU+MprEQkEEJo+Xsau
    rbOIo80QHBEMdoYUWs/9z8cjh8qo9/TJTF7bXt1XqN6Ob5oJ+/tOfjko2PK5uaK0rHY7h7
    24w+mbtqjyFCcyE13BuQAWtT3WrvipFFWyATHaDMUlfd9oxMQQ0J6z0gIoArpBnxR0DQAJ
    TfpbBanNdAqaZ4pEXxEcKz5ocmYc2Mkck7z3k0UzqM3l2BB+f2m1ZlrwFtWHe/dFdDTP6D
    bb7I1bUzXBiGbRf/NGPU+YmkUB0yVl6/xVxvLS37TyLLjk+aD+nJqk26LJ0yX+fuckJWTa
    IvFFNh+Mi8I8O3GMnYlONQW157B1F7Bfj0+F74nVnRM+Yy/B/FZGwuoRZeGw
X-ME-Proxy: <xmx:Ma0Va8-7pFqIqPEUrfsYhlB0Hde1jmlvQqUg_uawgVtm4Gov8-wMOA>
    <xmx:Ma0VawI_Sox2wIljOx01tx8rOOl_7S13x2iu3BaFUeEp8nQxDPWFcA>
    <xmx:Ma0Va1iz-8k0GqQSbpXJPgs8yUUgLNkWQial-3uRqEI9vIgOinptdQ>
    <xmx:Ma0Vaw5TmeONdn1zGIiFg_ClxhJ1arm_9Wmg3dF3qeP3H1D8MO4Qyg>
    <xmx:Mq0Vaxm6CdOOD9ftguKkD330yfIfcYWXVy2JKuhAtfhL0MgKzaVaZ2Zz>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 586AEF8009C; Sun,  6 Dec 2026 13:45:04 -0500 (EST)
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
X-ThreadId: AY3ysDcD1Jh7
Date: Sun, 06 Dec 2026 19:44:44 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Daniel Palmer" <daniel@0x0f.com>, "Finn Thain" <fthain@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Message-Id: <9b4ecda5-971e-4e9a-b4e8-1f22c83346c2@app.fastmail.com>
In-Reply-To: 
 <CAFr9PXk=FT-=pReEe+xiY_hfYD9B9V4L12O99cJN1j8uSEgVsA@mail.gmail.com>
References: 
 <88e752e0bca92c7b65533cc1b334052dd272f8ef.1790842086.git.fthain@linux-m68k.org>
 <CAFr9PXk=FT-=pReEe+xiY_hfYD9B9V4L12O99cJN1j8uSEgVsA@mail.gmail.com>
Subject: Re: [PATCH RESEND] m68k: Handle put_user faults more carefully
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 02:46, Daniel Palmer wrote:
> On Thu, 1 Oct 2026 at 18:10, Finn Thain <fthain@linux-m68k.org> wrote:
>> Running 'stress-ng --sysbadaddr -1' on my MC68040 system immediately
>> produces an oops:
>
> Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
> (040), Eltec E17 (2 x 040), Amiga 4000 (060)

Thanks!

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
