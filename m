Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619833;
	b=jeibTLQZ3XJFVxesuMxbBb0SOp2FuVHfs61+bZuIxCrwORhRe71+arXFI4nufRbp9VQQ
	 mRTY6215hdP3q+x0zEqSDvA5X3AabuqSsWjP1bXJbrBFpqnw2Lw8jnmK0Sh+142YqlPeT
	 iLpkDlqiYhvzAcxgJwxd4wbQWR+0jSsAfHgnVr6k964IHiGvlfrs29ee7OEZ7mwe0nF25
	 Cbs6aanmAWkJ4T7GrJ6Ib44b/Npawe1rUlzgXJjKDJ1oRt2MKaVZwvp5VkAb+i4ZOLXl5
	 hKmGdhEEh2KndRWIEG+zzDZuvoS1CjB6Oz6fgYKgTQZXUbxZ8Xq5hNFpiNpY4h8ui0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
	b=tcJtqG+lRBq+MfoG9hKLR+3/UiayPs9TKlvtTYrpKrvn3gEePcPkwj+IKswzVM1QiaBS
	 OQ7sOwv/XamtjmqVajl1ZGkEMAcvyt+nfwBnIoekv+qBI1gb8cqx6ZplFL8ISRLxuacIZ
	 UqMngMWWErHtEvXS+ZBRPzjoKaQEwvhu2XoAo+LGrYkJuZ+6Cp3XVows3mMxy3Q3M9evU
	 RVied2LEnVyzCcg42vkKdMINmP7D/+npjDX7iIUJVHYNyiSJweVPhLYf4d8aE99KWisfb
	 tSGgZH3KLLKQM6E82uZBTkjhI318XAondCaYK8qU8hlgJELNc4s3f3qAVR/n9xxnCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVG8X7He;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D777D606A326
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 05:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D777D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVG8X7He
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so1181139a91.0
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 21:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619832; x=1797224632; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=qVG8X7HeYeXgR3K8VDNRHkZ1vR6mw8KOFAwkVHv4nzt20XgP3BXEimhMO4jSZJUPt/
         aeuBvsgUy7YAZzz68RwxNoC0MNnH5MAcE2QoiWmUlHYJ7j8HJRQ9vLvgoOYfeoUCstXJ
         xTDMwIRbn9nF5ggKeI1VKefqhi1orTw1fP2VXwB6hJ0jFEsi1r4R9opHI8ZYlAdSVevK
         73fZtz28s4nh/90MGAiaUJ/2gaGDYrls06UicyAXo3rD8Z8md2y5c/5ptwANf42Dn9NQ
         IBeAI0aXgzQLUl1lkrtGQBl0u5VCGIOZXX4DoxwQDhAEOwFBrzJoeYSWUAySlwD9J9P/
         fIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619832; x=1797224632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=vwcm53Gg4w+amDu0ZwQWsTHNaX56AZNeTzr7tSsrOBqFbaqXpVvsbzO7AjkNNIvOFm
         3B3v5v3ZLUhzNwn3YAvsDJdRqG0+AF8GQjDl3ezjgWx2RqMXGfZew7fP+XrmIu39MVrb
         Vv8WZaNwl/aNjl3S5SbWBfdW+EXXyb0TfuM2U94dHIUw4GGlFSSamDqjSkp1aCd+f/VI
         N0/XFQ65iLhkvnSUvvhfL7J78c+EwdumZRq/rDUiTBXaqhNsObPyBe+s7p07ueb+2X1T
         mDtKMutE/4HmCB7J2Cbt+DqpwP8lPec9e75KNnRevgFs6/f1X/i8/lbKAnZqG32zAIs0
         +i8A==
X-Forwarded-Encrypted: i=1; AL+hErEUw36DrvBHMMC5rMcICLWy3lQxggKdT3X1hGFUUV9aYdM/PYWvrWlKRfh5fgPKvKgMVQHImfQVPlKR@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uF+nq5mBbHOPjjMtt28fC369pYYgTPSttBpaEaOF1PJY/60PyYo
	4o9oX13o7Z527ldclG+SysE67jrLwix50CedNWdiNAYYqYpBf7FErvfo
