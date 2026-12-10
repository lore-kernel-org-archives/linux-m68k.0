Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942982;
	b=xbPLUiyN4vx+Y4lUMCrjVD99fB5Qw11NnkIdxIPaq8QW2gqM0dPlHsBSVc7h9xZ49gY4
	 MwHb+jRzXzTDO9QQL+1G27VQcPDIwiYe5nzrZK7ZWozsGn5KvBPnPv6q80OstDlh+sRL9
	 Kv1uYyCvP0iEucbnm+21KrelqgJSZPYXnNZeS5wD6LpVDR4x69QADVyT+3DO7XdUQR4cq
	 Sl7Obz0Rod6K50B+znTQ0kGq+NTVjcYEXSU+jFMxFbuuS5GxawXFH0eKGkkIy8tcncuhn
	 iZqKCm2eoj9oBw8jzadmMlgq1O78ixorUiqyqNGX/omZq1ui5V/FCBWHMa0T9ciD53w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
	b=x6NgHADfjkgCzu3UjQYEVa/E3Vxi3A+AJSPii2A8XMZSRPcawF13Hl+TmeEpUa4FA0Co
	 DXVWHFvdEsp0kGS8A4cpekMyjz7ofPwJpYSoNVwBUp0XfWDWM/uBLoGhUkhVbQZ7Eh4lu
	 Ell68/GS8NZmA6nITFJYct51gC5OHm6RTMHYyEOsBTAxXfJyxvat+016zcD+WAQ6hmrQD
	 hAnZq12wj+qQjypaZIgMXtszLFZMUFzkDIxPZnnVJ0h+1Gz7N1kXtvZJaOPyfeqd7HRiT
	 fUMlkT4ZrYYS+h+42KNkYogGCGmSNFmzdaf+KgbmroJL/Jl6wqv6+yflMzFmw4se0JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqgSlGXx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8B5606A329
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 22:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8B5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqgSlGXx
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c50aaad19fbso12342366b.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 14:49:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942980; cv=none;
        d=google.com; s=arc-20260327;
        b=rlw20HXNxiPi2Mb3SCjw657TA9ODlkXAPrnXodF0AmKe5lJh2G0/PBBlt8dupvn9yC
         YYGVIVGOkpiIaDOM2jzM9vTEvON/MPylsJFNULQdAIN2jVMhMZCgQneS8NHnXY9ZuK9n
         a+A98bAZopfSwm9WXKf8JFHWVY7ceSB3pylbQ5WQuxpC1ZVSvnLRdDHJS44CVCHHe51w
         H15DYxRwjTCj/HREv5OR/pQwIXwUh6Y3p2LTEkzPpMDtAPKyft9RIPoEQ54Ifn9v5sBK
         wyF4ULaMSI2NuMb6trv3gAjF5GiQBUopwZjMdfBtHIvPMe0BjlO/dRYBGm9C4xEhZ4Ls
         140A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        fh=MbY2H4Hj9ow5lRFj8Sc/TLad5OBdeyMMrqHC7Kj8jkE=;
        b=OxHkEONdyqZvni18yXQ2FgPpGHNOwhgF8bae2sdnZ1UcNjMS3LQrEk6kqAYZ73qMGF
         C4EuOImq/cjcfyiGpfet+FpJEROI6BDIpKfFI/DkMiKNY3Eh+iMgPQpcwAhvBSh9z8DS
         UKKwNfIkhBb8EQQBXP0Y11BccK9A5AR828CMG2USYQwtQQ5CtlMdSuLkeoZ3DT0RT+y9
         ExcvJ62fF2Ve/WXLOlENLSncZp5AR+ExIoCZaNLtU0+e4oZe+pffZtCN6cGVWBmBEsg8
         eq5VH1GpH318sOZ2u1j1uwrRj3ER6XNjM5Lv6Kc66h7rh1VhXR8jvuLfNBOFnRw9veMr
         5b4A==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942980; x=1797547780; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=nqgSlGXx4CPPIGiYEF7mBHUjqpnvQmUaRxSDImvcoKc8rn+rpGCtxfp/2jttjI3W0x
         uHq0JOSX0RugtYeo7fPGlZ8cp8SquB29tV3mDfML8Qbe7NrXPil3GODnWd+AHdBlDaE+
         RFij3q0g7O1NcXe30MepmTGCl8CSPmeL+nB/Di1bu7LOLuItlS0f0z+RdOMxtrAq4y0+
         7UBGFIIcEDLqUJ1wNou3WxeoH8nkPQ6/Xo3j5VoF6jsU45+UXxbUjmdzeQfiFGe6wrSz
         w6fANVe+k68y488nIprSiuYh3grD5B9pcdDEcwpiqlLAVJpdcKxLYZCxym320dkWHyNz
         jfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942980; x=1797547780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=bJ9Jn0mdmNl/tPSJ7XeMFKwl1O+Iba/aezGPdbbeT3kAFTiepf9I06ppK6g4ttrE5h
         /Dex+tLjVZPCpZvq4A6UHqLtARlMzrW2Lpl77TaQXMixQrZlTxCPePhU0OzFwdyor8DQ
         Ae/CjCPD9CQg26d00QAyk9p9W3iY3O7V/HljmwC1GHyVGezubyK6DKqkobUDmzDlIkSe
         RUslLPOkNsjjxSIaxd/0xQ1dDC16xr1EFVTUGQGACiWzozD7a/rwivYkcOOqVcL3i4ro
         /RQ2G40M62bFylJy5yNUlHWoqF152eXLrRwsTsXqbAcWeiwg/8K8Vyp54ZQe9SJkAlOm
         bBbg==
