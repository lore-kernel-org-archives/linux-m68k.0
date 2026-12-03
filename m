Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302694;
	b=3W/M5urre9G572eNyE6yKuwbQCNRQy9rbRb8vQNNXDpj/OVZREiYFxLwI8STvV4YmrzX
	 IRVA7thYBLv4x7bO//PbLfBY6jU4vGR/61VIIZOcmIEHMldas62HfhL6RhbtcbydK0meY
	 S+i+jiMvhhW4EU6ufoPPnskp8YFBNmYtIzCfRi0d9uApbdU+WNHUaMna8BOseceKPpj54
	 mxQp5QT5batfzlP9S01IA6h3+R3X0afZ1Y+7TXl2ewoMwhzuRACkYgM+vmp1drin+p4xQ
	 7tp633ZTIL2I7/7LO6esoNuTbTNNU32pEpoHxTminpUiBYzeJZfmIsWBVoWvtKPGxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302694;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:Autocrypt:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=tjatMcTXD7ctLZ0jE7HpOMH6nbDr9/3HP2tpotVKiiA=;
	b=bFmgv9tJY9m9ppqXceTSU2njHqnod2PqlkemkWHN/ueJ1HbfLQzrpbHZv+BM0eBcQCxy
	 wSpzadlrc1AoG4Gopvc1crgA9qz/olgUR3KihbD8uLY7t7LeO4RmAWj4U3Rb0aYdCY8uB
	 RDKxoNHCHS541U+/AkGw0Hx7Ff6VdJKrW5mH4mJCBo1fqQyGzDfJVsP+VrkayPy6L+Zas
	 XBPQRtfETgunJPpwetUt2WONbi/MjEWo/K6CeS4f4kYS2J+olaPASm3yRdk7FEfqBPGm8
	 ZZIFzmtw+PWqHc82YSgUSL3onO44ATz2KYwNvZ/s+rvg0lhiVpMtfe99lFPC7zrfdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=YlO5TsNr;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6198E606A33D
	for <linux-m68k@vger.kernel.org>; Thu,  3 Dec 2026 12:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6198E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=YlO5TsNr
DKIM2-Signature:  i=1; m=1; t=1796302690;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LW02OGtAdmdlci5rZXJuZWwub3JnPg==;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:pM5S9SA/2mFHVCbb4q6mGhJLkZ0z
   zPXtVE/G5W3wnIUkXbmdejCbk6D1ErLL97CIVWGHzFnugTChMGV1I4vnmx1Z71/YWgeGtNf9AXo
   hmTBxXqsNI561Ij9SZEXbMJ/+DL1VEUDgcFTlF14vp0LrNgpOkT334UkVMBP8s9h2UKdAqZr7gM
   uwRnAYtU2yWUREywcoxXHmJwGiFc2u8nXizspJYc0C5odbfbI29N4gSxBCVKV3Qz6U4NNKv5ACU
   3k0t3qqsOrylfb3h7V1aSe1fz8CyYZ5r7HVYQ74AUurlgzzHRBJXTrlUPjQl4oGOe7pV1LMldZj
   csgu6Ok6SX/TVg==;
