Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596175;
	b=eUBPLTK1OGJ5tVIrg5Fkg/ubjXGV9uG8EybstLPAx3k8FiPLo+3n+zimq5s2/vwxGeB8
	 o5LLZCoPF3X+97tmyqHtKK9vtEFAmeki6r3bhAXg72tF5qMWYJMjEOg3F4DZeTmrjqa+z
	 QzWKAPtgbCbj/zytWxvyoDhd+x+WRm9fDmopqkoZVWTauELPViZoxBHWKZ3Bu4Qj+0g8t
	 aS4OjN9gRjjikf3V81Cyt6/b6+y876p6mshtYRnTNLvhIBLTna2jdVDz+YNtJA070LzgW
	 y7czl7lPvIx/8V6+Rb/koDreZ5Io6ZeMJZFPegZYsDvkr1ydpBWGdb5qLs0Fr43jc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596175;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:From:Subject:Autocrypt:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=biWbTtOvGH9iq70x1MN9kYsnjzAHhHOQ1JEn0HiF5/c=;
	b=yZmZYzkIZ8TNVqDBOp12gFCM6wH9nWS7NpTB1BNKLKhGwhWcgDl0xvB4dGueevfgDvqg
	 +MYwwcWt+tXe3ANmGSGJYN1/2WWTD9wsMCgXvNbO9jKgwaLsq8LlunXkABTFjj/V6IUWQ
	 lGvu4IioCI5/19L+Wrgl2l62W1o6LmOh4BaFW+LsO3+rSwujj9qk5SkM2rkSOnPgcyMTE
	 iCYIzLZR80lNc5/E6BZuuQDRIc6OvjfvijRkIQaMVRDZhZSG3a4voR5nqiU8wMbRiF9PQ
	 S0WxqU7F3WTn9AEmZJTqP9tYYJQnBYqrKAOHvdG5o//HuMi0ooWuu2IgarbREuJqvHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=pQAzW2th;
	arc=none smtp.remote-ip=217.72.192.73
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEE6606A32D
	for <linux-m68k@vger.kernel.org>; Fri, 18 Dec 2026 12:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=pQAzW2th
DKIM2-Signature:  i=1; m=1; t=1797596167;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LW02OGtAdmdlci5rZXJuZWwub3JnPg==;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:JqUVinB2/BbokKaFvynKc6t6yxpx
   DSoMhmqnVvDVDsS/ihQAVchMqIElcC6wAlqZUN+lXcEVKIQY6sSgWHtHBK51Ai3bqFOUs+boY8y
   hvrNVmQRmDH6fwzQ8vUQd7ppu6P8YowdevwNrOGz2+D3j2SMszWCR0tgiO1mI4V5glKQeGx9v5z
   y1Kh8zeLD+Lvyfomg8dQfgof0HNPy3lzaucCSGLjRO9kEhd4O9w3mjTZQxu8SidGVZSNph8rdIo
   ejxZgYpMSeUrFkiSkI0SD948jMcNkJRIuEVU2Thgop3ZGC3pOGA08ueRrcdsJn3WiKZvHs4Gkvr
   LF/VOLiEKv9ntA==;