X-Forwarded-Encrypted: i=1; AL+hErH57l1QRdKE+19U6WL3doEZrctIyrnacBenMn6/ziIFLFaoHmYqt5jdPh5X0KehxNyVmS87hSfSDzRX@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHJhz83clnWMSu48+4DaA2RZKXVc803HLCjK6GV49jlPZkBXO6G
	0mrgASdBAq3hnNtTj7FEM82sfwN7kd/mtAtlcCqFJPhY/FKS3na5JE2srDk+nj/RslWFrFoDdWP
	kZbs2FlhRle2HkBYaY0ZFOI03xhv628c=
X-Gm-Gg: AZFdTZd84jGPMs3SM0iETi1gaXnYf4q+pxy+28RZqudLjN9aJnFrNl1VIE61BCpajET
	C56LVJk8BpAp2iz+FpJkgnbEo/jbMfDcAWWaUsbUCODUPfyhB9qIEyVtHzcSqV+Ld9P89G2DnXQ
	zyN5bOQiWmhzD68GkIZqZZmN+B3mKsir+cE42VcaRuCB4/2iH9U7NlS3ktspHwiVszXpwCo/wAh
	ubXGAtsthvGfb6dCy0ZByelQKTnZ0zk82FdcSsKlDw+NjNJYoLuQ0jZu/Qje+lmMk/lN+rQ69QS
	vujE40agdKoLMkI9hYpPb9jF79hlcsr0HA10eF4jyFv7egeuLz5wKy/PptU1Xm43RXldgGhXi5+
	zflXBGzpFm0JHynFL76GTHZnCSFxAOrFKA7zxFFXLh9F2dNxXw0JVUy8X+dhVtRTjUXquOGqm/K
	llyrKOJRb4wxtRMflxnc2huCo=
X-Received: by 2002:a17:907:1c82:b0:c55:46b8:c9d1 with SMTP id
 a640c23a62f3a-c55d10f85bemr47532066b.10.1796942980061; Thu, 10 Dec 2026
 14:49:40 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org> <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com> <axfcBLWiTMcctQod@kernel.org>
In-Reply-To: <axfcBLWiTMcctQod@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:49:28 +0100
X-Gm-Features: Aa3M54o1TzYEUGlOVPHsqRQDM4rBSetWt9oeCU_J9o6G3PpKS4ArjIGHfdrs-mI
Message-ID: <CA+=Fv5RwQ-F4DH5p=f+tKvoRoXGCZhGXkzxQ3ONbqaNAqzEyQQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd,

On Tue, Dec 8, 2026 at 11:29=E2=80=AFAM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:
>
> > Could we keep the constants out of asm-generic/serial.h though?
>
> The constants can be used in many other places, I just left them out for
> now to keep the series manageable:
>
>   arch/arm/mach-footbridge/isa.c
>   arch/mips/loongson2ef/common/uart_base.c
>   arch/mips/mti-malta/malta-init.c
>   arch/mips/mti-malta/malta-platform.c
>   arch/mips/sni/a20r.c
>   arch/mips/sni/pcimt.c
>   arch/mips/sni/pcit.c
>   arch/sh/include/asm/smc37c93x.h
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>   drivers/tty/serial/8250/8250_aspeed_vuart.c
>   drivers/tty/serial/8250/8250_pnp.c
>   drivers/tty/serial/8250/serial_cs.c
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>
> Best,
> Thorsten

I think my last reply to this thread misfired, it never made it to the list=
s,
sorry about that, here it is again:

I see your point about other platforms using the same port addresses.
For Alpha, the two Super I/O files already call them COM1_BASE and
COM2_BASE. They also share the IRQ assignments and parallel port base,
so I think Arnd's suggestion of a local header fits those two users.

If Arnd moves the table into the 8250 driver, that takes care of 2/5.
My preference would be to leave both Alpha patches out of this series.
I'd be happy to take the Super I/O cleanup separately through the
Alpha tree. That also leaves the rest of the series independent of
my for-next.

Regards,
Magnus
