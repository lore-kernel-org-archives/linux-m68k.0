Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620349;
	b=KCjIfjqiKSWslPy046iwuYdBZ5zTXbdQmD2xc+ZRmI38sv2KMK7O4qkio/HA0tol28vR
	 7M5bOrDcsk3Y0deISkBiRGqvXViDxpdHxjPaoA4nM2h/L0ws/em+1zuOBvhPTG9AcosiW
	 OkG1epue75xFAIn7jLjhR2tGCXF5yFCfre5/AEGeNuhY5GBHQai6pamW4ac4CcLv9la8b
	 P29WVmB5sNBCxrmai4Lwf1PyhwaIqy4gksMBaM1hTdEQbnnHvgjJYML0To0E/HzYRJlnA
	 lwIky07du1NTPCOQ7O37gShIImlckbVNAYdrECHqkC6p8Eg+Wt9LYQbPJJH7xOh+7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	b=mRqRdGgffgGfFcLMOslu2MObRv8VSHsv/0vTNG2eXvwofBHYe5KT8+RDOx/KBxicE7x2
	 HZHRqgXw8sG7s3K29CJNmpaOR/D0l0KK9V5mdc6ePtGWWO13b9aT2zbobwH9PxEJu2zK4
	 IvoAGzYxc9NPwVhJsXYoGsg9Qd6NLRjhm8PozbWRdAUvpS5z6+xhz8KiMM9qatuvN7r0r
	 +EdQJT3GIWFTZKCDMke4yGrRmEIa/MK1h8Hy1G8W4djGEZMoyFc9B78b2dYaOJqcTxilO
	 RHQXG8xvFuauA6P8IV65aJS3OqQYTf7TQM71BBFswbRRJeux12nYVtGQStntMNeP37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYJEgcj8;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BEA606A33F
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BEA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYJEgcj8
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so1352174a91.1
        for <linux-m68k@lists.linux-m68k.org>; Sun, 06 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=zYJEgcj8m3FkoO1H6j0JoqF/jInVeUrRfbNHQfWWed5yf9rB4v6qiufnVShto5+Pp2
         QPTqCTSarKS4Pz6UdaQtoayUic3fQxrXLbzt4gg7vAyIAwkoS7zoTCrzqYhv29mWTOL1
         MV1BjMkfG5zTr0ibKRXRhs1iKJ3l4JP4kHO57roLqCgPLVpqAy+sGaKcPb0OmetrbRsk
         ql+9XHpOHvMWAEx92KUENdec8cdiUVak9csOAV1ebOPWic9g/AOrSch/zMWd+Z4AGI5G
         4qPdCMe7BvgqTHnNqUZRp2uDVgOqmYDkqef1FLeANRK2mTdXQ4gZf14Bl/6De7OxCcUI
         qHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=199BZS67eIqPRQaVi9e5KbPFguFrIK0g+QHwv+vT+AwnwXjLmew2SlKZ63j6M9my/+
         d1Czk806zBRBkhLz9fKqoEKdII7SQjYxG0SXyvxPiJBmRuiEaWtlv7Pvb3mQnQaJCmNf
         8Wq1mdCUnm9YHcZ+oL5BdnxStapZ/TX6tRrlMQepAaERQu9GvIfJZkJUfj0cFnb+0jBB
         AyyO3ZYzd9Mc9z7SPjWuT9lE8WefiGDsJyoID7J/T7bkaOVEZksKHaao5c5Cge4bMngP
         HqTSoLdEhh6D5ynhVq81tsOieAU8JjBvudzNLuYahSd40+9XXgrZdfhTHjnxqKBCIPu7
         Qaxg==
X-Forwarded-Encrypted: i=1; AL+hErFaGRGN2RQmbO1avpcp9p3I1cXZIFeB2OtGIjJfhhqpx+p8xSx3yNnicl1OxcPnHSat/k+EMCn2agr0@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEfLlpijBjVngTQB4H5mB0StDvfastzqKR96nPKK5aabsH0GVep
	Nmdg154ineOrL/OsmMWapKzjC/ijvfZQI7gYKZqkJdOjBmf7d18PPGbf
X-Gm-Gg: AZFdTZfpe0G3lOQxPg1lJXkdJZk0BPSYDT1Msmfgsy+CIzDPzq/iTQs9Dxfd6Bg/ysK
	tmU7BnxlCT/X42xD89JWgvKl9mPYrln2ebYsd0Ht26MxZdeYSnx96kfBERGhQse1SjBnNz3bhgq
	uWmAfgbeL9w9dVthpNo4jTiLPeHUHOlzr9VDM6IcvOK30ckWmzbFgN27vKWgIg39Rdp52uKfNLX
	/QVj8jTFd3/S52INYBTjRXmvAYI1w28/q/fL3AZTFYGsVl5I/Vw/dC8xgPOJu0ZX1Vtd2ZP/iRx
	zYIbf92vIJ9RZByziMKp/CEC0s2SraTT13jMeyJxvaxEnd2NCmfEZOfuhn2E7bjonxiRE4SPUMV
	vyLixKSncysSJegy76qd7DcZcR9idPSTox7oJYS5nyfj/Hly1BCARiZ42ADBiGv8BW8u6GLcf7y
	6sAqJu46E7mYhlRnXqC3j3IbMLdL5yRi/NjyIkAqmCMJsmcq6njPbnumtKMexT8LZ2lCMlFlU7q
	86ij+99G4/Mlrgnbh41rU5WJyFAWiPvIDGJt7kpXy14+z0PcG127fJA0m2tX32cY/wkujJpdJYY
	MIUSHlxxVs7NcC4dxmFtzv3UfmBvbTulkZnJs0+4ooMSAUhTloshQ7PM9bxGuRYAW9k8kGARjgL
	krqSCVl+0tdIMG3v+9UD5uBVW/FRXCe1oV5x3ZseBbtyulMonCcPUwrsHDAY0fifMO0jBCB57Ha
	nSSLnaSn8Wtg==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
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
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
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
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan
