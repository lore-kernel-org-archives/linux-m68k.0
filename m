Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423013;
	b=yFiD57yXy6f6KVqPH5kg1tfCtLm1p34t4rxkNp68V0N2X9RsSmA+EvJXOh7JF6FqMFo+
	 nXQnBIPdH6uBbrQzsLq4ZapZJcTcD+A9auku3TQHrtEl593CaBGpmyz6oaj84X2HWvs9F
	 3WVxmgbe/612OGJln51gjl2tWBpjlbQYVspNEGT1W7zf0PA6OQBeZ+aleQxcHbaraUTzh
	 dNL6eLRbBzh+OvkGHML6nMAxGB+DaMuQ4LnMreHgn7EeTOBoipsD0xBNH21oG9JngLf+d
	 eECQCwc8EXyES9LiGu59pd0oKbSpHcZcrnIzUhS4eoG6jleIPsmi9N/Mibrns4kyKXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
	b=E3eV/WIBHmbV86n2ZHXTsCIVb5Rbs+fAmBwks8RKyobzPClPFz/NEHI5/Rz50Dp7gRf2
	 EuQwYCUN+Y2Atds1I+HaKyHaqToa0aUx/BA2hOncWjoJ3A3l9WTiA6twFbZIhvoKypIG5
	 xT/DdUTRw74tDsmMmk5FvBWmgaeAxBc2rIOnRHdgylkNI5yG0sJeYEr7uF31tRDt4CKdw
	 400/CKTK3gxpapJJTOS/DWRzIhW0tCyK9vKI9f8wB/E6zpNTK+pMxdsP9oHO0J6k/9VUV
	 NhVsd3Ra3vjm/f8TLybbuX76+gIxpmsZbVGIAIOUgsg9bykE+pmwBSZzRBnFV2aqspg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Z4ZeLPU4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4633A606A321
	for <linux-m68k@lists.linux-m68k.org>; Wed, 16 Dec 2026 12:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4633A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Z4ZeLPU4
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1967584c88.1
        for <linux-m68k@lists.linux-m68k.org>; Wed, 16 Dec 2026 04:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423011; cv=none;
        d=google.com; s=arc-20260327;
        b=TxbxOo6zLizarnjnlcxDFsXZ7pJjoDBbWBltLTasdoD0qxYeut91GybU39JuGafYAu
         QfA/oKodC8vpMSh0YO8mJnQgW3aQu0vv1XXbCmPIeuu0yG6EGaX1AU8CCqY2Q9Nng5Kd
         kR1Oud5tSKwSj32k9CvtZsrqdujpaE3B1IjlZZz84Qh383EFa9v3WmkPeVMQiJccWy97
         ruCX8i+fds9n4HiNfRj4Cb7U6swCQvt49rT5ciA1WoP2+4rOrqcEQq6bjNVXqg7Vq46M
         SblE/h02fHycM+itAMhWcDYbFWAeZ938Wo1ep+h8/OMFd7ziAh/XMhLTQKs3xtOmzjwa
         adpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        fh=NUgYhwv89xCByl6adl9qMIPrykFgrmg9+vyd+XoHP/c=;
        b=hcTajnMBCBLegC16DbMTdS7j7gFpmVkXbl+WldwitouwdTYp3HnqzySBLH9K+s6aDO
         cFt54dP7qvSgLQCy3/TCdmNg5NYeec1/mZwZQMuv4yRyZF/PEetQXLXow7nhUL9fPTum
         VD0C/wRVQ2r2ADmRVCfz6dmJiowT9y5M2nXiFL5Xj4HBo2g19mfwkdZarhWrbasXWU5n
         8fyfI4mNCxS81zVWgWhkBGhitiEojMea5GnTlwywqpQd+Fdj9DByjOa+1KYqroxqrMDz
         N9S9f19NbKgT1W9Hs66t75u3cwds5bThmc/5z4wkGYB5sXYPg+EAZ6PnzWUhyWAeIZJ6
         9E3Q==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797423011; x=1798027811; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=Z4ZeLPU49FMaWLQ7bKJRNipFhCxV6ZpRioYFnJmejxuS3ZMimLnxehRk0RZp6JBeaV
         vJ+5W7ZQO19DtbAz9z6pKvb8BFKl4vYFXUhZgaUTqtykzsDGmpq5+p55XrtB2JDm+3Jb
         vlU1ERB08RcQvMQW+dZ0zzuLKcUokxgnLwRuQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423011; x=1798027811;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=QetFbElZBZ8pq0uet9BeLwklVXp9ToUuPJlV7ro3a6Ixqc1U55Y58H3H2IxCKwZ9uO
         BRkfHsInZ0uIR0xmPSTxSEEBEIY3nrbohx6UmItZ82sGr+kxJsgBObXK8TPInfmV/AFg
         1jJmiOPPt6ekhtSBeXIkgujLpOBM/rcIhPN/5pGWb5818a71YCKjNDNm15ZH2yDpDQRJ
         YJlewvPmeUW4ozg1CiTr7xpnf0+1HBrqs18hCqhquiRsoFeZYb+5+Afoj9dbLBsT1u+x
         B3ZfIGwojAlcPptxelCzaAZKJc4ERus1Z7V469OKPsIVcuytq4Qv56F65/1xzliVfStf
         LlpA==
