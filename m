Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774862;
	b=xYqHitQEj501rlr1FCKJ9Wep5JDQIPjE6m+z1T2mcqd6vZnoYhP6P6Sm3Sa3goCAAyd2
	 CLCMlRc8Qr1YjAR9MJc4wNGsCXHJK7JLnfoe13isMfu754GbeidUkbzZdENkx5b0OCZoW
	 7XMwpJXh32OL5cDh6KxvyVBcI3wf9wJHl2EJL4FYA2RfG/AT9v8vcPx1OBcOsOkd+1vaF
	 0/ctn126g03XvA61fwcrulwiVYyWNoh+3189HijcH8xZOkBRItrHl7DtreMYvdutg2zDY
	 xKPdMmVRqfMRg2rZB8cZlNQLy4OIRTMHUm09hdtycGAeLYJgkDUQAcEA3gDwBmgee/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774862;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A9EAJjTtrPqV1Iburs5mYFlpFBVClbX9Y6K3/z4nBjk=;
	b=omwtkCLqrpD9XRUhlgo+5pDLofwqCE75feZYXA8hlf9scQKoXP5UkWXtrFlXZJfqq1lJ
	 60ZcO5CcRwYommjY49iBFYZPOYWs2DYbTQ1YnC4HSpbDDTajhc24DvClJl0ULS66uB+Tp
	 5jagMQN7bViTKTz7g2pj5LDbEXMxmtke/jFP0aoDHGn8mHSL7jY80ELPERoFt8yDqC4H5
	 lycAZZSeqc3bhtQFCAnKduFI3GS9nbAskOu6MFSLCvfijeSjDYdVCnK9MLLHWdarCAkwc
	 7pmxqCiJpFmRC3IsQ75DDCvG1TKuvgfXsPawr9nShqqioBW0T/Up9U20vBfy9z6mH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=polyxeno.com;
	spf=pass smtp.mailfrom=polyxeno.com;
	dkim=pass header.d=polyxeno.com header.i=@polyxeno.com header.a=rsa-sha256 header.s=fm2 header.b=TK7LBxir;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="fDpRrrv/";
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D82A606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 03:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D82A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=polyxeno.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=polyxeno.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=polyxeno.com header.i=@polyxeno.com header.a=rsa-sha256 header.s=fm2 header.b=TK7LBxir;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fDpRrrv/
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 4D9561D0019F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 22:41:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 31 Dec 2026 22:41:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=polyxeno.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1798774859;
	 x=1798861259; bh=A9EAJjTtrPqV1Iburs5mYFlpFBVClbX9Y6K3/z4nBjk=; b=
	TK7LBxirLtxIUUz3DOT68rcLukRTVSpvza76xl7I3X5JnVT+kZkcasRHFsPwIUyY
	1qiJA7EL979e94wneg/SbYXUCpo9FYKbXM9oanW3z8OJ/3wqYO9XQZcYNRCmT8m0
	S3oiZ2f5Zf0ZMsoW/8Eu6Cs/h7CRxPhAFlgN6CR6wJWIzTPntmwjrB0xEeOnhbay
	VHkX1yiwvyViU0HwGihMMbzfF3i7XwWmdmZounnwhl76WxrcRlhR9L/YsIarJkGh
	xLPFI8snhjnbhg2zkPDXEr/i8UdD2/DecGqnPY5cudMG3Ghwq717Cn5FrZdGirY5
	btOS3CadVaEr/tNdvYnSng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798774859; x=
	1798861259; bh=A9EAJjTtrPqV1Iburs5mYFlpFBVClbX9Y6K3/z4nBjk=; b=f
	DpRrrv/JxXvCV1iVEEgBleA0mr77crk3uZszrLqqNomWk8NqOZT1hVSdTtPQNYLE
	6M7AVf6e4jq1Kh8o85x+T74+wvPhYLF1wLPP0BVT5/AutiDJpAdvoalBlTE6PMrH
	SX9VC+A9CCJ247l9mrdmRa0lM0cnn8yj1Jy0JePBti6ikpjGUJJOf2cjkx9G5qjB
	GmUUX52XOL2C13f66IyJH3WQRJsmWBb/+AOx3Ya+JNUW9PP2f6ISXXUhDU6OZoC/
	eZodI1L8e4hY/gGCuoy9Bes0tufNJtm3GXPVDRfsElmgev+jwcxD6vJzgNUQDwOH
	P/RujWwK3g1sAHE22bYyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=polyxeno.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798774859; d=polyxeno.com;
	mf=PGdlcmdAcG9seXhlbm8uY29tPg==;
	rt=PGxpbnV4LW02OGtAbGlzdHMubGludXgtbTY4ay5vcmc+;
	s=fm2:rsa-sha256:zcBnQ1wbtRwYXJHnwBCuSkSHY8bInE16SN0ehL5BOihh2pp
	EZ9sAd+Eh2bZhzxI8uIQHGAnrVVRTOx6L+9oSA6nY5H3wBSZ1PZN9RNbkZ8mOQNv
	Zu7TQNj0JAWK1UPdPuNmxm2Uj3mlAvFIP621wvE+ILDZOCDNZbt9K69u2AZLIY/d
	hwknbtCGFVKWWtifLjBYltlqLGJm8BcFhh2xomTE8d4XyDsjucFDRD/i2fxy3NqX
	K61EoG2NjFKOWR/oriC9GIjSLzWxRJY9mXxdf8nnn9pJMbvHY7L+jV0+w5dd2P6g
	+n2aE8DOCatuQib6DAdymTs08XToF0n6F09Rozg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xX9P2DGwaCFOH+SQ5GCPAptcDbTdREu/zWZ39LyDmEk=:9DxlYgHHLkpEFBpFoeRv9DEDjGsUffyTyJtX/QcyhSo=;
