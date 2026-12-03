Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796292970;
	b=FUHMl5cOw8yiWNbj0hCcagCY5UUAiTkmJiuczw0p7eYR600JIzOgnho/bxxk+pWCp432
	 bJc++i6STqdXSW+YkqObejjcRSbNFQtWU9KPz0jqobWhkZuXXm/H9V6nmT2aaS6HYAJdJ
	 w4kjf5WbiyS7W/8L1k3psmS4C3DPmVh2fIfRPecmxWXGUJhrCHy6Au5jNW6UikThKOdbR
	 /a3pGxEo6TklVvl6nw9Bpj3uhTHQh+WSGvs3muzF+mpF/ghbNztJBMMacd01dktGnP152
	 L57wzTjrJY2Rzm/HKcxaCmU4qPuv2dXKzBApQUd0An+pnniW2kxh+nu9VSp7UbESvRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
	b=UAYMx7oq2wWumOhrdXLbPt531nUd04XicOS6d/VC3z/CPCRgC9bDUA4YgYr/DPG3rH7X
	 CrEDHCju1C0MgI5sqE0liPsIIJuJPYI1IRcLmrpKHguAC7fh02YKNwyEtYYBTU42hsl0N
	 ioEUwBmIIpL78dbDemvcCwF+vLAvL4wmnscz6Nq8GJzc9zqbx/wubrGIXSF9p9/ItFyDm
	 YPotvLYGWhRDHySzCTVpE2U21ORmRuhY69XrxYLxvh8zZrG+EsBDUaWDeekxZvE4Mu3/X
	 phoafGZpvVJDbZnJc64udmnZ7RlAvygDnt2W9MIKhL9mjljtI3ejBmIEk8LjBYOeSQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b="a7/4wiU4";
	arc=fail smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54951606A322
	for <linux-m68k@lists.linux-m68k.org>; Thu,  3 Dec 2026 10:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54951606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=a7/4wiU4
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5232606c88.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 03 Dec 2026 02:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292968; cv=none;
        d=google.com; s=arc-20260327;
        b=PotahUOL6sa2z8gJY9fbvNPfLSB5MzoWPCkLESlhA0rkDQHK+FSfCqBqih1uceE1on
         8XkM69y6RIIwQ/3MMhkYZOl7zR1GhMMcd8Ge35+e+v5o997mocLD38ulkJfisQDv9nfK
         APU6feqOeVXEiGoWp8UyqchjPCEbbHyfYT/0vFPjWwxKJ9iAf6wATa0R9eZWPCPT4j9b
         mAMwctKtYAhcqcEeqjtsFQcmWZe1vE8vn+KgdtP362xrMcEo5TqKpsjwOooAuyEAZGMf
         AVdvhXBBa85ZqrU7WX0jE/Dz+oz5ZPmCP7nfUCqCSQbTXInX+GB78Cv7XYj5Vi8/9Qjh
         aGgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        fh=/rbwGxjmT0juxl4G4SjykhL9KTUZaD2D1yoTKX7Kz5A=;
        b=rtiNASCOIwm7eB7/2DG+t37rdSj4tMrOLaewMjFf0/FRzu2dB0VjJI65nmq2STLKd/
         Ec8sI3vnNEOp+ORpav8YD3ZZce5iBkaUIVK9KPeQhODUZaBU5kJKwbun7iaw3Yy3S+So
         bXTNPjWbnPaBvTR5kMnBm43yp14Mw4cFmbwK3SOzKYqzJClJWmWlZlKkrwd8XY/oaerD
         CRi68NkcbwQ3zvvuo3u2gbFq0pultFUfh9BfqB/G/UhGAG0+Q0EqSs/TnYrimfckZA4P
         gIB0UkOljUNI2taIVhZbX6KHL1fxa1E+/DS8bpaMsGvxXv77UjmugQvkvLaneMSJdGh5
         Eu8w==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796292968; x=1796897768; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        b=a7/4wiU4uqqEo8Qzvx69PtVsNmLxhvsYmyi54f8G9YL9Xi6kRr03eU8+4/dWeO0zMG
         40Kyi+4A2ea1dfsYoldLgrW2qjSB5puz4TWWMAK9LuU8lsNSNilFVcKX0jGwPJqgdC8p
         3UV2KTThqARIDI7duloobSTAvmNATAesYpnPc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292968; x=1796897768;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        b=ZNMMRhzEQM/URdJgIr8huovxGWAbti0hfPNIzUBJOBEZpJJuBBeJMJs6LUWU1QuUqZ
         Jo6SlOwdjhfMs/kwcHkOPBHoasaWbc3SgUodtHSfRd4M5u4wJGDaemYulq2sMinOaA3i
         nNBkcen9IR+EwFiWtumzbwWmPe3N6tM3/dam3b0X9SprKZ1Tn6qmMu3DadhNlCR73p28
         c/IKr8l0ZzUe1XS/Fx+4GTlFR2Lv2JjWlUcw1oFOMuRXphf3TozpVwVDXfdNKcssOuIs
         f08Awm0jKlpA2tz/MTNAWLWGZhXBYIjMw3Tl4OGIYCDgf4n6OmvI3PN3tLljNLkZWnsv
         nS9g==