Message-Instance:  m=1;
 h=sha256:
   S32Qj3FrZNEbu1hXuK7nYjSUgXNPeZXglk7ZdHJ4wNc=:
   lfb7gM5vnsoiDZkinIPABup4O30vdU7xyqRtA18haDs=,
  sha512:
   njSJn7U4lp9JUU0rX2GLyYqXqRdO71/8mMsj36pKteOwWmK861OIQTsaaTfp3+RKWssvAnWfAYJ8KrS+WD0Tiw==:
   oBlwLfYFOgbZcYe3nssqQKqQNSjEt3gcBo1FCUdI4Aj7j9fxJTI6xh50JHd0aRIr+X1npsevQ4I/SJ2hlxHbQQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796302678; x=1796907478; i=linux-dev@morknet.de;
	bh=tjatMcTXD7ctLZ0jE7HpOMH6nbDr9/3HP2tpotVKiiA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YlO5TsNrSiNqVX+rboNHTxN8x++b8BmJdgqq4KIoQK+NFS7gvH60yrLL3cxMxMtM
	 UmnxFm7eFmo5nOP9enQu4P7ju2/Utz449FDyTuUTBkjSAvXP/zo+2AM5r9NKtlm7g
	 HlrPdpaS2tndETa1wC4oe0yEESya/DfgB4DY7EqkYudQusy3ZHkkQ9OhRDkJm8/LY
	 C0sVJuVWnPGohv1e1un9jzekEfz0tfC8xY/1z7iBcynY0mXeBpaurXcyE6yE/QpxM
	 IH24HeLcncKPOfIJA7zSTHa3li/nNhTC+odXX52J6kbxMi+5bSWrngNyafK7fO6XQ
	 riviA0LZ4l9aNR2RzA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1M1aQN-1xba9t2Tdr-009Xmm; Thu, 03
 Dec 2026 13:57:58 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B3Cvv8I1431163
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 13:57:57 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B3CvuFB517810
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Thu, 3 Dec 2026 13:57:56 +0100
Message-ID: <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
Date: Thu, 3 Dec 2026 13:57:56 +0100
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
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org,
        linux-kernel@vger.kernel.org, Thorsten Blum <blum@kernel.org>,
        Denis Ahrens <denis@h3q.com>
References: <20261105132752.1226267-1-linux-dev@morknet.de>
 <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
Content-Language: en-US
In-Reply-To: <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:vkju3yE1kZ/IMHtLpNPeTxbU6KXD1LA4bslc1YFMYvKOA2yHCTv
 yAFVYyDiaduXBq4h3DmY+8cz8Q5P5TeiFE3vwWUVy14eP5CbBOYrnvIW7mHCfxNN+mYNePx
 JZ9BNGFBB/9uUlF6NAwZoZveSjinxEK3EN4BAHXiV/4Nnp1VYNWUAGiQzayA7p6MBk24Kx5
 m/NozCuQ8UUejV6URXoSA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:J7SXw7BSNJk=;vn8PkyUPU1It2VpKrvT8VUTzWmz
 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

Am 03.12.26 um 11:50 schrieb Daniel Palmer:
> Hi Steffen,
Hi Daniel,

> On Thu, 5 Nov 2026 at 22:30, Steffen A. Mork <linux-dev@morknet.de> wrot=
e:
>>
>> With reference to the patch by Denis Ahrens for the MVME16x platform, t=
his
>> patch works in the same way for the Amiga. Currently, all DMA-capable S=
CSI
>> controllers have ceased to function due to the same underlying issue. W=
hile
>> the wd33c93=3Dnodma parameter can be used as a workaround for the wd33c=
93
>> driver on the Amiga 3000, other drivers =E2=80=94- such as the zorro_es=
p driver
>> (tested on a Blizzard 2060) -=E2=80=94 fail completely once memory has =
been
>> released by free_initmem().
>=20
> Can you check if the following works for you?:
This simply works. :-)

>   --- a/arch/m68k/mm/motorola.c
>   +++ b/arch/m68k/mm/motorola.c
>   @@ void __init paging_init(void)
>           unsigned long max_zone_pfn[MAX_NR_ZONES] =3D { 0, };
>           unsigned long min_addr, max_addr;
>           unsigned long addr;
>           int i;
>   @@
>           high_memory =3D phys_to_virt(max_addr) + 1;
>=20
>   -       min_low_pfn =3D availmem >> PAGE_SHIFT;
>   +       min_low_pfn =3D min_addr >> PAGE_SHIFT;
>           max_pfn =3D max_low_pfn =3D (max_addr >> PAGE_SHIFT) + 1;
>=20
It's a better place to fix a whole architecture rather than distinct
platforms.

Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
with Blizzard 2060Tested-by: Steffen A. Mork <linux-dev@morknet.de> #
FS-UAE virtual Amiga 3000

> Cheers,
>
> Daniel
=2D-=20
Steffen