Message-Instance:  m=1;
 h=sha256:
   7bdpBuxqG/sXOHpbPBbSJ0MmiFO9vRgHX73eUqXjUyQ=:
   4+3yznGAds7S+VVM2Vw1dEmRuouwkba6GS7XsvRYGa8=,
  sha512:
   OUgGaqEcN8wat3HmA4Gp+JBYs7/GMU8nNgE4VPlABruSQK5B9xiJ50foIV9qskYIfintqIPrneMf5A/a5UAdxA==:
   4KvPoHlKgMvF2tcCGRGMc0MvlxOy44mf6P0+m5nikuKjs3OO5Tm/t2ahXdK0HZpUPktKogseEwIyi5rmb4zmfA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1797596167; x=1798200967; i=linux-dev@morknet.de;
	bh=biWbTtOvGH9iq70x1MN9kYsnjzAHhHOQ1JEn0HiF5/c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:From:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=pQAzW2th3tny0lp6NotRTwMGxg2wwsH0EHo9XL+8Yow4Hv32V22IRaMJetRi/mme
	 FknssZqOKde2IwKypSYmHgqNbD2cHzz75S8WGcRyboc6BCqjzCSYgvjYil0XXzRse
	 A6roL4LsAIs9FP6k61TxNmFB9Svnul9/Sr9hufDW9TJa/X9+p5mtFT3mvHlbKUefZ
	 rfq2UhhYS0pb3WWle+RheSDitD5pgwnN1xhnZ0VFJhO9iqu9JCfOs7FnDO6KK9rCL
	 SA0HLEWBurCvemNcP+HfQZNxZpPdXBhD7lSf3GVCeQICbdxbYkXDxLllrPGU6kyq4
	 qEalomXwU/PEn9h8tw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MmD2M-1y520d0PLc-00kYTL; Fri, 18
 Dec 2026 13:16:07 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6BICG51p3363798
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Fri, 18 Dec 2026 13:16:05 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6BICG5dd1488874
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Fri, 18 Dec 2026 13:16:05 +0100
Message-ID: <5bb770f4-b12a-4a7c-9efc-4f35eb392201@morknet.de>
Date: Fri, 18 Dec 2026 13:16:05 +0100
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: "Steffen A. Mork" <linux-dev@morknet.de>
Subject: [RFC] Switching amikbd.c from legacy HW scancodes to Linux keycodes
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
To: debian-68k@lists.debian.org
Cc: linux-m68k@vger.kernel.org, Geert Uytterhoeven
 <geert@linux-m68k.org>,
        Daniel Palmer <daniel@0x0f.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.5 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:YvbBXSB9KdWDSjrFByk6hY1oLS4ro8RP0m2BQNvTt5nlot+JLCc
 7xSzEVVHGbnsLCxOE37uIJX2aPtwR4Tz5CNPFg7uGi1t4i8ywV4VcZWSjA2DJaAiAnT4Nd0
 kOCOuNPqRKN7rs/tMPrfF3XwX728Me0KEPrp4l+Ny42oQDaoRPpZrpgWVTBBMINWqCbdVZm
 Ft6/OKz3Iah+bYGWXW+zg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VZAE07O1ulo=;fVUaKgiUO/mmnxio5gDEaN8fniE
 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

Hi all,

I've been working on updating drivers/input/keyboard/amikbd.c to emit
standard Linux keycodes instead of legacy Amiga hardware scancodes.
The previous patch and discussion on linux-m68k can be found here:


https://lore.kernel.org/all/0a82b9c8-207a-4c71-a5fd-2705e2e8443a@morknet.d=
e/T/

On linux-m68k, the concern was raised that changing this directly could
break existing userspace setups on Debian/m68k. However, looking at the
current state of userspace, keeping legacy scancodes is already broken:

- X11/Xorg does not work properly with legacy Amiga scancodes at all.
Since Xorg replaced XFree86 long ago, it expects standard Linux keycodes
directly.

- I tested this on real hardware (Amiga 2000 with fm2fb) and was able to
get a working Xorg keyboard layout by starting from pc105-de and
adjusting it via xmodmap.

Rather than adding another Kconfig option or module parameter to carry
the legacy behavior around indefinitely, I would prefer a clean break
and switch amikbd.c unconditionally to standard Linux keycodes.

Before pushing this further upstream:
1. Does Debian/m68k still have any active package or setup that strictly
   depends on legacy Amiga hardware scancodes from amikbd.c?
2. Are there any objections to a clean switch to Linux keycodes so that
   Xorg and modern console/input tooling work properly again?

Best regards,
=2D-=20
Steffen