X-Forwarded-Encrypted: i=1; AL+hErHyou5aBCq4SF420niKOvrMBpSaLF35oJNRzQWpdhfghCX5IoCAbFZqOc+Y69lKnDz1PFMTn/KKtzEx@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHvcZtyczzsDPKCoEbro9Ns3J+VuHTWQ9N2kZ58i3smgh+USUi7
	2fQ155V0GBk4vgj0+IWQvcDGd1n15rfaFmmk8POEtgicH5kLwpb7W66qCArrS7pcm2kBgb98vax
	6t095+A4EOlRDk0udbULbtzz0aF2OmfYP46F7fFq5Uw==
X-Gm-Gg: AZFdTZdXV2YefHd+3MadRcRVI2FL/wDMtr5Z0ehQZFkC0PLYAxibUVAt+7cz8iOBxLb
	6j9fLKrDCAIqF6TrYV4m41jaknOc/n0+V9udc3yCbv5X6yyO1TAYabrZhQ3jx/KB7RZz8Ouzehn
	mVBqePRrWKt8yTI6jAFzJQKGY8eIq0g0ukUCcTjUw9VsXr3iHAIFGX1Y2wcvb7Kvt9N0+cYF5PF
	raP6DyoiRMGZ8M+VCNXjPXscpGpbZwG978nH3OHErCJVvJBtoNC/WeiMR/NbnCIk++wIHK13nBE
	1zQ1JxTpTq6z8XTFz/faSeLrThUQ3Ra/Ak54U2pRTH83bkiDD4YREwFGCAIagPbkfr/I9Scm2L/
	a8LoTQutfyzaikE/5xWiVTYaSrHLsQCSOeDi+8Lt7GNdEJwisGDj9EHlD28c=
X-Received: by 2002:a05:701a:ccc4:20b0:1b7:7a81:7a22 with SMTP id
 a92af1059eb24-1b852b0c871mr2375426c88.2.1797423011048; Wed, 16 Dec 2026
 04:10:11 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury>
In-Reply-To: <ayAqXTAhftCy0MPm@yury>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 16 Dec 2026 21:09:59 +0900
X-Gm-Features: Aa3M54r21qQ5M4ndd3R0zCAWzjVQoDxudZFLUhNFC8u9E4cge_9Oo5Ahfa7gWd0
Message-ID: <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Yury Norov <ynorov@nvidia.com>
Cc: Tzu-Ching Yang <shingekinocore@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, Finn Thain <fthain@linux-m68k.org>, 
	Yury Norov <yury.norov@gmail.com>, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yury,

On Tue, 15 Dec 2026 at 02:43, Yury Norov <ynorov@nvidia.com> wrote:
> So, 2% sounds like a noise for this test, in my past experience...
> Can you please share raw numbers here, or ask your AI to calculate
> t-statistics?

Sorry for the delay. I wired up my AI (claude fable 5.2) up to the
Amiga 4000 and asked it to measure before and after 10 times with
reboots in-between and do the calculations,
it was really verbose so I have tried to cut this down to just the
parts that seem relevant:

<clanker>
  find_last_bit, random-filled bitmap, A4000 (68060), mean ns/call per boot
  (two benchmark passes per boot), Debian GCC 16.2.0-3

  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | kernel                     | boot 1 | boot 2 | boot 3 | boot 4 |
boot 5 | boot 6 | boot 7 | boot 8 | boot 9 | boot 10 |  mean |  sd |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | before (#13, track)        |  788.3 |  788.8 |  790.7 |  788.6 |
788.4 |  788.9 |  789.0 |  785.8 |  787.8 |   788.1 | 788.4 | 1.2 |
  | after (#12, track + patch) |  804.9 |  803.2 |  806.1 |  806.8 |
806.6 |  806.6 |  807.4 |  803.5 |  804.5 |   805.1 | 805.5 | 1.4 |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+

  after vs before: +2.16%, Welch t = 28.5 (df 17.4), n = 10 boots each;
  every "after" boot is slower than every "before" boot.
</clanker>

> Can you share your compiler version as Tzu-Ching mentioned that GCC14
> generates worse code, and if possible, retest with the GCC 16?

Sorry, I should have mentioned that. It's GCC16. I also asked if it
could fix GCC to fix the code generation and it came up with a patch
and the result is apparently better than before:

<clanker>
  To confirm the slowdown is the compiler and not the patch, GCC 16.2.0
  was patched so that A + ((prec - 1) - clz (X)) is emitted as
  A + (clz (X) ^ (prec - 1)). An XOR cannot be reassociated, so the
  constant no longer ends up in a register of its own. The same tree,
  with the builtin __fls, then ends _find_last_bit() with:

    bfffo; lsll #5; eoriw #31,%d1; addl %d1,%d0

    after, patched GCC:
      772.5 771.9 772.6 768.7 776.9 776.3  mean 773.2 sd 3.0
      -1.98% vs before (Welch t = -8.5, df 9.9),
      -4.15% vs after with unpatched GCC (Welch t = -21.1, df 9.5)
</clanker> (This "before" is from a different run so it might be slightly off)

The GCC patch isn't a trivial one liner unfortunately.

Cheers,

Daniel
