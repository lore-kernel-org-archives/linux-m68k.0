Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629177;
	b=gVgBz4OlSKHp4oQtrKFWApY1FDe5Zzxm6Z7EE/9ZH7n6kAoSB/MhqEpuxSbM/kKwR8tq
	 crq/FwGpZWt02BoB8cHnHtH1MICWkre6Q+yASfwPWxYG0rbmqC5JeF09rUNMiN5x32HcL
	 Qus5rqEbvUImLm+dgeb5QPYpPp1xWh5PAko6jKp55jAL5ahZZ1tbGSb/sIvFwUyFhrLZW
	 bOe9AwLHi3tfekAwOBwITLLsX3JAMogbz3K7DOrLpNu5XMwlOLEDRn2LVtn9v+MwPJ0/G
	 RGUXeFm/qKgKyGARH3eq+NJZStUNUTbd2Zm9Q2dl3Hkcq1GgcEc/yAOTQ2EZr9fA2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629177;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=s/4qQj+CMI/etfjzHliB6DGtLtRkhQCcMKOe4BN7WW0=;
	b=aY/KxlJSFF0DvIu/3ey1HtLPNLsZTjMqaGCU6v/dqGg6mq3aXmC1tQeAcf5KGLCN4vu6
	 0bTEPK4a5vGfqG4o2n0IY4RjgYw5F6U81YJ8rPNiq8ayAWZCLkRNgVlY3JzEkQHBQrCrg
	 xGVUDRITIQMwXZGPVmsn7ymdHC+CLGo4FvRJiH2zfzZwxKwQYXvLmP3REQ2MHHjyrXwEz
	 suplUis9/OQCz3BPEXYAtiqaw3dvnwQmsJmi7uLV3pUFnb/SyFI+PnVz94m0qYk0pIfzB
	 ZKUjxlxyaqMbrjBslcoe7crXwSo7d+8y0ETscKSlRN20R+uKxkTDXeYRY1B08ScStwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=aoJ6Joz5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0uasApb8;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33BD606A31D
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 07:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=aoJ6Joz5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0uasApb8
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A001F140037E
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 02:39:35 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:39:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796629172;
	 x=1796715572; bh=s/4qQj+CMI/etfjzHliB6DGtLtRkhQCcMKOe4BN7WW0=; b=
	aoJ6Joz5Kavce0SVpvNTqduxL9W/uBtZv6WzL5zP+bp6fg6UqWAkW1NXMStRK+iT
	7hFysjq4b+Nu/jiW82bfCDcmuAbnGhDDnYgOZ5MoSg7rhReYdrI35kauaQW0rMLU
	SGkJf2nhEDVa/2/TyE3H97JRErtQ7Gx3ZPadmHRzswucROtNALjzmUOx04FU7l0w
	IQ+lgq8CBl+qH8mgJBZkMd0bPIAUoFM4JpTNPPd/O99ewUAphKKT78lZlbKZP/38
	7lNxniKIwXPA25BeO3EMcSQggFswgCvcRCwIIpgL3x29TpW145BnKtDpGP/i4wDd
	hz1mHQMMP9q9yaQYiE4cGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796629172; x=
	1796715572; bh=s/4qQj+CMI/etfjzHliB6DGtLtRkhQCcMKOe4BN7WW0=; b=0
	uasApb8CpEjC71tREYqmihvJSB0VLsxxmmm57X9yNIy3CRWPfHWQd7WBBHhFpYFA
	pYHByH++LlVLMQ48wcT3/4IS+fL3zbjiTyif81ueigQtfXezBi9yeuToyc15SU+u
	Ck4T+6CTquaXJZI9x1lrRAy7YCtUsUummnS0Aar/EUMBp0BB6pFWsEcxOf+wQxv5
	Q4wEC2VdGOcN6xwblra1PrtxN4KEJkSz4cN3rqlH5TYyd1tI4ZCUG09+dnJN5sAl
	XyyInH//x/P9KyNfCp+wHZBJiWXTn49RvUdrCfK3lQF/RFAQxOp+LjSGcZTjux0K
	btg9V1beMaiVOk67n21+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796629172; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LW02OGtAbGlzdHMubGludXgtbTY4ay5vcmc+;
	s=fm3:rsa-sha256:bmw8NKmzfa4T+uCMmGao7KuGUiE5zO07pOigZ2oQP2hsnnM
	I72A5fMbaoTdVLx4OJuODDCc4xfGwmLGU8QzogOhe/L/4DsOYyQbTgqCJcgjHobJ
	RH+ARd2FRy4wXpxHpNonOGNckwKvAPZck6V8+updERGLjh8OyTMW6iOml6/pKoq/
	FQPyrza3TnPF0qtbyTeCjkZeHDMfMB63ypxCnek8c9mGe5bYyj+ya9wr2kT82KhD
	aUZbifPYvzjtXci+182bkXRKR5Gg3FI3c0X8mlluoDuEugoqAZs+Y96axYkGmCHe
	1q4aK++RwpFL9NHfXtY53hBzYRJ2VRXsBMyGpng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:D5IDHGbKUdx4fGN9j4BeQSg1nkYCRtzjImqBrcPKZgU=:KFqY90y/6gExEx7CvQQOatgT+97g7To11cC6lwgKuNI=;
