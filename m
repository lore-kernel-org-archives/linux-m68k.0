Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279848;
	b=A5RAl65KRlcMENL3rydaMx382Idd4/6he8ydHdLh4iXSiBaOpLkR10kP3NBLs4UvlQ0J
	 Kn3qbEt52ssAPOROznpzkC/owg9rTp2W9sQOPT+EPXQdeOQRCE2IWeY/WyIUILrM4W5s0
	 hjwiFRqun7AQIz2rPt9IREwnY47862A7SZA9kkBKXo8EttAfVTLLCBTxplEtbZop51sGb
	 /HV+ibSc7PkiPPhrBF37I7oMmZLrKccti2NMjlqFv9sWFLdLMbYYDj9PKpUV5c14Aeeto
	 U6wqvXn+nHGPaaemA6gOl9+AJPDDkEh0XMBXOYMahDzvq0yk1oHn/BfG67BiwJZHelw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
	b=ovU7oFCsQpVX73CgbD1je4P4uNAOHz46yW6H1LjNKjXM6T0HLr4QZhakOYKbM9epkIax
	 M/ucZchiJfIxPMFF6ySkWOXhv0pOLwenTmDbKdKLOrRikKz4i/CJTxlNQj5ndKqIW1KR9
	 R6Pc8qgtYGlWu59bxmMTecFq99hXdPabECSnIJtL7CroaDuS4KBhYQNnoWQUf6sJtYu9+
	 Xy9e5dZWW6KJcNKev+rFT98Ple5JTvX3yBKqFImE4ACA6LCOT6x7UJVBeI7GGaBk7dvEM
	 t7wRLlScTp5NQEDip7YprGjkmTtIfz4+1ROuYaTuo+VPoptgmWUStlJGxYbgv9gtJlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goWk8Atl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBD0606A322
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goWk8Atl
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c35262674so101533251cf.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 02 Dec 2026 22:37:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796279846; cv=none;
        d=google.com; s=arc-20260327;
        b=VgVH70YXyZRq8qtl73SijcLulSvB5jxqM7kyPjMox+w/qrDD7FkybVVt3FE8ySL8t3
         L1cGYG124C6KsoPZMRgHF8Bp419olBB/Ea+GCu7Ytrdp/FidivIRYz4ry2nWv2/dHFWR
         YI8rHHy+6VPHH4XAnor6zb1gObTIFYGYV/H/FFqgCRp/Z1NG2AxAGMOS7mTVpfvnz7SZ
         6QgyVfrLYVVlUniCJkQYZYIT1iiiaGVQcoPX2tEWK7V81xKEKuW13cTwU0jHlIPXVS3g
         G/WjTj74sTFfD64I7SLWVe2OSYpXaJ5hfLG+c034tAM8GEx96CAY66G7EdftAdBtfQIT
         Rdkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        fh=aUCtZAJinfXV9yfCAsKjSATgBcJl0/BO85OosepYMOY=;
        b=AavOfkI3M8VzosBW4+ks3QczLvp6RhSdMsAnkmGHoCSsUnVUxYKqW0LOBZyNI909Ks
         SrjZ5LIsOtXxrmM/0jNHRKxMLcBKs2nKcN6imkY7dT7ZUlekLN7T0F6ECLLFroQENi2N
         IeTP8yoVc/iLSaJIGcQegxfp23BaT4oMUyYECDeHSR0al5MMsplbHDyH8BC59cohrE6P
         VO3eAe8Pka8T1Lf4+C3jga2Pt0QwreNjYNUmg51LzFxSToFt49ZX+71iOqlEOy8GawtC
         EeURmY9TJkwvZGD/VLGCP/nSAYkDC7Fl9PzllVyUjDF+n6JIF+kjwxCQvDf7aemoooN3
         9kvw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279846; x=1796884646; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        b=goWk8Atl9WsmNZsj/EUUGs7Cj5wLTt0zMOnFmRCpz1Ge8WW0ud1Uwy5aXwzCuFE7Fs
         6QqgpGxMa6Im4GEBUovb8A+QJyJIHcGoNNmowScflAW0Ukh793O2oR9oI/ovELEzru2M
         vjdgpfnUND5JERy5+7ETyU9WGWNTKWH3FdKtcBamokz9S/E+3n6P9xsg79c2Rjus34rb
         fPiwlip4zHZPJhzUl0W0Zpvps/24Ozw77CREyK14vKQSqh600opG94pppPQSZLdrlmep
         FJbeBgL0C9367cd6TeVkyjsHWhxX+/FlHqNRysBMHZo8SzVbSln5AdYL5JDiXIQwWTzN
         yEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279846; x=1796884646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jp9qIvtGnVmw1MemYmwyYyAPUW4D+yNi62fKonaB7LE=;
        b=Qe7wwL2nDt7TqNujhRj0UnykC2Qsu97yXjGBMGxvWB1Qcb3gUcUWeBFZDiQ0NnoRVO
         WZH5GPPhgAudIk+Ti870UfgSccRIyXT+zY4zT6WtllNKGV4etvnWOnybFD8g3OCYCPSX
         U40rQ5Dpl1hWQs+tdTdhcWx38CySzbwdD4Reir0xWA8/v52zbH+Rl+csCQUsMGj6gF8T
         RiQnoojcmdgmxiOvBfpXol03Xax13KznxoAKM4IDZoY6ZQiXxIP6NweSK1CM/MomKp8r
         1iVrMIstn+MG6v4UPOvGhpAZHI5mFopuKLxCdHwjCcAYKQzN+DCL+i9xRGJPcivdLofS
         weJA==
