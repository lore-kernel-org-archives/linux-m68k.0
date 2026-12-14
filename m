Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244834;
	b=OL1x6z8TzTgXlWSPF/Ffgr36pr1YDs/z3gvUpn8G+TfDgp8bUv6KTtM5n0p1wbrarTmA
	 G4G4zzzXid4HoMeQ6KvVpGSOlrCYMtjTIZk2bwiF8kzEQSuUJqoKzNlhoRNyfwSg0QR7J
	 W8sJFTSADpqt1Jeoq33BQYwKtcsxe8N6/OiiCnIXAJkdvRtFxn0Qo61sieWoom6y+EoSC
	 utvdxk21F3zfnImDLHk+xc5OpxyzqrPQjr0R3ONwzrHL5zjuuzfpINHIWBjE4lPjLom+T
	 KvEuOk2Steuif3C0Cf0j8uLRLQbd4/UKz3fYcXf222KyTgF0pCzx0yjAz0JmPJexupA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
	b=C1VIhPA3N7gEl4KF3dP6q+rYHEbmYaI3VK+bVSg+xMqn1FcUp7BlsTFqVstey4YNuy64
	 FEXbse61orc6WPf1CYejwz0O+aDZlQJ536QlxTLTUoaFz3rhR5yxe8PdG7uVd/ecPIcgC
	 yBNyZ5aFbu8lnP0R340EmqX4FSrNZC76xFwwmfsx0EJrSoZCGO5P0sp5ZEMV6+WxM4HnH
	 3qgWEBUbgDgSsNS5bGXP4ebOyIYUeVjIkXo1yOZMtLQS9hRJNZ6ZJwoGm5U0ffMcDTdLZ
	 MYo7cCbPNnWcyIETBheU4yIVUg+vfaqKvJlFqj3USE8fV0KF5nDfViABAaaa2xVYAlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=u4xj5vmy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E6B606A327
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 10:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E6B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=u4xj5vmy
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2104081c88.1
        for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 02:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244833; cv=none;
        d=google.com; s=arc-20260327;
        b=D3djbqnDRV1vAh15Rmgh4S0pI6vwHyeoceSpg/5/RNzT9ZqwlrBBEa/6FemHaMyVJ/
         6Qmt33ZPk1omEiEGcHM7fSVBwFIs9TcbEY9Zcmm50GjYESv7dSU5NG877bX02AszTTay
         u3skOVuo7lbeE7WoZL4+PjiBAzpjhBgjILOq+/Utu0ojmmfMT5Qh4jYXtup2yCede2Mh
         tSVte7wAg0pKBwalA+Swe8ztLz/1FF/CI4swEI+NEXlcUCwXEbQ/Wie9FW52Yc4gPF/N
         xfzy98HlVsHQ2iCeoq1ZJMlX6L9myoDBiFnck8KOR5CpvN6E8Y2set9B4gk0tsVK8F2K
         0xUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        fh=n9t4p2aJqWFFg1t9Q9Fnd6wNniB+vZbn6BMcaT/GTfg=;
        b=M4IANbcXLKMc7bPU7wiQiY7LtN2wUSsp9oLLzL1LVpW65EsJvcFd8386/l6bYqN9xm
         1igaYQ1PiHVLsJCqi/HaPuT9o4Ky3ZYy4P98lUn/m/sF7TTRAPp2n++5WLN4emz33Yf8
         1plP4pGNAnKiBhsJlRnuyWCyQXc4hxUy2UqMg0aeOQB7ErZO/3+sEe2RFZ9ui4raZ9Ri
         dYD6yHSCDrpXvLhr0ZnVDlhMvNhvahXSYnMGvTzC+v6CNYsUUCCK6vOw9TkW0kQNqCXo
         QMmbKChmsDrMkcyyvn46XOG/LDK9wJm51fowqcNIax9d3fnCorhcFH7wMsOqfMkIjg6k
         TDyw==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797244833; x=1797849633; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=u4xj5vmyHZfJMeDSZxcUjZrD+00q0tXgmGHg67bhuQ0AP94tDF66BoWGTj9ktxJNQA
         F5Ajr93Rwe+EDjz6ByQlxKJGsE/fmmKruCf3O+eh4visPVKTo8Rm6wvY8UwcNHaxtrKT
         NWC2sgNe6VeGs9fG/2aGpltUAUDQmPo7jAK70=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244833; x=1797849633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=swmXzwAEXbxTf9gHlApERFprKVrnZt6ZyHwO2dprVIGdLyAzW5aYiL2+C2UmyOwTv1
         FOMhgNbYi/GD0fill7nEKgp4O8UWMwZE67OZ0vUG3drqOeo0NXOB5fCs/YOOP8LggrDk
         Vwg6ob7MK6aGk5rn+3F0may+mHgflxKx2x1EDsgq07J2SQmac9LywNGzlwbXyc2QGKFT
         oIRibc3hYg3lfgCuwRwXe5YbI1/Yw3xRNTXIe5PHP0Ra2D8N6DbAl624vnUe/wWbF0v6
         +TA53G2dNEFtNpJNo3m6mztl3Y4SdLAtTYnDoQ+pctQlAG4+gLjiUSwUMOj2TyhkJHPV
         9E7w==
