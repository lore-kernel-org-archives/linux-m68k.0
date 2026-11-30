Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030336;
	b=K1FkDl86WdxrFGYGM4PNWNMMHNqq7Eml77LkqyAaqkEKVa1BOa6/GEDcqueJ/VwFWdw2
	 E/okbs9m37f3PRK/0q5pzEFVRxQBVhbB1QTIOaK4KAPxtewPCQpdzn5xdAjROcZOo6yxH
	 99N61QQ7/VvOJRCuJK4uU06RTK0Cz+6ahlfbhRco+qCodOTXwVk7FSChwAXUtuZoitFkO
	 +fDvzzZB/kvWAveIwtIkk7m2QcHGBdH1kal5oh2HePr2nDSsdFxQTJfDjonLJKtcFIBnF
	 kiei4RRr3c93Mr6FbPDTnNEBgAspSjy42kotY5yNuvOxVEOwiVzWfNjLYxwqNbjkpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030336;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=NQA/nfncKcEUek0yGMttFLIMmBKCr/dGvmx/75aRN3s=;
	b=mvXt9pN3yzsUuHA8JqA0LgXacUqGkeTAIx0x/L5+/7R0EKY9IQxLkGIMxgqdmDqtRcRG
	 zGZbNEIbXMXnFCa12cv8XgRorBC+JlC4bFMbatx/7PZWFp1LZsudM6eeaRXAj3HxIBK7n
	 eraaJEENcBlyIJeDO7lRS4fr02vpg6az6uwLOgxDGcphMA3G4SW2mEgCS49LuRtLz7pQb
	 3lCEVMMaEsI5AwiM4j8fM2QNAp9lRonijA++lAxgZHFU2lRErnrEOBS31/LDcS2FHkthc
	 G5Dl5ntnAxAO4QroumZ/m4kTu3NVsY41pwzo7XW6NPAocntIcHUIB4W9FR3qQ4kud8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E2B606A31C
	for <linux-m68k@vger.kernel.org>; Mon, 30 Nov 2026 09:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so5488855241.0
        for <linux-m68k@vger.kernel.org>; Mon, 30 Nov 2026 01:18:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030335; x=1796635135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NQA/nfncKcEUek0yGMttFLIMmBKCr/dGvmx/75aRN3s=;
        b=M6tslUNprPy8u8WJBUsI30dDDpkQBqEhDiJLPLxa4iBL74SAHW0pmdZ5yt1T2W41AL
         Y2DBkpCzRGRikOb+Y2RdNf22L5WXg8censzoHSGQ++UizsWJfHjTBC/JvzYXSPkru760
         XM3G+/VXRBKbEar6fyhiePWzR7XKxqVM+nTYj+QQ2U6gVV2pFk2LObPhSPJ4F/sELyHW
         TeQUiWqgixHl10g/AgOndki6sroT/VnWzBO13I7ovTqD8ojv8kygnuQR2DVHAVOpBUv/
         J6OdV+xGT5YoxphvNA4svTEJPW8cKcEayCy038g9OCATtWcYuKEG6ConY+w4w9CCVHwD
         dc5g==
X-Gm-Message-State: APuU4Z+b8qx2qPvqeBg84lCkbPY84HpdnPx7y5JInwnj58X5oohksTb1
	tLqUd3dGN+ZGo/Csrxu0clHXLwj8K3y+/1IE8s2dXE4Y6IGYv/Jf3yQOBoQBzroj