X-Forwarded-Encrypted: i=1; AL+hErFy0/0JY2xyH8eqQjdmal1dg0I3oVosi6Ro69AGulVbhwZt1qwz6lggmUls1jAOXJ/pQAoDLx3LyYy/@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z8lYnGahXlg98SvJDvzPrgeFjUc6NcHztiaNLtW+8IvqF00DXPQ
	tM7aIhlvRDizUntN8+7+4lRZfMRruYa3LolrWVteKdGEQdFl6qSBOLL6S9dtxtoh3IXyVHygQSM
	0XMRMxWlJYbPHAsEdsrTCV6FJs8h9oZY=
X-Gm-Gg: AZFdTZc1dVdBdfSXa1KEiLqLkbpbN/zaDk1czw4xykVFAD2lSrHirgbp8NBm79ZTjg5
	WiG42czFn5mWsR8PWZ1/SCzMEEYartywNShzuQKpHhAeS8msqC7dS/8nZwSuUYKFdK0+Djt94my
	SmmOcOsUWbdScn6GshzOUi+P7QtbuRl5wuvHPmBuW98khq1/8M6b0eUx/oqCS7OVqQAPC9LSix+
	5TiE5mPLOLsVJqpfVMaYTST8BGeeqiYTVo2OEQW0AyhPipNX0O9AjS/yQ32YfGA0LidOvLDC8gs
	8dt/9lvooWO5reZpMAXLWunMquhLWj/eIzrMjHuudIxa3JRcgdy7CcroGKWbMf+dZ0yWNHaki/Y
	+6Jf+ehtx03+RTSMcKlaMSPYMvBHRFFRQRTxZm8gPNwQpYopxZ2OP+STyqg==
X-Received: by 2002:ac8:59d4:0:b0:533:3af3:43b9 with SMTP id
 d75a77b69052e-55d76a1c9a7mr861084331cf.44.1796279845075; Wed, 02 Dec 2026
 22:37:25 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com> <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
In-Reply-To: <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 00:37:14 -0600
X-Gm-Features: Aa3M54reuqYRDo849XFLwilL_3fBO2C8uqb6PukJ2FmfHAkLs5anDtPcN0sxb8w
Message-ID: <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Wed, Dec 2, 2026 at 5:38=E2=80=AFPM Finn Thain <fthain@linux-m68k.org> w=
rote:
> With which bootloader did you test your patch? How shall reviewers test
> it?

I tested the decompressed kernel under QEMU,
but I haven't tested a bootloader loading the Zstandard compressed
image directly.

Regarding the reviewers part, I will provide steps on how to verify
the target in the v2.
Also how am I going to reach out to them?

> A compression level of 19 would be infeasible on m68k hardware as it's to=
o
> expensive to uncompress it. Compared to level 1, level 19 costs about 30x
> the CPU time (measured on this IA32 laptop, with huge caches relative to
> 68040).
>
> Recall that any bootloader needs sufficient RAM for the dictionary, the
> uncomressed kernel image, plus an initrd, as well as whatever overhead is
> imposed by the loader operating system. So your code probably won't work
> on small systems (anything with less than about 32 MB of memory).
>
> $ f=3Dvmlinux ; zstd -1 -c < $f | ( time zstd -M1M -dc ) | cmp - $f
>
> real    0m0.089s
> user    0m0.037s
> sys     0m0.000s
> $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M8M -dc ) | cmp - $f
>
> real    0m2.835s
> user    0m0.049s
> sys     0m0.005s
> $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M7M -dc ) | cmp - $f
> /*stdin*\ : Decoding error (36) : Frame requires too much memory for deco=
ding
> /*stdin*\ : Window size larger than maximum : 8388608 > 7340032
> /*stdin*\ : Use --long=3D23 or --memory=3D8MB
>
> real    0m1.404s
> user    0m0.002s
> sys     0m0.000s
> cmp: EOF on '-' which is empty
> $

Oh I see. I'll revise the patch to v2 in a day or so.
Also one more thing: does your testing laptop have i386 instructions
or familiar?

Thanks
Artem.

>
>
> On Wed, 2 Dec 2026, Artem Novak wrote:
>
> > Add an optional vmlinux.zst target for building Zstandard-compressed
> > m68k kernel images.
> >
> > Follow the existing vmlinux.gz and vmlinux.bz2 targets, including
> > stripping vmlinux when CONFIG_KGDB is disabled, and add the
> > generated artifact to CLEAN_FILES.
> >
> > Signed-off-by: Artem Novak <artem122novak@gmail.com>
>
>
> > ---
> >  arch/m68k/Makefile | 13 ++++++++++++-
> >  1 file changed, 12 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
> > index 0abcf994ce55..27086950e7ae 100644
> > --- a/arch/m68k/Makefile
> > +++ b/arch/m68k/Makefile
> > @@ -124,7 +124,18 @@ else
> >       $(KBZIP2) -1c vmlinux >vmlinux.bz2
> >  endif
> >
> > -CLEAN_FILES +=3D vmlinux.gz vmlinux.bz2
> > +vmlinux.zst: vmlinux
> > +
> > +ifndef CONFIG_KGDB
> > +     cp vmlinux vmlinux.tmp
> > +     $(STRIP) vmlinux.tmp
> > +     $(ZSTD) -19 -c vmlinux.tmp >vmlinux.zst
> > +     rm vmlinux.tmp
> > +else
> > +     $(ZSTD) -19 -c vmlinux >vmlinux.zst
>