X-ME-Sender: <xms:SiA3a1y11mOC9mtkX0VwmiPhk1fAlZJRlfNjXROf9JCC1hYNmRMtdw>
    <xme:SiA3a-lPGUaXeyarAfIgDm0_ijivroomRlvlAkehEngYLcb6jcILaYifirkxrUUOU
    oinQ2_nr9jF0QkIm1IzUG29LcpU7nRju6SKFiHjtswEXck7zIge8F4>
X-ME-Received: <xmr:SiA3a2kr1LXS0Kx95_IjxT_QDVimB7MIMq4Tggf9tAzj-t_e3fb0UUqHRBWSX1mDzER1xLtvfXivty6snoFvN_YHGoj_MtExiDcsHM6edg>
X-ME-Proxy-Cause: dmFkZTEqs3jqIerdiiDW5FYvQY8XaGHMyTtuhD0eeULL3Zt53B3Agcoffvw0YyUZ5qhXlC
    eKYy001oIOzzaH57eiBr9RSe1zjaCQuyvhqc74/ZlmgUlvNQA9WMv52Z7BLOEtb3u/O/Bi
    nxEcvLpCdwg//bSpaG5LUazYBPQXxtS87Li1InfHt+Drsns+l1Z8E0a/dDLDbAWPIEgzhd
    EzxyxLVH0c9IY46uzn5GCkidmMQD/cWqOrbnoVvZf1OAIyAvcxqoVEWEdGKVnseOVLk7oS
    d/i8sAu/NQ0hfx6H/UCam+c/TcNphixYzpHw5l89VigvpkYFmxpgTJXLJcuivmXVvAZneS
    brZlGdTl6y0kLtoTOAFu8vPPiYjOzBSrGTIS0eeEq9hzOhAKIHv269WANiuVCt1buENMeo
    djkCXAJ9/bKUm925KBMKiOwtvMiN2OjmPFNGsXnFgBUf2IrT1Qru4byu7z0+Q+x5Ui4hiz
    hCMFQpxb/XeuGN+w3PDZOlukxqSpoxDPIIPzbFqRwgpZ3qJF9d/X/WnXUeK66pcBXzEXZF
    iOH1Rb8fo6zXpu62xUIZGtOF3B/qd7GBSwW6Jh0/ebt2W3pezTzSJEN9CWQfsgFbBQ0MHZ
    HI/9tkzgOICESD3suTS+0O3Oq5pRcGI/ohIKZtq7jGjXiSl01vH9kU4SKR+Q