X-Gm-Gg: AZFdTZc0cDiRy4JjjJ1vHTnmmwmm+nwFrjB+JW1DkkvCUjgPm/T8JO26EsuRzKpRHWP
	8BcQxxUgzELRnl8muh+MQx3gOEzpkBVG7JI5CP903AVy8ZJnPvEKiNSyxe0aPpQsuojGDejibmR
	hAWR71Vekoe4vgO1EWdN4Rd3nYt7Nho83He9HaAavUr8+AqIL8sly9Ra8T+JH7iSjZiOInnJREA
	Qcg7HO+X8ziu+2tHZaezfFdsmINVp2QycpqqCfiNgHIblfgFqEzOI7UiZOIrtQ67Xt4+f/xFS6G
	WIsSXGtORwcgz51BagzGtAqDDNiwZTzwzqEn5eAPM5dROqJaBH/fA5qn+zcJWktKz5jmTJ6Yf4Z
	aNcl+djbvzNKXnNbDuFzp1XArfWWFBJX50AShKlcOoH+Jz1+04qkl8E4KG3pU5olQCmec3JEdUX
	BFCIDQuD0K9esp3ZMOCaacQUttU+LjB3DX6bgBsssQmVg2H6AVnGDUHNrN9FUjv99bZLDKq/xjD
	/ZVdh5ImPjTE3fFgXcbH6QTWJ/X9SGnRgtaqsWyVG/N77cYqFZlerAXmgPfVCKdOeJtK6rnqEq+
	3YyQgnnD7SewA+82dAxzuTJMalk8AzPDG/QRuX3d8NHsmGUUKLUw7NIgklS2t7EaO/T+ojzw02O
	IGARFVbUCN6D5eVG0hY8YqAxx5Nvs2qftFNHlHuACi/wJWyzvtC64hQSq7ITt1quFnkxm5mNkL6
	8aRtIO/U4mAyj1//E663dn7QI1CzjRg0k=
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr8908694a91.60.1796619832180;
        Sun, 06 Dec 2026 21:03:52 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm20456871a91.10.2026.12.06.21.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:51 -0800 (PST)
Message-ID: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Date: Sun, 6 Dec 2026 21:03:46 -0800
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
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/27/26 23:33, Qingfang Deng wrote:
> The BSD-Compress decoder assumes that accm is 32 bits, but declares it
> as unsigned long. On 64-bit systems, consumed code bits survive the
> left shift and corrupt the next code. An x86-64 PPP-over-PTY loopback
> test reproduces a fatal bad-code error on the first compressed packet.
> 
> pppd normally requests Deflate in preference to BSD-Compress when both
> methods can be negotiated. If BSD-Compress is selected and encounters
> this fatal error, pppd disables compression and logs:
> 
>    Lost compression sync: disabling compression
> 
> The link remains up and traffic can continue uncompressed.
> 
> The core compression routine has remained unchanged since Linux 2.1.67
> (1997), and the decompression routine since its introduction in Linux
> 1.3.33 (1995). Later changes have updated module integration and
> lifetime handling, kernel APIs, allocation hardening, metadata and code
> organization, without correcting the decoder's accumulator width.
> 
> A related problem was reported in 2024, when review suggested using
> unsigned int. The decoder still uses unsigned long. The PPP protocol
> drivers and compressors are orphaned.
> 
> Retire the optional and unmaintained BSD-Compress codec and remove its
> Kconfig and Kbuild entries and defconfig/selftest selections. Remove the
> unused internal DO_BSD_COMPRESS definition. Preserve the UAPI protocol
> definitions and generic compressor interface. Deflate and MPPE support
> are unchanged.
> 
> With the optional BSD codec absent, PPPIOCSCOMPRESS returns -EINVAL.
> pppd already probes kernel support and disables BSD-Compress negotiation
> when the probe fails.
> 
> OpenAI Codex assisted with the commit message, cleanup, and PTY testing.
> 
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
Hi, Qingfang,

Thanks for this cleanup. I wonder if this is a record for the longest 
broken feature that went unnoticed by users...

There is a remaining reference to BSD-Compress in documentation:
Documentation/networking/ppp_generic.rst:(Deflate or BSD-Compress 
compression), as appropriate.  After this

If you fix that (just replace it with "Deflate compression or MPPE 
encryption"):
Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Ethan
