Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927082;
	b=NjAW+WPy/04YywWm3xKLlBYuzCSabNavCEZLuAM5a2nnrFzUEtLsOfOmwgNPdEaov2/R
	 ZuTfQZG+1R9pk3gjgnVDRKmhSjeWPyYpQg9Ouv8TqQu0CWByE5pDyEyQAcMJCORdejkL2
	 1AZFF3mXpyZkZzK0HVHzSVoP01C8lufaIGpHcpnz+t2Dl0kUIICOin5J5RgoM6cNawQ5R
	 B1lyW0u5EFCM9h8xLzpPWRtuOi1+1zj0tksOD4/ZR+6jCZfzLcRAyfNynT+4pUq58APSc
	 at1LfG5rgDrq3LDUIf6Ch+3MR7Qwtan3G0p0QUygf6/bev4GtKCF2GWy65N7AlCIIyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
	b=rmJ31HzCT0VA6VMgu0ZnV3e3PhoK9hkHPvDbYvDLLB3dxtHff5kXDXl5KZ5QuLPQ1GbV
	 qPYNkypOMmTxtQ8MTJzGZUf2d6vw4j0HB3iWsPYCzVYuKnYfFJdEugYfcM+23OBRPPfF1
	 pGEaq4TL9MbQzXCCSv29zNfiOwCGiHdcuqGrmVSEQuKoCDcKXiTRx15xPjTKgBY5EFtiq
	 qC17Ii0szPHzLpDJPZD7k+W9BWnvAZeC+guIlzPC3zYZ462uYjMR4ABpwDr9py7eR0F/7
	 NpEUJmHIPOmRU9Aym2bykdHiMW6TrVKrZ0xjWs0xhwkyonygNlzPwg3vqu8p8A70Uhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8XzjNoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD87606A333
	for <linux-m68k@lists.linux-m68k.org>; Tue, 22 Dec 2026 08:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD87606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8XzjNoP
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5608f6192a9so2854161cf.1
        for <linux-m68k@lists.linux-m68k.org>; Tue, 22 Dec 2026 00:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797927081; cv=none;
        d=google.com; s=arc-20260327;
        b=EjgtbWbPAzUpC8/LbKsHOxUHJWkiiPKLWh7AqxlqDzYo7KSxq6oUGdwUnD7JuHVGyp
         LDutKfsIxyRuKfFKlNcS9rpNpZ9fRjJozfZI3wreiPf7BwOVUJMGsRor1qUUueoTwoNI
         TAkJiPuVVcTNJ+7IimKAn4PmIcpq2E3TTXyytMKDYXoAqrx0nE+U90PlXeYFFWWTbzvE
         0i5H3Hh6fIEk3ShHnF0ej5ubMQp794Cg8sOJ1iCPZ7F5gV/Xw/mEE13UVD/BDx3BuPHI
         mFR3NfHlghZkFeFj93nCZ23Y7mDU0D6Bm7T59Agi+B51DYO5oEEAimo3dkKPP+5hJi3Y
         WhmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        fh=DoDQDTntAHCuYXxCKJyATTtDymcq1TkLetF6XDHosrY=;
        b=NZVw1qkec6TCNBzl4CmRgIAbzqnUjKFfUgZVqzwZqD86puXu4Nb1aa7MGgASd8K9rB
         7Fy9qkS1WQTFIbmiXpxPzZeZeK+Ji4oc54s92p+aTtGz40Wgj1I4gxJ3S010QztS4M39
         S/fwhz6q5tPvb0X+BH0RUgl5IRkkpk+jWqHf7MRVLeoTzbRIk55g2SjT84oWQzTQT/9v
         /eo5HNOxN9UWuXuqyZOiWEDzL4x+//VKADJTb/YHCLVkvk6gZ+1NZW0GyiKKZ0m4ZBDd
         TS7DvDMHsFA3rPunlNe49Xfx6DRV1lO4o+D+9mtsmh0YGrttqo5WBuyjC41wcV7mFH3N
         vj+A==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927081; x=1798531881; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        b=H8XzjNoPBOecHo8KfYCvpozj6GMDcYA5Iy5zVFiYq7NDusfcV1aio6rI7dFm3pOx1H
         ZnU2LHTXlsiiHF2OjqFAJf2IUjkPOjCu5n3CMtRtD5ZNPKw/9vebcz7P3TXD9sEXck+Q
         6prcxOYzp0RUqSONxYENZjWIaK7xKHC+6Bnl6BEl3LJXWjBTBkZb7geJvLPXxicRlTrK
         9pYueYqeOmpRYShh+vQp5rVbC5NJivcSzhEWEdbwIr/szdyHdY+Lm4DSbjxos2exhe3P
         6LuDXDaXhKstBkJ+ShZW28LzBq89SBLW4SG/z22ewET3C73ycw8PWXS+ib9sypoB698y
         DNog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927081; x=1798531881;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQWRcqKRcy/5rJxGmfbJj2eeXGzD1DEca0D4AiW2KSM=;
        b=xKi9T4zxvCiMhAH2vXLGY914lurW/tT02oaDN6S+FbSN6nHfLOmwmJtLzgD9TjheDZ
         0/ibgOR2T6GwQ9KgQWtMJv58SoougtADtiylrHtfdxl9IZb67yE0qEvD+KxA1OSG6XvF
         IOWpOhl50M3vrxvh5CnNHk/MlGaVw9pV50MqSFhxCgAvb0xVmzggoAdzTC9oG0+4g22i
         d8pPb8l0a9q7TYCCXwG3JyZhSKw0CJeMZYLJjLWYY+v6FbQ2uJGwi0OnToztK4Ef51v5
         BO9PPXaqSg4WevdUZIyfC4ppf+xP3N76/GRKx50F01q/mWb6cshp9bNMMzTtinC0pvoR
         /Zlw==
