Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798680374;
	b=h+YN1d0Lms4gmMoqMo6Stn96lRsPVeJX4Rn+G7qCxFptWdK3GWE074oE6nxk0wmnINSw
	 Syp3dcKaJAwsNj/yqUTWrBCpt+BfGjf66Y2VZwHT1Vlez9JcUP/9qLASpALHgeo3EDYmv
	 VnjTxu1jSk8dyo9wGIwr2AYgWBoMNoYqpW4ZYLslWRCKuFUjCk/8zWezhORJpnVa5tMh3
	 vzkXPCnp8XvwyLyq+P2LCgVv3zCh0dlVmnpZGKRzZjOFd+7duHyVbetrbgiEx48xZ61ai
	 2QaGlV5PVDNYLq4BJJSyx1/RV9y5uIcxp/rO+ikM7kJe/veB7WtHZVJrbS6wiE/8akw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
	b=z8znA67V5Zel+YmB63nLFbXb0+L+tHHOYCsACCVkw0MW5hT/G1ydPsuvlBCRQS+uX2Y1
	 BywGr5DVrPlYqFTRNLolrTlSkVk9AKft9PAZyELatMYMd+nhkOyqwfClImAUZemaOcL8d
	 v1ymH6dZlhBf0ckjAWWt2KG00ah8DYwaS8Wq2DU1i1Eh8YXKuqk89tEp94DdSazlVBX92
	 +hkYKxBl87a25F0PBLh0zM9F3aqzANB936K3w6oFyWWbvfewo2MdvH47rr4sbBVWCoo+R
	 MEo1DFFMqDWKzbz0vTjNCzHz49WtG6EEi80Zk12w6Baj9c+7FRTDvFa6fhk4/lrqagw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=nVTjTWWw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BABC606A683
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 01:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BABC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=nVTjTWWw
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14405586eec.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 30 Dec 2026 17:26:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798680372; cv=none;
        d=google.com; s=arc-20260327;
        b=FnueWVosWizlYeMnfPk2rlZw+gvbvNSxJ+ybDQSTActSGCuRuc5U7DQohzaL/I8DqD
         z7Vz7qWCXfWxr2921vTu9y2IK/t/AtXSdevArR2MJ71P4e5xs3eXIw/tbEKoFIcjNF1i
         /un1FfT08ooCXKOisYD/kgyzQ1Z+SlZ13/zw/ov05tZEBAszs3OPwaz6HGqpvKPeFDER
         rp1bIrhbBavFpOyucc5hLYjQIJ4iqRTXZVsgHsHoFXMQGj51Lb0bCCDV+8KjPbZLKZeb
         wGkgLIZAGLPSAFNMRI2jlkHCJ/AG59xRrABz+GF1wfYIt7oiV4FSpfz3jXoEynyf1vth
         JGew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        fh=PrgKO7cxJc9SZGIsh9RiihWQIeU1fCD6IN/bAuo4mZs=;
        b=iQH+Q3I7jCn3Bm2Jt0TEy4Y7x7HuTZ+SE8JhA0kPb3E/mKyD80K/H4JeY3zPjRiska
         64WQiwHH9wSrcZ7zhc+J3xs+hnYCBP6nFELu6ATQktfceIzchyJePEo2vGJgxBYGx4P8
         YRhjWs+akt/sY7xF8KNuwXhhdf+sWT3TlTUUQ/8x21BdV++F7qmxcceDXPmpOsAYNYdC
         BhvRwKm/Eu8kUJCWFWzhncHVOs7cSh4TQ/mNFgQjffZ5odw1Be8R62FsUT8FE04u1xqC
         QbT8V2rhahf5noH3VC+Xv7K0Aw/2yLYTOSz7SbiQ2FgJ+oqSqKDsI2ZBVgNXmIB7zc1M
         mXuQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798680372; x=1799285172; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        b=nVTjTWWwM3Oo18npfYQLaRutupp//utoat0qByC8sZn3AruA4Bj2yO58mDkk8YqTa2
         hJSU97YNjxA60pF8mbY6eoJ2DM7nZzgcVITtEfu6EmiH8Iod3vJw/rYXRvVZdnr//YD0
         szMFt+QMRXTcPApIHOgo4cbfISTDgoIv5v6MA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798680372; x=1799285172;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bMtXIbUoxNzWpCHl3sVfHaEFb/6p5v3Oo7fM12WOWsA=;
        b=Hqf+LcCzU6VfC7wbw9zGNWePkPiMXFz7QokwgkiU5dkv9WNXU8yMY3JTB4o/DUAdou
         ULTAZ2xTBJEi2SlglzXnlXwFN8FGGb3gx+NEreigFIfGHa3QZ69EdCiZCUN4PI8cAv+s
         5G4C7gqpFtUSqrkKbHUx8XJT9p/Ys2uF0mIt4eBNb4vaCbBfGrRTB+9f+HN11ZWJBJle
         aKq6WCPqVnyG3srzDKg9kp7wRYFYOZXGv/tJZzf4oqWqdUYuS3PZihgRnz/JwcEGAyt8
         U8LG9vSJJQykhCZvV7vxyRJ6N42zkMk/9euHWHPkUFsJj3/CE3nQhbogFRU/nQunSpX/
         kVeg==