X-ME-Proxy: <xmx:SiA3a4zwUqyAECaBmnhKvd3pLunp842oStYYztRlSHTaRKQ-Js0ApQ>
    <xmx:SiA3azqqhhpVpLxtkDeS-TzI-jinvt_de5LGFg8UCakPfsHAn0b9-g>
    <xmx:SiA3a_6ajIBwrXzt-tjY46WUESpOqE0B1eidQSafI1RBOVzOzYPsWA>
    <xmx:SiA3aycOiiAtmhs8vndzO0CETK94DyoWySvbUO0BiTy8TEgW_cR99w>
    <xmx:SyA3awRq4Wjaij-NKmYXj8aK21L2q2Dq2yXk_e-MIcnx0RXr30Ylv48a>
Feedback-ID: i09fe4b60:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 22:40:55 -0500 (EST)
Message-ID: <5d17bec0-fd23-44d0-b556-37a0eb74dced@polyxeno.com>
Date: Fri, 1 Jan 2027 13:40:52 +1000
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: "Dr. David Alan Gilbert" <linux@treblig.org>,
 Daniel Palmer <daniel@0x0f.com>
Cc: sammy@sammy.net, geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
Content-Language: en-US
From: Greg Ungerer <gerg@polyxeno.com>
In-Reply-To: <azWiibkZHDtSAlSe@gallifrey>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi David,

On 31/12/26 10:32, Dr. David Alan Gilbert wrote:
> * Daniel Palmer (daniel@0x0f.com) wrote:
>> Short version: Have a QEMU fork that can emulate all of the supported
>> m68k machines via the magic of LLM. LLM also fixed the ones that had
>> bit rotten. This series makes sun3 work again. Commits are cleaned
>> up but I have intentially left most of the comments intact as the LLM
>> debugged it not me.
> 
> Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> So,
> 
> Tested-by: Dr. David Alan Gilbert <linux@treblig.org>
> 
> Some questions below:
> 
>> Longer version:
>>
>> I am reworking some stuff in my m68k tree and have added SMP etc.
>> I wanted something to test I haven't regressed all of the other
>> machines so I gave claude the qemu and kernel sources and told
>> it "emulate all of the supported m68k machines, try to boot
>> their native OS first, netbsd if there is a port and then linux."
>>
>> It took a few weeks from what I remember (emulating 030 macs is
>> hard apparently...) but it was able to do it mostly. Some of the
>> natives OSes use the MMU in weird ways and it gave up trying to
>> model some of that in QEMU. It's pretty sure it can boot Linux
>> on anything with an m68k CPU now. It even created Palm Pilot
>> emulators and tested the 68000 Palm Pilot support.
>>
>> While doing the QEMU work it also fixed up some of the machines
>> so they work again.
> 
> Is this a separate qemu from:
> https://github.com/MelkhiorVintageComputing/qemu-sun3
> 
> That's the one I've been using the last few days and some of that
> was posted to the upstream qemu (but I don't think has done
> in yet).
> (I'd spent the last few days hand finding the memblock_ fix 
> and was stuck on the min/max_low_pfn when I found your patch!)
> 
>> I sent a patch for Apollo a few weeks ago.
>>
>> This series fixes sun3 to the point you should be able to get
>> something to print out over serial.
> 
> Yep.
> 
>> With some further patches to add a real serial driver and
>> it gets to my nolibc based userspace:
>> https://gist.github.com/fifteenhex/e97322216d5e85e7a54a2adfcba08e32
>>
>> The real serial driver is a lot of code so I have kept that
>> out of this series.
> 
> Do you have a git with your other patches in - do you have just the
> serial or anything else?
> 
> What config and bootloader have you been using?
> I've been using Sammy's 2006 build of netboot and found out the hard way
> that it crashes if the kernel size is bigger than about 2.2MB; and it
> took me a while to boil the config down until it fits.
> I see you have compressed kernel patches for other 68k, are you using
> that here or booting a different way?
> 
> Now, to find a userspace!

If you are looking to build a really simple minimal user space, I have a bunch
of scripts that build a full linux system from scratch.

    https://github.com/gregungerer/simple-linux

It primarily came out of my need to build and test the nommu elf2flt tool across
various architectures. But it has kind of expanded to cover binutils/gcc version
testing across various architectures as well. It has targets to build uclibc or
musl based mac targets (to run under qemu) - with only the library and busybox.
They build shared libraries for that target, but would be pretty simple to
modify for static I think.

Regards
Greg