X-Forwarded-Encrypted: i=1; AL+hErF7nGappAJ7h0uNyGObJ+QxoQOT95zzg6JK0QiBCve+nES3MEagnZbHsVvCs5xYB3m6qcyKQYvyZACV@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEOu+1l25RhacefpYiReXRg/UHMq5obhZbSUzYOrMTy3Urpqv92
	GwvjCZ8xdMm7hDXYmhNaUTupj/dUxeNFHKlBAQ8VUD2DbRjX18XXNcOQV4JrU72VFcwUj4j1NuS
	C9f3EDtQt3BUzqL7cRPe5fGV5HYqIFkA=
X-Gm-Gg: AZFdTZcibzdTKb8XlDeqKNN7yPWQ4Pi9pOELF2xn++msxmIW7Sxa08H1yBKeUxRem21
	jyDMdo7kwUyJjd4GWSV3AiU3QcEBAptp6qyO1BUUgAQAAGh73673f+sV4myG+mi2JhiuaTCV6c8
	pJRY7UIbJlTiEaUu15qVZqOVbHQi9w/4bw3eaa8KIZ+cI6L2E60A7M+YsrmkYQHWkNOZpLSbiUz
	zrZnnPgMUkmCGXyphayydEYBLLBOgcjGUUN2yx1Dv/hjhbNix051yMk5R9LiDcMgAZfJfK62LEf
	R/GKM96ZZr+q32MKXCNNjmeFZ1Ic1FzSQ/fsarY0logvelrn1tCL+sEi1ostDqxDXzKyghlPvyI
	XZ+G3qAk/cSECBa0enyq960VGmLbkw08x/AEmC+nuhomAaVrG01sAxlnV3dYAQFV//avWbVfQvq
	DsE2ZIueZfsQJO6Xg2lIyv43DSaqZEU/J99KbB
X-Received: by 2002:a05:622a:1649:b0:560:29f8:d8aa with SMTP id
 d75a77b69052e-5608f3d439dmr22171261cf.7.1797927081123; Tue, 22 Dec 2026
 00:11:21 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com> <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