X-Forwarded-Encrypted: i=1; AL+hErFY3WXbmk/PCTUTiSGp7wcTFuW8p5p6KoX5qptiTa9KLobiOeqFNhqUJlwBIb5mmaIdz0eeRsUXtRzC@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHeVkI9dzhS3dDczw9cwcbZj4cX5MO7oAS+6DpBntNjy8kADOdQ
	obeADx+cW1C4JSSvStwEDvVXHTD9w2EYkJrHx9Qce8Jvr177ICx7lEjGnhIrblBUPhgtM0RsATJ
	waEgGaq5VhP3PF6Wp6vvOjC67YqTHmAACAGoL7BM5dA==
X-Gm-Gg: AZFdTZfS1YN8z7Fme8SfVe9cHv3p7gQu8f/EJuY/7kBjef7OclH6gJTHHl9hKPyHrS/
	gAHhXhA0aeE0BkChgwSRuJllBxV+p/rhKYdTq1pEmF17hsXx87mhXRz2bHV8Yc+PaSjE/Kd3Rwm
	aorM0oVwshC0i71erekd61hlIfPUqEmAErVakxqDqe3kml3oZ3d17c8s2zioY/qey8176otMDU8
	YPImxuwkjD7gbxZKoqQ3EmVDP9nGTvVarT1AzqJgPLqV1jCr3ZcT0Hak+WrZw03I0hAmLKO7DxF
	ADyOdhso21g5oAV/d46XH5SSU4F5l94TPEptS42TPeJT4chB29yhB0Q3gZQXc/QRoghuxVXsmBr
	inMOsMeACg3m/XTfCwSNxM9a3joLSyurAvNWs1AnMNQ38rUdZGwF5bfitQjjLIj3GyQ55JE9TV7
	quv7fjXojqw/3XQsPR
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id
 a92af1059eb24-1c9b3734a21mr25161703c88.1.1798680372423; Wed, 30 Dec 2026
 17:26:12 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260924111851.3501100-1-daniel@0x0f.com> <azWiibkZHDtSAlSe@gallifrey>
In-Reply-To: <azWiibkZHDtSAlSe@gallifrey>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 31 Dec 2026 10:26:01 +0900
X-Gm-Features: Aa3M54r--mt6yauSw0FXRRxQohnoT28nHkdo93qYeq7TL5tV0w_TvWPDzk4U11o
Message-ID: <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: sammy@sammy.net, geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Thu, 31 Dec 2026 at 09:32, Dr. David Alan Gilbert <linux@treblig.org> wrote:
> Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> So,
>
> Tested-by: Dr. David Alan Gilbert <linux@treblig.org>

Awesome!

> Some questions below:

> > While doing the QEMU work it also fixed up some of the machines
> > so they work again.
>
> Is this a separate qemu from:
> https://github.com/MelkhiorVintageComputing/qemu-sun3

This is separate. It seems like everyone is burning their AI budget on
similar things.
I'll have my bot look at that tree and work out if there is anything
we can donate. :)
Hopefully some of the fixes start landing in mainline QEMU.

Since it was pretty hard to get QEMU to boot some of the OSs that use
less exercised parts of the m68k like non-4K pages etc I've started
doing the same thing as I did with QEMU but now in FPGA.
There is a ~$100 PCIe card with a massive FPGA you can get from
aliexpress and that is big enough to fit a complete version of any of
the m68k Linux supported machines[0].

> Do you have a git with your other patches in - do you have just the
> serial or anything else?

Yes but it's a mess. Once my bot has finished on some FPGA things I'll
get it to create a clean branch for you and I'll send you a link.

> Now, to find a userspace!

I have been working on a completely static (no libc etc) userspace
that uses nolibc from the kernel source:
https://github.com/fifteenhex/smolutils
The shell and stuff is very limited/crude but I needed something small
enough to run in 4MB of RAM on a sega megadrive.

Cheers,

Daniel

0 - The current bitstreams are here:
https://github.com/fifteenhex/smol68k-bitstreams, I will make the
tools public later.