X-Forwarded-Encrypted: i=1; AL+hErGGKCYUkT22StlhduCs6/TJgQMMvbYzc96+UIhtdnkScpE5huvcuDKDlhd585yVDofINZWcbDpBak5z@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z+vrdieLZueU0FDAKG6Evk4gen6ylvE/DjKmi6jrVa7pwRdxczd
	22oo1Q1iH6/oz7oLeiHqCK74ed76IgzcOi5oeB/9Ljk96jWx2f8hXKMrBJOtyE4lHcg6LQQg437
	ZqI3iCdgKel0qPmVcoZrYkUme5fGIZQhTrWicA3zwHQ==
X-Gm-Gg: AZFdTZeN4YV3EFmmj9FwWeIpunPLEr1/ddavsiLEQ913YysWmgfjcIw2ZP9LUOFQFgA
	FEqF6vOk3NBZGLallTc52qaqooayrMXfpHQKdgoZ+CgY9WiV+wBFOUA3gGv1m10aBUF3fkqLany
	97BtrKZZRw7Wxyoh47rwKq8HdgsAUR1OcDW3RIOZCTcgLEZp26CJ/rfuyNs/zn87K+o/m1GRBe6
	I0+h1KkcOvd4jzq95TWbwFQABEYvXNfi7hkuX4HmWLgDuTz8Q5wAulhRkyVRqeJzqNjkbY6ojPg
	6vJb9ij+LUlQrQr4EkLxUQEb8cWZ8/zEcjhab/rev7YT0rEuNkjR8oVeP8QciN0AxvURM9YtXCg
	ktFnhItNx6mcxDVORCJu7uclLPcSW0AClFmXIm0WvjyDmtS1KxVTkUCU2b5cT
X-Received: by 2002:a05:7022:6a3:b0:1b6:1dbb:59cc with SMTP id
 a92af1059eb24-1b621461e09mr9187265c88.20.1797244832647; Mon, 14 Dec 2026
 02:40:32 -0800 (PST)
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
In-Reply-To: <20261213072819.2694518-1-shingekinocore@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Mon, 14 Dec 2026 19:40:20 +0900
X-Gm-Features: Aa3M54qhNKDWux4Ohp6Xvhf-WQtj23XeaZXJkfmZhSE0FuRc_ag_WNXR71JHiFc
Message-ID: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	Finn Thain <fthain@linux-m68k.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

On Sun, 13 Dec 2026 at 16:28, Tzu-Ching Yang <shingekinocore@gmail.com> wrote:

> I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
> QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
> before and after on one of your Macs?

I boot tested this on 68030/68040/68060 and it seems to work.
It is a tiny bit slower (measured on 68060):

Before:
  [   66.040000] find_last_bit:               129455001 ns, 163993 iterations

After:
  [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

(I did this a few times, all of the runs were close to these numbers)

For "does it still boot":

Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
(040), Amiga 4000 (060)


Cheers,

Daniel