X-Gm-Gg: AZFdTZeC/kx5bXezZyKN1in14DoJiOs24vvWun9x6SSMvR4Dxz6mnQ5L9y2Mvl+6U/Z
	MIhOvptTAEORrpwZgn0Z5rioKA05FV9IdwEDwkOOpG/Z3JpO4UeQhyGHQwx8EZtqQyaDmvLuCQj
	tHLZWbvRO1yGOoO5LQ+nGNxk2ZBUVgrStFUCziNU4soWEvCRTQyldsFBIYW3DpDMrOvUZygUsjq
	Ez4+h1jHftFL4ZeUwMTCoLnxD1u+GFV45vmbUuRStolTC6rjFnMY3rTZq1wl6U/t4Aququz8Phu
	dj5Dmd5FcrgaddaEuitdtnQPMfVUH1H4/8M/3r+BDiLo27PJUClje5tUhW5nhu33ZNWmStxzZfZ
	0DAL+jABxqfp723lj4vk0j3zBfnAvb+vyq+e2I9VwV7jUvOOAiTkFEySujZjqqbAsg4dXr0YAsF
	wc1DL6WozxF7DjkhHeCinEjWE3UljhLeR80pRUudGZ9EQekkDOHjGFvZLuVZEMjt7L+0miDghSp
	P6sBzyTJeaUrqdxFLav3eHChzRGS3EXVJsxqHBWMoGr8zQ2oVE6WLCnuM0GFGn1+knCmo7tHDXE
	GUo5dAAiGPAMZ6t5+J92a1AKq+sCn6vCjEBp8zOfrkNs50odsT3jguT0N02iN5od7hA=
X-Received: by 2002:a05:6102:2912:b0:798:24e8:23f4 with SMTP id ada2fe7eead31-7d739420fb1mr11653177137.7.1796030335315;
        Mon, 30 Nov 2026 01:18:55 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e81cee49sm34640788137.8.2026.11.30.01.18.55
        for <linux-m68k@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:18:55 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e156fe905so6950567241.1
        for <linux-m68k@vger.kernel.org>; Mon, 30 Nov 2026 01:18:55 -0800 (PST)
X-Received: by 2002:a05:6102:1489:b0:7cb:cfcf:3d01 with SMTP id
 ada2fe7eead31-7d6dba0f7f0mr14252571137.33.1796030334904; Mon, 30 Nov 2026
 01:18:54 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a5bdf3c4028c57da8bce4cd3312f5e9e0a51227c.camel@physik.fu-berlin.de>
In-Reply-To: <a5bdf3c4028c57da8bce4cd3312f5e9e0a51227c.camel@physik.fu-berlin.de>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 10:18:43 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWr3HWQHd3bnROtm62GEkiAULmXo4LNPi=vs4wkr8HDVA@mail.gmail.com>
X-Gm-Features: Aa3M54qNfi6OqKek3xe9m-PXID_9kTfdBLEYWR-QgJS_c-T0HzYdMttGTpExB2Y
Message-ID: <CAMuHMdWr3HWQHd3bnROtm62GEkiAULmXo4LNPi=vs4wkr8HDVA@mail.gmail.com>
Subject: Re: Kernel 7.3.6 fails to build from source on m68k
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: linux-m68k <linux-m68k@vger.kernel.org>, debian-68k <debian-68k@lists.debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian,

On Mon, 30 Nov 2026 at 10:02, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
> kernel 7.3.6 no longer builds on m68k [1]:

> /build/reproducible-path/linux-7.3.6/include/vdso/math64.h: In function =
=E2=80=98__iter_div64_u64_rem=E2=80=99:
> /build/reproducible-path/linux-7.3.6/include/vdso/math64.h:33:17: error: =
implicit declaration of function =E2=80=98OPTIMIZER_HIDE_VAR=E2=80=99 [-Wim=
plicit-function-declaration]
>    33 |                 OPTIMIZER_HIDE_VAR(dividend);
>       |                 ^~~~~~~~~~~~~~~~~~
>
> I assume it's the result of a bodged backport.

Thanks, missing backport of commit c1b910b270fee893 ("vdso/math64:
Use OPTIMIZER_HIDE_VAR() in __iter_div_u64_rem()"), reported to Greg.
https://lore.kernel.org/all/20261130091652.1797360-1-geert@kernel.org/

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
