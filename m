Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041508;
	b=lp1lpmugGjWQS1VWYlNDcGlqy7i942jDrnQCFS3hZWS9WHxCABYMuVSbrItfq6R++a7c
	 6FqAIkKUMRqUVtxjTrZ8yFE3q0sTCkXk/b3+D6KJ4uF6nN9HoZLRtrqXT0zZdOZybeB8m
	 Alut42VDkXfPGSt+YfZFl/eaPEChQWRAB8uUtvnPSzS9PBQBmXhIissQUrrV4qo0UO922
	 lkdoKHBEJjT8BnWeMYx6CaFs4vNVDtwVEzJW7VoE9cdwKEoB93SAPOjaGymgxuN+Nbmkt
	 +MilFRiJ2kagSw4REGVrQsAqmLFeGfDwrMQShNsmBg9BA0nfYDHC7f4hg/wjPHmCqvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
	b=GNcQf04x7Vp0XBCo5N8TG9MrVBgFquj/mOCWzvpyWak0461rUPYfCxMUcUZGezmJ5nAl
	 HbnjkzSUDXqNIR7wkYxHeQn25l4TlsYCdZZYdslaVy/qIQ6dOzdLu7k3iyCACxK1Mq8CP
	 LaeYlpvENuJg6vV0oFnZEeIQI+tqQNRDIiuHVNyKetKa/AjmcJpxaehYvxFf81eSxw950
	 /j2UCtiUxpTjR93rSnPwSXZywSkmq43gSlV6B/4qbjVs64xL3dMFws1fZ83v4II3k7Gd9
	 DLDclDVDiUPVFUS4l0HPKQwyxZO19bCgcfiuXqimGl/+bkk+Cl2fy6G8KPKU2dEoxwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="kCeg6ok/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE7606A31C
	for <linux-m68k@lists.linux-m68k.org>; Mon, 30 Nov 2026 12:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCE7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kCeg6ok/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a194350so591468666b.3
        for <linux-m68k@lists.linux-m68k.org>; Mon, 30 Nov 2026 04:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041505; cv=none;
        d=google.com; s=arc-20260327;
        b=XFc8nNZOpm3VPwJXwAV2gFusT58S2Gh72D00LD3KRr4VR7G8n3thIejI/5aZqcV6vS
         +ofv96y19HaSLmIpKz9cziI1xImoX+NJ7O/R1XpwR9SOmOa5FIIP/HkVC7rRqiyhon/u
         cYq7CONHOZmfTWpHmq1abhEza8CggZ4btTTqUmxAvQT9JGYsXS2kBfsxy6YKPvv3U+NK
         LTdUYrLVa6ap9quiDdfmmvSrzXrl4363r2xXluqz4iKOCsOlHhn+/u6zRrYsWxUmkSZR
         DX4HAr1K8jZVEjGylVSpjQhUhj+yJLs5CW3jHNks02WdCpLroqgSzpJUxeMgTA+1Kkui
         ybcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        fh=VLaW2ik0OyaATme8KOm4kpkW+MqEHwFA5FQqlvwb1wA=;
        b=Ia3mfmBK5uD6/zu2dDxsSBC9pyekmG69/BqnJRUCI/Xrn9yDmw2ZdX614/kVnQ6vY3
         kDxblZT+K7ARy2zip6cXRGDoO45AEc04u65f5B/VbtUSfRm0ev1AKkpOIdegJn787dE2
         Uyi5nrN1BAWMpdaHUsKNWQiZxoYRslhzC0TPyj4RUjHgwNFv7l0ZmEZQVUkggWLAl8Du
         uNEVvJN5OF9hTrIVexdrob3C/LwtOPmX2qLBhGanQwvI8m12b5VFnWb8EYDb5rXJwtog
         CnfkjGojkUSixFfM5L5vX0Q1I4imtSJFGGwF9SvJpMM5y5bXuw30by25qrVIrNqkhtG7
         Ms8g==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796041505; x=1796646305; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=kCeg6ok/ety196Jlz3N9LyEwmuoOa5+okKK0VPTQZGRNjoqzTVH8odkGmNJl+m2x3N
         mB7iXr+X/AGf1oVoSQ5Gmgce8YfA34ePlCqomyULj+PxH4o7kyFYnRbaDDPtGBebovQL
         o2tFkLzZxMQlpaPFVgW5i8wkjca0BgtFwD1rz8BAMflUhqF2ynVgoJ38bgsmz1Vqv/jZ
         AuHa9XT6k1820it+28G5BnCw1yBi4YWctRaZ7nUBQ0tde8AvP9FbGKutvjEOHwhPALls
         e2DIWisjZZZL3GjllRMRqq56zJk0kMuUKFkLWhagv8khWgGlFLBrOxfs1J1wlIv9ZFkq
         uRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041505; x=1796646305;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=EezpQ1TnVIRuDl8gb+N5FPXStYi/LJbs4Q3cxMVSH+mFnJ9edAJ+hfN4dcHrbSFydK
         uwRRHyP2QNm4BAzlBgnsW5sAH7fSEAgBs/BnwCY8mdx/eKDX/A2HW6ZQnqVMpi4Ptgt3
         9WjVY88AhAwQKqgtM/U+yG+rbpgZfqHcvFiGN/rIV6VlwAv844gHaPAN415LlJyGMGO8
         Nf8PKeKZAOpJnjFFd+zRaUzOMefm0zJcHDFd7jbOTV3qBV8xky4xRN8KaQqg7NGp6lQL
         zF9K/zlvilJzm/cKGJXfa8KWlY3sR6LpriPWUqHcL7WbTLire+8vNcpYiilatCP0mutv
         lP/Q==
