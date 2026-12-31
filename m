Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798721696;
	b=R1K5aMiUs4KjPhcnki76O1IC1UyrWKTvqjlyLyk13s+1AzsVrCR1N0oOth4/WCZwDKco
	 cBJhk8KhYSrI4YQ5qCa6aoXhY/Lq8plSHkNIfn/4pnlNcecTql+tJWfE4wMTzjjdZDhQF
	 HUqUPc8IVaWxVvXqmSIhN0w0HBVuYOzBt8DEam/VH3T09mTlMl1gUrVGSUKoAEQgn1iMO
	 gLdQnPnOJWHvz7j1fG0RYMkuOoE1/kEsm7QZvELKFzGQ6WUvsGqVUFoaFzShpsxK97+TY
	 QMtgBaMERc7d6xLQHnLjn0A4hua/1T4BqNvB56KXmbwZ0X7cYOMA1yhqHZjNJfDMVtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F9WwbJXWYJlhTfniF1qQ/rZN3CRZ7zyCHEs+ufpx7GU=;
	b=wsQF4BKKFC7PvgzmTMGZcihvUMNMwyvYlAyVwMti0RgUVWBa+t7WFcryDfQFyvmNBYSY
	 r/y4Nqh6TMk+CskGfirD49Ig1Jr6p23KuhLMUZ7+ArRlmgDrYiGOqDmPIFQoxFJM7Uo3t
	 ej+vlv6QQXsfi41FA1vyVmYOs0TLwTrldehDUBTh+fjr0PfTRSJwL6kfpm3A5XpKcQ1g0
	 Vu06CT5oCStwwwx9XW76usXOb/GbtTK9xCl8P8xxDE+S1DK+QsA/HKX/uUkcq8bltzU2A
	 AQ9ZZa4v7ej9Jnxo+QFo8E3eh/Fu/DKsWOdVpcgEU0u+iJ7YwPPt46YZ7OJHOfRdZhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=HJ5AmkpD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB899606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 12:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB899606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=HJ5AmkpD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so14124959eec.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 04:54:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798721695; cv=none;
        d=google.com; s=arc-20260327;
        b=rRhuHPtcNFdsKY+9Ctkwowyp3IkeuTChG5BAfGMiG2MH1u2nKCdRsCdDymqpAjmdsF
         pxLCCmTV39ZODjV894L2fTuMxLs50H4xeiF4UGbl9+IMRrwOUZJWxOiCh+7j7Qat7pQL
         zJOiQEyfcf87fvz2DlANe6hqUs8UAv3uxe6tCLZiCrCr1ZebcnQ/dfi8MqUEDYCEUmqu
         U0PBaiNok/6Xaz2PbV0r4gznvtxi4t9w9fgKfqBnt1a/qVMUtv/uVmO9ixgUJ8MkcF6d
         q3taTTinqnyubjRRefoClJcHCRoPebxGuQsA8icmkMdCaYZ046zHAUJ04LqXJqSqmdKe
         Gw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=F9WwbJXWYJlhTfniF1qQ/rZN3CRZ7zyCHEs+ufpx7GU=;
        fh=LN/uTYRYCJuAUQmB9rg2n+a5cBnueVankVxyPvuMx4U=;
        b=dLJODpzuZKFza5mHb74J+3+j7BIz+W7t6fCoEb+rJ6Pap2Rj+Q4B9GSt+rWQAcUix0
         yQZrqHXb3Z0w49QlPpiSfVdUdWpJjQeVcdNWS1gVWBj70IF6O+XK63Ap5MB8DQGRNaHX
         RcM0Tfh244Hhb0z6NYIT0nAeMCGptrcxht5vap1KPjRaqlicfWTTq2rbpGnGmBK9CpeV
         0KzDBqZSo9e6xoACRzEBlbrD0ey3MO3VsAl9J/WdgqQIK0XKUvamrR9kpU8G30gI3ybz
         Fn+tsbkCikhk44q+L330O7n1YnEp8qjbziY4eeEg86mZVdTrTYJ9Mmjd1/R81YslTLUZ
         4WGg==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798721695; x=1799326495; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9WwbJXWYJlhTfniF1qQ/rZN3CRZ7zyCHEs+ufpx7GU=;
        b=HJ5AmkpD5vr2nYWHz4vREsHDP1ywfp9CKKiDl+/vaTLCLxwq+TOiu9+SN9B2E6Y9G/
         4mlplqEd5Y1BovutCwAm97wt6l1anlKw78xndJkSGuYIKz9w4Y0ymITvnvEoSC7+GmP2
         MOdRzttnISVP8Fvto0iovfWnh2Vkce0UF4UtA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721695; x=1799326495;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9WwbJXWYJlhTfniF1qQ/rZN3CRZ7zyCHEs+ufpx7GU=;
        b=GXd6SBZjlqKFevocvTL5XMQUYW7r0daR7zlJ1DY92cPYyqxWqGQShfjTq4P0RpeDmT
         J5VPiaoXG3v4gFITZfO2inxHnXIoLWDw7/gnwhgV/J9ZCM3Ab99Y820sKnMVSGNtoHif
         dgpCiFzDMYNEFjzqLTPK2UWbVhyVGvcxI3VmaXKRXHJr1p7HiDh3F3+HdkhQ1kVeTsMW
         FOmFWR6QIDQmtpu5f6w2UEzis8vUpB5QAhnh3ZlxOfJcSuV7vmsDFEaArKvY+KhSMvJZ
         NMSKkLccoqfPpmV9OE72s8oNqcIWDhqZP/LIdcF/cx69j8/lnoxg0TBAwYHCgaM7GQ0d
         SWnQ==
