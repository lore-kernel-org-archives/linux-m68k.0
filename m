Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598095;
	b=bBjNSDPu1oOEt22F+YH8g98AepNASXtft9n8pfJTH4qelvDFTAobierwSb1OETVlt3Py
	 w6n/JaJafIfvDI7H8Wr7FTQtuYqdE9QwbQpVs8D3tNfmJ3VKP/Lt0zPLwXAosXzGrZHXf
	 o5OkxNS9nDQneDjtTcr9k0mTg4K8RzFKNpKLIBYLos2ImgRyodao76YPVDGfAzZVSbZM/
	 HtrchDZrghPbmssJKLUpt9L0VZbioPM70m5l4EKV/y1k9Nf7by1IJ5dAmRWyP0iAtNWhC
	 L4/2s70FqW6qrJwAlN/EQSsmuLflzX0IBteZARsVvsAA/nINSDnRMANLtI6bMHO8NmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4xfI2BEq0L78iUJXPQ0U0HPyTpqcVfGkpAwBhcFGAYE=;
	b=fQFbIvEjfoNtE4Buq8QKCye0YIP3axheSihhjrpge3Mvi2oRz2LHxaQjkARL39Qcp0Fp
	 9r22pgN/yiZAEWcyfrrRpWL8HvKD9tA+wfsUaQgC3tYAbWO0V0KivDYURGlasrItEWqNY
	 8Oe3Bto9Hc+GqXKgnPFyq9/tnOyVVlya4FEHeVBATJrvsspmyGf9+ttDns2Ok7wwCupMM
	 UigBIAchDs6egd3Jhsf1QEWqy+vrOCWwqZCvWDMn37f5yv+4BCXkk5Z/u7cfxXN4oSmZt
	 Po0ujEt/ScjN9Kwb1YxuCoW4ZYxMEqRgg5U433Lw1kst7vseaqfsSicvRndawkAQQWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=LZBnpxXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D2F606A33A
	for <linux-m68k@vger.kernel.org>; Fri, 18 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D2F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=LZBnpxXP
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so2879625c88.0
        for <linux-m68k@vger.kernel.org>; Fri, 18 Dec 2026 04:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598092; cv=none;
        d=google.com; s=arc-20260327;
        b=LiCd4KkBDkl4/3xo+lr/nSru/7IGK6fOjpr2ijdZ7RdSLkbyfzlXRy3KESmRtT6cKS
         k3Np0V/yHIrquCqJhrVLVo0nV/CEiXo46cXpFowpnNHV5GAqZu0zcc+9AKouIIbmQIkM
         r9GUTQDWi0JWw66U+D0fRHySvAEKEV3YQJy2of92ZVWUOmbK9foha/v78H+8C+iaWKOb
         R7tjNtIXXoZHmwOlc7+PtYKcrnlcgCShOD6WjulMOucTooPcNrNErow1+kJdylBPRbkG
         csKqDuzupkIYgKELH2JJniK9s/4YgyEfcOgwirYFWIgnbQ03Joxf5scFjBw7lMd1jVSD
         +FAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4xfI2BEq0L78iUJXPQ0U0HPyTpqcVfGkpAwBhcFGAYE=;
        fh=hiIeQOcVs4mWrzg6giDJU8dRPvrvJY0Qb1DLxa79FPI=;
        b=Cg1w/j0jcFMS0vRYq1Cd24WyjTOL/6CX3L/reVlZias1e6ULcsoAlg/Pn6fhrBTj6g
         QqYHl3ANOUXyeHLt3BCIFx8nYOzVxPW/EHUCNlxKjqp8EQcVoGD4OBvyuPbDAMyeGamx
         OcsdrP8cyDV4I64FlflLF48o9VD2fp98prI8+0f3uu12eKdeSvlkg2+ImK4UU+mQ28HG
         v9lsGfMbknTb38AOXAjmcqq9LLTk6jkYnppGXPf8XcgRudSYEVDPxNod21lJR1q2EXDz
         /svdPhXYukw5/kFA+0aAerhMc00PcW1M3UWwXwSC50sNc3BWM6y2bUVw77uppESNIPG+
         ji9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797598092; x=1798202892; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xfI2BEq0L78iUJXPQ0U0HPyTpqcVfGkpAwBhcFGAYE=;
        b=LZBnpxXPUX/EvUuFddfMMJJiQ6Oeskm74GCJ8INL3XUUtkNOadwW8TEiw4nsfNDPW7
         nAdlXMQsnXon+0JVz5PycPIpbXOCuwyoHWc+T5vAcr3s/OP45CwAMkLmPXcl1muXkY2m
         lnESz0/Ma7LAge6KK/pDpoP0T62e8uBvbkd6s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598092; x=1798202892;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4xfI2BEq0L78iUJXPQ0U0HPyTpqcVfGkpAwBhcFGAYE=;
        b=lC7neEtdezg9YuVm+269P9jFfda+7xCPtHRaPbR9J3DYdDDW6jN+JhEMvJXAUV6ioV
         HITEIz2QGz2tAwlRbdkb/k1djn8RLsaTxB4jdakdze6hIsWSNE74jc4IgRHIyS1C26eg
         55ZwO8LANyTUMXjPi42Gc42NO9iRQNdlnceNXwVxep1r0RSRvFP2VLfn8/iizpK/mMIE
         j5FBnkbZKTp9wSAG6voo2Z361kHDwBWr8XOlyJ4SA8b+XveRnfHv9nDNw3l9ly6WlCBn
         tN9A8LLhRGGCs6rJMTiHjMdvezh9sIFwqpzDYjM+cvnosHM/ycKUx2wxvdF/8LybQBLZ
         lL3Q==