X-ME-Sender: <xms:sWIWaxs84I6xH2-3LiZ1FW3RwCaHcgAQxc_kxEBAYD-JJuHlcO2Vug>
    <xme:sWIWa1St7PkVUlfp9AKNhnARB4h5R7raBe9zPe_2ekizQDQY6OBfwmGIMnDGe1qK2
    2jT0T4XB7NZ0jh6kJquyJ5uCJJ_K29vNLxrV5B-yw1SgYohnf9js32h>
X-ME-Proxy-Cause: dmFkZTGUvszCPYgrpNos/IOWiqwpD7pa04d10WrAm7RnuAnDc4/gtXA3f+JOEtGPzCQOey
    6tDh5cmt/5jSrRxpMmjb2TwUx+POFzOeYZTut9SCie773jcrcOqMF4qWmXJtZOVRT2iuEv
    dc6/mx5TcLGVugAqQsAOp/cbszAjdMEETuzsRgH3bPwQxjv3jAT5fOBwH2ub7zqH2GHoJe
    aX7ss5po5DhmqFqA381YTF12mgFeqD/tcRZaR3ayo65mqBjR9Ec1kI5MvUFEF3ccFuLuBd
    gWmjLwgG3zSjJpcnyv9sHoz8WM6CevsCydXI80JLsYkzrUDTz2ajlmhY2FOVEZSpmhjaKo
    8+aS9pxXWRxxZxNHDexG1GgSOjHLuy1DZmebXcboggAVsaNq792AcdXkDsDvOGu6Ga8H/q
    fVMQTrTk39ghR4YfXsMuyA0s/n6SSgjEVBw7mUEZoNCqPnwypHsv1z64xZB7xMIheepvaJ
    68hEbjw08L1XCIMO1NtKwhWSxKQbBI2srdQHlliWdjeGEEjiUWJ6GNP2IczG5gLuBAXCfi
    VDUENB67ks4zRF1pY1HODhdM1kKxvnCRDH5kgmPAqE5vKZMNKwPMzBe6xgIn0N3WHFxvz3
    zja+ThGwv+MY9MOX5oe8zdi045yJmHxtDHhmyVALsugTl15dIJK1x/KjgWYQ
X-ME-Proxy: <xmx:smIWa9NyNwYPmZEa4_f3RsjGBKcZoHcYbkERWgcBE98kYgD8Lrc5kQ>
    <xmx:smIWazB3vnsJhlIE21iMJRfZGVI3BwGJQFwAyqPZL1jVR_ewgG4OnQ>
    <xmx:smIWa263i6vC6f8Vu9XAKpOZeq-RT-wafz_HdFTERmBJVT4a3uhniA>
    <xmx:smIWa15ltOdHsM66ulFBeN0zQ4Hr71yWwvyAAtIM9YypN2cDtHWGdw>
    <xmx:tGIWa3yInDKL9aHN3xT0ig8j9Uq4AnJMh0UmcKWREdygl1DgHzmniU7F>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1792632A0099; Mon,  7 Dec 2026 02:39:29 -0500 (EST)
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
X-ThreadId: AaQ6nIyYvnaw
Date: Mon, 07 Dec 2026 08:39:02 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Magnus Lindholm" <linmag7@gmail.com>
Cc: "Thorsten Blum" <blum@kernel.org>,
 "Richard Henderson" <richard.henderson@linaro.org>,
 "Matt Turner" <mattst88@gmail.com>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-alpha@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>,
 linux-serial@vger.kernel.org
Message-Id: <d6308de5-94fb-4844-8521-4aab1bc9cd64@app.fastmail.com>
In-Reply-To: 
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com>
References: <20261205122309.104396-7-blum@kernel.org>
 <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> On Sun, Dec 6, 2026 at 10:21=E2=80=AFPM Arnd Bergmann <arnd@arndb.de> =
wrote:
>> On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
>
> Your patch applied cleanly to my Alpha for-next. The Alpha defconfig
> build produced vmlinuz and all 54 modules. The compiled table for
> ttyS0 through ttyS3 was byte-for-byte identical to my previous build.

Thanks for having a look and trying it out!

> I found two things to fix:
>
> - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
>   symbol is SERIAL_8250_ISA. After correcting that, I also built the
>   full Alpha kernel and modules with IRQ autodetection enabled.

Ah right, this was part of a series that introduced SERIAL_8250_LEGACY
first, so the symbol would need to change if we want to apply this
patch on its own.

> - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
>   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
>   built-in jailhouse.o references serial8250_set_isa_configurator()
>   even when the 8250 driver is modular or disabled.

Ok, this also needs to be fixed.

> On x86_64_defconfig with SERIAL_8250_PNP=3Dy, the four legacy ports are
> no longer probed by default. Is that change intentional?

We can probably go either way here. I do like the idea of not relying
on the legacy probe on 64-bit platforms because they should all
support ISAPnP and ACPI and we never allowed legacy ISA cards on
x86-64. As long as all available ports can be reached through
PnP, the existing probe logic will use that information before even
checking the hardcoded legacy ports.

Not sure what corner cases there are that might break, e.g. if
a system has both one on-board ttyS0 uart and a PCI 8250, the
PCI port might become ttyS1 instead of ttyS4.

     Arnd