X-Forwarded-Encrypted: i=1; AL+hErFPl+bJb87WfDW8qvB1v7PCo0Rlf/xmVoczliZU7lvRDuT/fq9w5/ZUgvo51jaUs6Hdoyd5VE243vDI@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGBihKpn+dt82iaZ9mlcP129rv80jDQDIAt5YkuyMhs6h7Z5TuW
	Nv304irWqXO1qSMpWtsd0N49X6a2wSfwKFtnPiAjHy7UVls9850CanWHkBKL2Ozr2Qz/9cjf84a
	o469pFsQHDsKr6UsxrXT6h7PNBI9V5df/h2bzT/irmw==
X-Gm-Gg: AZFdTZe8aXUjfICg5qwVMyhHkMVgmmwNa1qxQZzp+32PETRnsFj1FB6Q92sQdAvhdKe
	ApGNgPXzh14f9FY0bpZO3M3blr3UMEKfXi/+llPODKZPN4s69gLo0cEO8DJckJjZ4uPFvOHIkCz
	2lbCsco6rImJWJP8IKJ9nsQoZN6Lrzn92+oLOy3ieAWRpaFVhtYESYToxCQeH7tjxrYX1szWZ5R
	pIKCvGqNB6suvolCVxgtscmbbdUC0NOQ1glgloPxO9kyiTxX53VeyqZJA5dg/ea5ed1d402bBYX
	fFaRzYuavvSg+JdLG8F6Q3Ts24mdYQD/7qS062av65ExmEQjXBDoTddtcwPQ9zOkkojQ1nzefCw
	hxh0qB155xtPLJql81UZF+uOcsvwWFiQDx5YyxY/PFTIF1bfAY6NJ9WQ+TgDovPPgweXm5Shhw3
	Xjlx7Nh4QTXddHiY3J
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38b27b0042amr44445116eec.30.1798721694928; Thu, 31 Dec 2026
 04:54:54 -0800 (PST)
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
 <20261231111407.075434c2@pumpkin> <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
 <3f5c8cf1-716b-4f1a-b885-dc6746a7295d@app.fastmail.com>
In-Reply-To: <3f5c8cf1-716b-4f1a-b885-dc6746a7295d@app.fastmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 31 Dec 2026 21:54:43 +0900
X-Gm-Features: Aa3M54rFb_7NqmKQbiVQraAEXjIgjVT20Lq1lSgWJOWT3j2GCLcDCX3ioRMDMZY
Message-ID: <CAFr9PX=78QBKBVdz5VqC6BaZeODL3T17d_L-e-Ly4Jnhkwfz2w@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>, Sam Creasey <sammy@sammy.net>, linux-m68k@lists.linux-m68k.org, 
	David Laight <david.laight.linux@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Geert

On Thu, 31 Dec 2026 at 21:45, Geert Uytterhoeven <geert@linux-m68k.org> wrote:
> > mmm my Amiga has a lot of stuff on its 5v (motherboard, memory, 060
> > accelerator with its own memory, PCI bridge, modern-ish GPU, G3 PPC
> > PCI card) and it's working fine on a corsair modular SFX PSU.
> > SFX is still too big to be hacked into the spaces on the broken macs
>
> Why not use a smaller supply? SFX = 750, 850 or 1000W, but that is
> overkill: they all deliver only 20A on the +5V rail, and the lionshare
> on the +12V rails, as most modern ATX supplies do.

For the A4000 desktop you can 3D print a little bracket that allows
mounting an SFX PSU where the original was and mount the clicky power
switch so that the case's long power button bar thing works as
intended[0].
One of my A4000s came with the contents of an AT PSU cable tied into
the original PSU's metal case. The SFX PSU is neater and less likely
to burn my house down. :)


0 - https://www.printables.com/model/79781-amiga-4000-sfx-adapter