X-Forwarded-Encrypted: i=1; AL+hErEWD8bvb3ZIgaQ/IDUBwfLuC8TgQwaQ60cKevoEa6wVf9vo1lJjCxB/SJNxWY1ltL4b9KdXBB8Hy9c2@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+0ntSYY8rpgsRFmGKxKJT/7C7uJ16WYxjcdOwXxE44guYyZQk3
	e5bgym1/MvDazFzIWWkqh+QKSy4vmB2ZYZ3u7bmZNTH857c2hydryicNDeOXuA2bl43Uch+xkmK
	fnke6Ba4O9dHxonvxYid7sa3WZ+6cB0gTrlJiTEA83Q==
X-Gm-Gg: AZFdTZc1HLLE+gn8Gq47PXVW0uvzZbsZhQ97HAsubkZWpb2VzvGMkbQXpwm4OiDWqPL
	iQKUWwZ5yX/hHjNGm5uweiYljAsxH9fHWfxZSoTCg9cTGlQ9kPXiMt7kajOe/7VM4lFuuIbYNnq
	+jibsD8kPwvQpYzAqC6wF54VcpK7rK+vjfN7pQtR4zDL/VQx1ub7jTFAA5GwjqswdeRu5byIVMu
	Hqm4KZ8St3ZKCYHB3FKRlCF6nbhDy7qqxBmXIZ4R4Vqi25hVKcI51gMpNlZ0UvhHPnrIHuSOmjr
	22yNTiam3LiiYAqo4u4XCR7yKIFuHug0Z+QNwnjq67kqetjN3HlcqA//URZmxjwAlg1+g9ySN5A
	lUHitnIoTqm1T3BuwlfA1+Yxnk7UoekQBhw==
X-Received: by 2002:a17:907:7b85:b0:c51:86f0:ae2a with SMTP id
 a640c23a62f3a-c5186f0b021mr1714349566b.3.1796041505241; Mon, 30 Nov 2026
 04:25:05 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 12:25:04 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
 <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com> <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130121359.3686507-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 12:25:04 +0000
X-Gm-Features: Aa3M54rievFrCXNIWPALlob-Ypy37uudcP8x7dlVnHYN-OW5d7Cu4DjNXPKgJxQ
Message-ID: <CALSJ-wBsw8QqiOO5tLr0-4UbB2OE5FGzsPvp=rFwBE+gJ9kZ4Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

YW,

forgot to add gcc info of the compiled kernel:

Using built-in specs.
COLLECT_GCC=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/m68k-linux-gcc
COLLECT_LTO_WRAPPER=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/../libexec/gcc/m68k-linux/15.2.0/lto-wrapper
Target: m68k-linux
Configured with: /home/arnd/git/gcc/configure --host=x86_64-linux-gnu
--build=aarch64-pc-linux-gnu --target=m68k-linux --enable-targets=all
--prefix=/home/arnd/cross/x86_64/gcc-15.2.0-nolibc/m68k-linux
--enable-languages=c --without-headers --disable-bootstrap
--disable-nls --disable-threads --disable-shared --disable-libmudflap
--disable-libssp --disable-libgomp --disable-decimal-float
--disable-libquadmath --disable-libatomic --disable-libcc1
--disable-libmpx --enable-checking=release
--with-static-standard-libraries --disable-plugin
Thread model: single
Supported LTO compression algorithms: zlib
gcc version 15.2.0 (GCC)


Regards,
angelo


On Mon, Nov 30, 2026 at 08:13:59PM +0800, Tzu-Ching Yang wrote:
> On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> > it works on mcf54415/stanmrk2 board.
> >
> > Tested-by: Angelo Dureghello <adureghello@baylibre.com>
>
> Hi Angelo,
>
> Thank you for testing on ISA_C hardware.
>
> Best regards,
> Tzu-Ching
