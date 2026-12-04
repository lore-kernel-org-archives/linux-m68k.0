Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346989;
	b=tJKR0Epjepyz9Mp1t5f6JxrgBxotkfIiL4KLKaTbdvnyYwdpwZPr+aGRat+1oVFttIr9
	 S/7QvJKy4smRTIB+SdNycRSmasr0AvXLQ3FiuTYkHveJNjpuLdJ1ewYLopMfR7rvWPqrb
	 c4mMIvcsMy8og576MRdmvPCHBaEvD4SLi6RvK23Zgf35AOUnDI8HmqLSweHp3Yzih4Fbo
	 BA1lXWle8PnYpPoTHFs4t6ZV3iftT74ScnEmH0+uKk/+1KAv4CJy2zKEK4M26mCH3Zh8x
	 TiRN+YALfUM3zHJZFNuqQeLvxjbs3ApwGsutskVHKpktM05qMq2p84IL5LaAz13UReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
	b=dNTziHy7RGu2XVGHcW4mNkQNoYfLXGbsY4+PZ9EkV02sjMbZS21/X32/jGYv9u5/LDkE
	 7nYBRj9hf7ZFNTYEr1/f4beKcIYYxbVLnMolEd4256iaQt7WqNRGWlobHRacDCXADzaB4
	 icBQO2fEfd5N8asZeYXD5PCXE4Uyj4qEzUrdV3FhvMSVoCWEcaCSox1UMkHLyAND1+DdK
	 tHkl77HwGuAj6noVIBVacBlEzvYnSsXj+ogAHXmo1pKfwkKGLQz4U/ZxhYVcbHBXhUdLu
	 fOChEOEx7ZD+XGHrJSskK/pTYxviGjnyAq6KVd15TWrcHONXpynoN42xSD8SfkZCbmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7OvCl7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AF1606A32C
	for <linux-m68k@lists.linux-m68k.org>; Fri,  4 Dec 2026 01:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AF1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7OvCl7G
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5363316fa0cso4157471cf.3
        for <linux-m68k@lists.linux-m68k.org>; Thu, 03 Dec 2026 17:16:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346988; cv=none;
        d=google.com; s=arc-20260327;
        b=qlbhMwZ+0ESkfqMvvDyLKiT4Kwe7Z623Gp7pm4tvamOkynZwrbeB2M8qYuJG0Z5+TR
         IYI920DwWu4GIYff4PDzt+Mq4zL5Qpx6blm5OJYD9p+3VlqUzAx8B/q7h5djkloagMLK
         OoshRqTrT7n3SDD7GQdCz3A/iubotgeGlsQrgZB4xfK6VGiGxvEben+NIZLLTjqjmwl3
         XFcWnMpjg9DivVYIMECPlV7bX1Nv7iKpv8czv4gc/JW1qgQ7OvDYezPaqYMbAhZ+IvTA
         kD2No1iP48i597k8Pgu3/O6au6qQyM8RdeQ5Sj0Rx9A3BUGHsT6Xx+HBB/+Jnm3cknvb
         pnPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        fh=1l0NYoDrK78D1tpw+I3elMZTMlHLvMqxMHMX6G3u1Ts=;
        b=ISSD0wvFk1MVTqD9YELwEh0hVlw7V4ubqJfjOYnIJK/aJD6k4TVH/w7cceHiYvkx6I
         pq9BLwlItPUxUHnat2bMkov8ghhBu8+egBaHsfo4J0UTxDHVYHmf5t0QhBA2DHb7/1Sh
         4XWlpebcC8JaMyWJhmQq6Czueuaxq5Pok2Bl6e0PqWE7Qx1MvsPczoVAS9fM4JZGY3O0
         Mfy8prow//5DOubtRG1bCcxJbzj4LeyWPkPcHNyrpKOVWj+eQ6OzSGvN/HRUxe6h07kl
         hMjgn28mAjfxR6OxtH29XujTSSEBAoBl5oi8pjvNqJdOILMEAdr4up9Q/g/R9NdpabvY
         Pydw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346988; x=1796951788; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        b=T7OvCl7GpyGEd+eo/h7hAlZYxCkKRuDQn/2jFPzF4uWTS+0VQYcnaD72qcCB27/U/5
         0QnNQD7F4C1Hpy8o8uhdCNXV8HJ+VIEWoZR8rYtLd69K6XTOwig3LZGjlg90XPbydc/L
         VJ3PrN6uXRvTj8a0IZeTaTptqWX+JsW0CJoFGLzdSLPPknFT4LtWVtN8UAW5CD1pJWDy
         iAKWWfzf1iOH2A2998uQdaXBkaqxXnWJjfrHVMva4u9bYPVxZtcMQLZHacmcvRzeNDr6
         zXHUxB7zhttiWbLi9gZUsvqiphab/kzMb0U8imiN+WDl8wdJhI7u7pLyn+j95d2+fFgn
         CF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346988; x=1796951788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        b=ztJbD179SjwpUTY8Id0Kd3vCEIGlOHtt9UVmn5b2Uu8udRWlDwQ8enPRS1J4fMYzz5
         q6G4s1otXlgjVkeru8LF5ph86Ubw2hkm9usLq78YFKCtRRx0B3JTQRgudPs0wnathtSX
         eDRras4++RcvAXozeL9Je/P/UXsxYyDD9eaIknInyvgNlhjojNL1Kp5yOKhaRaM5UnPq
         vkM8a2gStmEmQSQn8bPO4qkaz1HRk0uqZp6pxZoi2MbPFE5EzkSSoK3GLLE9u/VxDvnJ
         RgYDLNfwGaTZiKLneFs7hyCd4D5GivHT/tg7z3uplvvfzSTMzmVhEs7fSsMwcmyLPV+n
         /5vw==