X-Forwarded-Encrypted: i=1; AL+hErGfd5yU6j+lCRHdtvoXLfTFi/H/hwdCp3tzgGXPW+SzQHa0L5U34LTQz4UMXCxUeVdDCgiEWBsJou22@vger.kernel.org
X-Gm-Message-State: AB4q+uGg6n5xbipRsLJLX43Bk+TbSHSyi2kYd75uoCjbs34HIsIjxYZx
	GnrYfyRxih5ARFy9qpoz3sX0LymmCZjqulQTiRpwHQeXZ5gmZtpuqDZGiaUiD07QfYTfW4O8Qzp
	KrSMgAX65WyTG9VmSyBMdZndXIl10gqinAYcfHA0ICzyGBO1n4/x4prO6Tw==
X-Gm-Gg: AZFdTZfXeglQPGoTRtf9liMAnWtYG7lW4FNf/ndYJCJBIzzkZip63GclNvg0z3N9uD5
	zkT8sk3qd3ha44riqw5WEztNdYxpYExXEJQtboCFsMhwbgTsFdYI5lRIbQRjZCmrT7LBfiHokbe
	3T81Qp+pwCPASQThw60FFTic1fgNR5UFx0Z9bip9xKVmhTnC0AsXI4X99HM5D4MHXLtobDSVtDl
	2xuB//h/gCDGKWcH+eW8yh+iYGqWTG8GFIB5xnb+Hj8H/FIUndJs6FxsPkLAzTC5JsvIxPEWsnu
	d7EXAQLssBma0rs6Pb2UHFAsLFlCaw2V0sxV9XiEZMhwdl4JztYc8/cRPWQZcTrDAXzLI6Nv6EK
	2vI7nfKH9l4eYgoZ1UAvEKV2JolhkCMXx/IskieL1/NAK0pT1dq0dad0RUPI=
X-Received: by 2002:a05:7023:e50:20b0:1af:16c4:d06b with SMTP id
 a92af1059eb24-1be986b0bc5mr1688498c88.10.1797598091863; Fri, 18 Dec 2026
 04:48:11 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5bb770f4-b12a-4a7c-9efc-4f35eb392201@morknet.de>
In-Reply-To: <5bb770f4-b12a-4a7c-9efc-4f35eb392201@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Fri, 18 Dec 2026 21:48:00 +0900
X-Gm-Features: Aa3M54pRIxpyP53ttxMElxSvVvkScAmwVgYAF1911G2dL7YcO6IWRQk5bE82Gl4
Message-ID: <CAFr9PXm1WTL2F1SCc9VAFxOJ6wxLY5k96+XcoV4C_Z5hasg4OA@mail.gmail.com>
Subject: Re: [RFC] Switching amikbd.c from legacy HW scancodes to Linux keycodes
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: debian-68k@lists.debian.org, linux-m68k@vger.kernel.org, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Fri, 18 Dec 2026 at 21:16, Steffen A. Mork <linux-dev@morknet.de> wrote:
> Rather than adding another Kconfig option or module parameter to carry
> the legacy behavior around indefinitely, I would prefer a clean break
> and switch amikbd.c unconditionally to standard Linux keycodes.

I'm not sure there are many people out there using modern kernels and
modern userspace on Amigas.
It seems like the Amiga mouse driver had the buttons flipped for a
long time (a commit for that was recently merged) so I think if there
were people that would be affected by fixing the keyboard they would
have also been affected by that?

My A4000 has a PCI bridge and I have a Radeon HD2400 in there and I'm
running apps like Quake directly on top of DRM/KMS, linux's input
framework. Because of this keycode issue things like the esc key don't
work. I have a patch like the one you sent in my tree to fix that and
I don't think adding support to revert to the old broken behaviour is
worth it if no one will actually need it. So basically, I agree with
your opinion.

Cheers,

Daniel

p.s. I have a really crazy setup running on the Amiga: I have a
workbench look-a-like running on m68k linux on top of DRM/KMS using
the radeon to accelerate it. Then a binfmt misc plugin to run AmigaOS
binaries directly... and then some stuff to let a Sonnet G3 (PPC on a
PCI card, some Amiga people got it working with the AmigaOS PPC
libraries etc) draw a framebuffer from ppc linux. So I have a linux
native workbench, running m68k amiga os apps, with windows showing a
ppc linux instance running quake and its surprisingly nice to use ->
https://github.com/fifteenhex/wotidundid-nov26/blob/master/kewl.jpg