In-Reply-To: <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
From: Olivier De Smet <olivier.2.smet@gmail.com>
Date: Tue, 22 Dec 2026 09:11:09 +0100
X-Gm-Features: Aa3M54p6IqL8rLKb9jlAp-F7NcaVdhXi49o4iDoQUOzhS_zAGTUHpGCxF7SS8NA
Message-ID: <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Daniel Palmer <daniel@0x0f.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

On Tue, 22 Dec 2026, Daniel Palmer <daniel@thingy.jp> wrote:
> I let claude test your patch on a real MVME147 for a few hours. It
> says the bug is real (it reproduced it) and that your patch works.

Great, thanks a lot for testing on real hardware. Could you reply to
the patch with your Tested-by, so the netdev maintainers see it?

For the record, in my emulator it shows up as soon as the CPU is
fast compared to the 10 Mbit/s wire: with a scp to the board plus
"top" in an ssh session, nothing in 15 minutes at 25 MHz, a NETDEV
WATCHDOG every ~5 s at 50 MHz and above, and none with the patch at
50 MHz, 200 MHz and in turbo mode.

> Doing that it found a second race and spat out a patch to fix it:
[...]

The analysis looks right to me: an interrupt between setting OWN and
incrementing tx_new makes lance_tx() walk an empty ring and clear
TINT, and with only two TX descriptors that frame's slot stays busy
until the next TX interrupt. Taking devlock before the hand-off closes
it, and dev_consume_skb_any() is fine with interrupts off.

Will you send it as a separate patch? I will run it in the emulator
on top of mine (same load, high CPU speed) and reply with a Tested-by.

Best regards,
Olivier

Le mar. 22 d=C3=A9c. 2026 =C3=A0 06:30, Daniel Palmer <daniel@0x0f.com> a =
=C3=A9crit :
>
> Hi Olivier,
>
> On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> =
wrote:
> > Not tested on real hardware.
>
> I let claude test your patch on a real MVME147 for a few hours. It
> says the bug is real (it reproduced it) and that your patch works.
> Doing that it found a second race and spat out a patch to fix it:
>
> <clanker>
> The second race: lance_start_xmit() sets OWN on the descriptor and
> only afterwards increments tx_new, with interrupts enabled in between.
> If an interrupt lands in that gap, lance_tx() sees an empty ring,
> retires nothing and clears TINT, and that frame's completion is lost.
> The fix is to
> take devlock before the hand-off instead of after it.
> </clanker>
>
> diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7=
990.c
> index dc709e4189d5..710989075bd5 100644
> --- a/drivers/net/ethernet/amd/7990.c
> +++ b/drivers/net/ethernet/amd/7990.c
> @@ -586,7 +586,11 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
> struct net_device *dev)
>                 memset((void *)&ib->tx_buf[entry][0], 0, ETH_ZLEN);
>         skb_copy_from_linear_data(skb, (void *)&ib->tx_buf[entry][0], skb=
len);
>
> -       /* Now, give the packet to the lance */
> +       /*
> +        * Give the packet to the lance and account for it in one go: an
> +        * interrupt in between would retire nothing and clear TINT.
> +        */
> +       spin_lock_irqsave(&lp->devlock, flags);
>         ib->btx_ring[entry].tmd1_bits =3D (LE_T1_POK|LE_T1_OWN);
>         lp->tx_new =3D (lp->tx_new + 1) & lp->tx_ring_mod_mask;
>
> @@ -595,7 +599,6 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
> struct net_device *dev)
>         WRITERDP(lp, LE_C0_INEA | LE_C0_TDMD);
>         dev_consume_skb_any(skb);
>
> -       spin_lock_irqsave(&lp->devlock, flags);
>         if (TX_BUFFS_AVAIL)
>                 netif_start_queue(dev);
>         else
>
>
> Cheers,
>
> Daniel