X-Forwarded-Encrypted: i=1; AL+hErGoxsrSlp1o6gQKfSkMsDsEy1T9J/j+5aWJAU+/UreIdP9jlgN0IAewajFOAn2e2eAsyd6AosBpV1BY@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+IUjKOjHKS/zfJeI61PTz60N3rrm/oQXt7J/5/2J3ijMy2z/R3
	/LkoctSDnHcLWiALWjHJzv4bFq5ChzXF8lZIUMoQBLs7zAi1V749uuVYSr32hWFZ4nsJB1I6HKR
	LYgVbpKRSlaQ4l405ziq7ReotOX2U+VI=
X-Gm-Gg: AZFdTZe4hls5bTX++xbgnZsz0eWi9P8Pna3jE7UR0sQnR1JKMBS4R6AVnzVSDA+PAV7
	t5vux9SQWyf7F9AhSDWm9+7+UkCTCTQO0PEcRoweU5iiG9W8KmwJF9c1BdN4xqUcWeS0GJQl9uk
	m2CtyIpeA9lBGd/Se4ZFYrdc8xhLt9PtREfe+3c1VsL7N5dYfWSfHL6fWJsnl3dUmVD5OfZ/D4W
	rkXnfsS1ivcPtHMDow9gwAK2ebGe/uSbQfz8Nh9GcLo7S/Npl96enN9yTMPnR+sT2trBv87jZvL
	Axr33b8IbvMyFydhns/MyutlRSP/cM3W+Qnwqh1zek6tKQtdAHWbmQs3SmOzoEK6tUvdnGVcXWg
	HsbKRK06lrRJgZjZK8CvHCiNklv9XJv1jiOYalgc84G3DENYC5ApH4TYJKw==
X-Received: by 2002:ac8:5f0f:0:b0:55d:343e:8b35 with SMTP id
 d75a77b69052e-55e3859839dmr6154541cf.3.1796346988029; Thu, 03 Dec 2026
 17:16:28 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org> <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
 <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
In-Reply-To: <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 19:16:17 -0600
X-Gm-Features: Aa3M54pa_toXltKi1kkIoPADfBOe9Ihz_YdJynxgydlpyXWTGhjS1EVSQ0RKUOU
Message-ID: <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello again,

On Thu, Dec 3, 2026 at 7:00=E2=80=AFPM Finn Thain <fthain@linux-m68k.org> w=
rote:
> If this is intended for CONFIG_VIRT then it's hard to see much benefit.

FYI, this isn't intended for CONFIG_VIRT just for clarification;
I was considering it as an additional compression option for m68k
kernel images in general.


> You can help reviewers to understand the problem that your patch solves b=
y
> following the usual kernel development process:
>
>     "[the patch] description can be as long as is required; it should say
>     what the patch does and why it should be applied to the kernel."
>
> > Regarding the reviewers part, I will provide steps on how to verify
> > the target in the v2.
> > Also how am I going to reach out to them?
> >
>
> Please read Documentation/process/5.Posting.rst
> and so on.

Read through this before, but I haven't seen the pointer.
Thanks for pointing this out.

> > > A compression level of 19 would be infeasible on m68k hardware as it'=
s too
> > > expensive to uncompress it. Compared to level 1, level 19 costs about=
 30x
> > > the CPU time (measured on this IA32 laptop, with huge caches relative=
 to
> > > 68040).
> > >
> > > Recall that any bootloader needs sufficient RAM for the dictionary, t=
he
> > > uncomressed kernel image, plus an initrd, as well as whatever overhea=
d is
> > > imposed by the loader operating system. So your code probably won't w=
ork
> > > on small systems (anything with less than about 32 MB of memory).
> > >
> > > $ f=3Dvmlinux ; zstd -1 -c < $f | ( time zstd -M1M -dc ) | cmp - $f
> > >
> > > real    0m0.089s
> > > user    0m0.037s
> > > sys     0m0.000s
> > > $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M8M -dc ) | cmp - $f
> > >
> > > real    0m2.835s
> > > user    0m0.049s
> > > sys     0m0.005s
> > > $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M7M -dc ) | cmp - $f
> > > /*stdin*\ : Decoding error (36) : Frame requires too much memory for =
decoding
> > > /*stdin*\ : Window size larger than maximum : 8388608 > 7340032
> > > /*stdin*\ : Use --long=3D23 or --memory=3D8MB
> > >
> > > real    0m1.404s
> > > user    0m0.002s
> > > sys     0m0.000s
> > > cmp: EOF on '-' which is empty
> > > $
> >
> > Oh I see. I'll revise the patch to v2 in a day or so.
> > Also one more thing: does your testing laptop have i386 instructions
> > or familiar?
> >
>
> I don't plan to use zstd on IA32. That 30x I quoted was merely a ballpark
> figure intended to give you some insight into time-space tradeoff involve=
d
> in data compression in case you're unfamiliar with it.

As I said before I would investigate the requirements before submitting the=
 v2,
so do not worry about it.

Best regards,
Artem



>
>
> On Thu, 3 Dec 2026, Artem Novak wrote:
>
> > Hello,
> >
> > On Wed, Dec 2, 2026 at 5:38=E2=80=AFPM Finn Thain <fthain@linux-m68k.or=
g> wrote:
> > > With which bootloader did you test your patch? How shall reviewers te=
st
> > > it?
> >
> > I tested the decompressed kernel under QEMU,
> > but I haven't tested a bootloader loading the Zstandard compressed
> > image directly.
> >
>


>