X-Forwarded-Encrypted: i=1; AL+hErGTim5jWUaSS54xLW+WbcV6d17SKlM3uZ53zhwZVZPt03DjsLObZ7j0lVo+u2tM7aoJld7Inkk8wyi+@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+wtXNiIMelLH6fplc2lnEibLTKVhNp8dEMvA0jXrjHAww45B7B
	lmlGKGHaeKYOfSRHsq/Xd2rDX7jg6HMnWf47InrZkykHZONMS7jYcEEPsmLGxcJWco/IwHrpWQB
	3xZnwfgVzuFTs+FqJWiGKU8ekr8Q4NAH8IW7xgwBZWA==
X-Gm-Gg: AZFdTZdTAEZ0kLFCluNgX41MEN4kpZtyrypNY7z6qkT0FulmMS2FaVeEBXqPuR58orY
	Y4RpKhPuiMuYgAtb+15XJMwJw8g1rLfEi5l4TdxrjVJ8MVpcU4Xz2iH3ZbgM3YxyHyZ0e5iMnrt
	p5HQxjDQrAn3J9REBhchC9XWcvMQ/GtIBbDzBG31cBHFUm7epdiJfAQYr32Qo4OG7QwVxN4duv+
	F749qxAZuBUjJIzgQGF6VfooQivufnY8U/mgN7ZAoB+uGyj1hnS0siNes/wHSSYUmzIZ8b8gQJQ
	oVCf0Eblng1j0hndCSmATKP7VcARnQpyuWpXZmtsTS3gPl3Z2w70zocglx5fQzobjvlsOZ+vwge
	w80WZUxZgjP3faG1D/pGpHGhSWW3JMrzkZ6dMu+gs
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id
 a92af1059eb24-1b556894b6emr46375891c88.14.1796292968124; Thu, 03 Dec 2026
 02:16:08 -0800 (PST)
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
In-Reply-To: <20261202073219.96697-1-artem122novak@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 19:15:56 +0900
X-Gm-Features: Aa3M54pPhBGRW3aLoshPbfZBo_TcKiDWrnz1sxI0CGfJmGDQN1vv-3Csr4P6Z7U
Message-ID: <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Artem Novak <artem122novak@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org, Finn Thain <fthain@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"

Hi Artem,

On Wed, 2 Dec 2026 at 16:32, Artem Novak <artem122novak@gmail.com> wrote:
>
> Add an optional vmlinux.zst target for building Zstandard-compressed
> m68k kernel images.

My comment is basically the same as what Finn already said but if you
are going to add another compression format to m68k make it lz4.
Anything else is not going to decompress fast enough to make it worth
loading a compressed kernel from disk or network and decompressing it.
lz4 also has an advantage over gzip in that it's not a complete
nightmare to do on demand IO for the compressed data.
With lz4 you have a block size and can fetch a block, decompress it
until all blocks are decompressed without much effort.

I think I even sent patches to add lz4 a while back, some of my m68k
machines are booting from lz4 kernels...

Thanks,

Daniel
