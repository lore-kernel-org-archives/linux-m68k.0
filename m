Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499884;
	b=KfH1/+EyTTIq2HmZsUkvf3d1qNGnxg17jKiIC+iPQ67bMxkx2FqKnyolH8E441P7pZrs
	 V8SU0N12wEQgh4HGinMZoYglxrlNFbWJaIvIPQCL/jrpP9q60m+SsGlBaE0aqjXlmVmbL
	 X6C+8BWN9QNCWyt3GKSkGBmUXBlZOJ3mxCHITQHAuhl8wxny+7L2u4Bux/IBJ9T9JrdtF
	 /V26sVl/sml0+UO8gH8XpZtre2KxdzC2mPOm1ZSV+ElvlKMJI8Ck+MD8SUIahJ+Ze6RqN
	 KKdCYEkJFVXJ39nJPQZd6DKMc3yzIEfm99wtDAZTHjXKUyzATnxRP9Vyvn4qS68yR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499884;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=KB7Oef2LPtcc2ENOCMJWb3T426m7r4Neg01e31hvRoA=;
	b=GCGBPRlcwuAAIaKrb7NRheqRk34tf/moW/HN+ZdJy+g6EJIbGd/tTKetY6iY7DEALYsh
	 LfM6dAIV7jpdsiHeExSbLCBk22ee1OyVMbvBEk5QRDU0CC4ydVDluoUIxEjDRK61jM6Pb
	 UBpn6Qdt5p7Tls98Cl8JZnz+4dn5KuDi5pl3LCqSqIfVcBJe31OKSynA9RAd1oMGTh6NM
	 elFUIDGDoTQUt5O8+jvEaSBcHkrdEZA/gbWMrRPRapczJTSL8ki+IjZr9MSb9hyAGX2Jq
	 tut2kI/9lyEx68EwquUaS84M7+wS4ATrQY04qB60zqA9VPpMfGNuTjUAHo3w2tXvtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=czietz@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=D3KlZMv+;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5724B606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 19:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5724B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=czietz@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=D3KlZMv+
DKIM2-Signature:  i=1; m=1; t=1796499881;
 mf=PGN6aWV0ekBnbXgubmV0Pg==;
 rt=PGxpbnV4LW02OGtAbGlzdHMubGludXgtbTY4ay5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:D7t4ARa1iTXrzdbdzw0ZLae1ZnL8
   5FbQYBanppFhAJT2amXmcxmzBFFQLAC21cEaa4snwdBSCmUvr80PWspgubiFvHCL2/qbVQwJDgu
   Pc/S/hBEjEMFMyIjp41O9AvfjoZiAPu26BzqlqKXWHf2lRlKvpUzCEGR2q0M9lfzR2tnEk+gX1X
   7y/xEQ/k1HG78nq883vDHdGAy18yhrci6lhZipP9BtRhNs1eHKiqpQsg5B+MNttZ8GG6zauN+3X
   gnWHDK7VI2LFGVxA+Rgj1sTBcAOQ5VN5TCehUQBNDZNvSI3p/0e4RMHBZ/SdUTilMAT1FcFEQZi
   ZRevnYk3Q3anyA==;
Message-Instance:  m=1;
 h=sha256:
   SI4pnO5aeOB+IXnRm1NuYUym+EX+WdFw3IkQ5AS1CIQ=:
   KB7Oef2LPtcc2ENOCMJWb3T426m7r4Neg01e31hvRoA=,
  sha512:
   Ro82irEj058djp3WNmFRNuEXGEgyE8ouZ+dsdUQBbbkdS3xUPgs049ElHgr2aK1Fu+8x3lLaIwKdBFN+SFV2yQ==:
   65KE7wVTGsZM3tfaky953iCYfuzCfbwJVymLOZPJ5NLmKFdKzzMvGVYWlY7pYQTOrFoxBhGotapfBig64LitXQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796499881; x=1797104681; i=czietz@gmx.net;
	bh=KB7Oef2LPtcc2ENOCMJWb3T426m7r4Neg01e31hvRoA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=D3KlZMv+C9YAoAHBgJsOMvwdMjKSzCnU+6zWzil9VJuOMA+Gnsz05uG/BLxT/atx
	 lVd0y9R1sMAEFBlO1cBlojASr1Ah+lhl0yI1I1t91clpCCJSwjHvvqkj6X2zUomEt
	 nCk645Hk85x3+fjqW5egZgwz6Q4A2Dle9Yyas7/zyZxcSPjJceIp5zw/uJngOUviJ
	 H73cR/4vs8DIB2Mx7mWuW/tSPkw6vgU8gnB+84OKLM5QzOXrG2Xaz8LgggzC8iyk6
	 YD4/QRezLwjMBrhRq79YbUlKEGdqWVs46PCLqhR3e+6ezdjwPlQ6/SDp6uchWBazy
	 2V9Tst+7AhuO99XgjQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MbivM-1yAub10h7m-00j2op; Sat, 05
 Dec 2026 20:44:41 +0100
Message-ID: <433cfa7f-5915-45de-8ccc-12edfc513c53@gmx.net>
Date: Sat, 5 Dec 2026 20:44:38 +0100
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
Subject: Re: [PATCH] m68k: Preserve fixups during dead code elimination
To: Geert Uytterhoeven <geert@linux-m68k.org>, Sam Creasey <sammy@sammy.net>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org,
 Daniel Palmer <daniel@0x0f.com>
References: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
Content-Language: en-US
From: Christian Zietz <czietz@gmx.net>
Autocrypt: addr=czietz@gmx.net; keydata=
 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
In-Reply-To: <20261113-fix_deadcode_elimination_for_tt_ram-v1-1-a6aa8e7cb90c@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Wa+ccBuYajvWyQMrUecH52h0epcY7kBVXn/1KWV4kI/5uU7FuRd
 Qqzy3FkSDufRwvtjw1NPVc8MiyqdCp7PZn6fK/Xar0quc9AGs5c5xykFuMYlyPXV/sxUJrn
 9z4z4mK2hxB6qbOcnGKMKXVZa0B2hx55+PC2h5fua5r9Gvi3cpdcALCXvOt7cTFuKyYpPBk
 bor2LCpaBfRGsKYcyqY6A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bt4reZEhyZ8=;QxjA7VFNFz9K38UJOT/Jq+1aDfH
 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
 g0OYcTl0e0AA=

Hi Geert,

On Nov 14 2026, Christian Zietz via B4 Relay wrote:

> A kernel built with CONFIG_LD_DEAD_CODE_DATA_ELIMINATION=3Dy panics when
> loaded into TT-RAM (starting at address 0x01000000) on Atari. This is
> due to the .m68k_fixup section being removed by the linker's dead code
> elimination. Thus, the kernel is not fixed up for the TT-RAM address.
A gentle ping on this patch. It fixes a boot panic on Atari when the=20
kernel is loaded into TT-RAM and built with=20
CONFIG_LD_DEAD_CODE_DATA_ELIMINATION=3Dy, which is an advantageous=20
configuration for machines with little memory.

The patch has since received Acked-by and Tested-by tags. Could you=20
please have a look and pick it up for your tree, or let me know if you=20
would like any changes?

Thanks a lot and best regards,
Christian
