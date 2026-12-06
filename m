Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567580;
	b=SbwetO/U78M/yu+s7HyToxDJGd5eFPkMaSqlh6iMnSrZmPfUrucIha+pFzZ4FQtL1oxT
	 nf/ExnDQzVMf/kN5DSdxnjKvQbTGylpuznsYBdedQZDxNHNW96+bkSnpdgHPBHOrHUokq
	 SMawfZaAZzRBQZSfmFWoMA3Og0vZggvpHG0ZSTxX8FZzOi4nnac5ilGoX6hx0S/nw2vuy
	 2k8TRl39NO1p+riaSI1ylBQ7xFfNqEaPFICdrjriFUA1RtTF1DmmXvE8TzFbsJ0RfrtG+
	 qMRoK0jHSYfXFYXQERCmyzA62oUbnnQHxXn3dNWGxevswyBAKOLmG20Qvwi0liBpOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567580;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Xlh1vX1T2gaBDAbecEPW4xfA0YZrg4K7vE0Z46/gAq0=;
	b=plfp+UtC6LGk6B1cw+D31mcwFPXGKoA6hBslv2TIgDzIeyhW2NDqIENQj8gMAVG049ti
	 iGIMUnVrm552rneI+AvSMGq1m51Yjy1mfpr9JbacaXg5S4e7GspvAvfr51YUB3D5eNe4q
	 sAejCs45om7oG4NcIkKVeaqjZlZLVFWzIQ7rkAZI3tjPHM7D9q2y+r5wQh+JKhsyA1clS
	 xzfZXmOegZBqDVPxV+A2Q/AY0gtoY9Kxy+oM7hIYY/j1DBL2YyfLAiOEythlya3PAIZGU
	 wq5qCYzG5rwjJIBjW0ObJ7DIP3ugb2D/fS6aqAsNgfKICCEu9LWJQptcadKUZk0uOXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivier.eu;
	spf=pass smtp.mailfrom=vivier.eu;
	dkim=pass header.d=vivier.eu header.i=laurent@vivier.eu header.a=rsa-sha256 header.s=s1-ionos header.b=D6qR6z0q;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76D2606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 14:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivier.eu header.i=laurent@vivier.eu header.a=rsa-sha256 header.s=s1-ionos header.b=D6qR6z0q
DKIM2-Signature:  i=1; m=1; t=1796567577;
 mf=PGxhdXJlbnRAdml2aWVyLmV1Pg==;
 rt=PGxpbnV4LW02OGtAbGlzdHMubGludXgtbTY4ay5vcmc+;
 d=vivier.eu;
 s=s1-ionos:rsa-sha256:hiUXFx7TbmQWDgCyLoewtyjjIcMN
   fOGD0JqocfsSOgw3z45SZrEUKJsYRB9G9h8SqTNOTPzY02ncwkg41ukZv3p79x6srAaZxrQWtQ9
   /sOurhysGzFyx76n2GatVeNmjgD3wm01CPFMX4BJG2VooF/Ypb2hsN8Bv2RNqqvzLY6qMitbmfS
   ccxofDN0Vl4tQj/qAWOlu6Pp+XF8fJ3Uu/fCMt/TuNMDuWmi6uXJJ8tg28rNlO/E0rOaBxwfQIc
   DQ//Xvrk96BzXiXipN61HTPf+jvOfVmcKm2XX08ujp2O9V12gZcCUiM7Rb1cX8YuIYMpc6otPKi
   Bhab9rfz5V1q8Q==;
Message-Instance:  m=1;
 h=sha256:
   KoyXANEWDGmuoLdFifsmcxfPR0PDmwAVd43c/G6ofdk=:
   wisT6VG2vz60DAALF5IYSeOu5h+EC5XwLZzDSXXHd2U=,
  sha512:
   pIcwWT4GFXQt6Fk2ndVbIkaDpFcjLwFkgiLHNxcbUGkKZF6agtdfAmMIHWxWb/yK9RT/te/cqVQlTgyrb7zt+g==:
   7a42KnAogAg3CEix91ek8rhqJ5EV2w90ofN6Tf67KYRHjZv6meXJkrmpK2XaIsv2vXDd2qbDCPcOlTCigQZiiw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivier.eu;
	s=s1-ionos; t=1796567565; x=1797172365; i=laurent@vivier.eu;
	bh=Xlh1vX1T2gaBDAbecEPW4xfA0YZrg4K7vE0Z46/gAq0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=D6qR6z0qm4UGCiaXfviAzy6GLHPtK0/h0A8wz8ZS/ubW45Gwpb9YijAYxpXzD5w7
	 E7vBOb9BQ1B8dwK5EwbWO03T0zR5bgw2EfvatB0YdhmIXU9vXKhCNlJ2/A8Z+etKI
	 zOsK/9wycPBkl9gjFchVYLlGo8P/jUyW/oSINIOXNI30kYSdbIDJ4Ha7yC3DXmxqU
	 +ucm4iT6MaqCEVw9eLMPKz4PIjonKqon+Tsn2kefBdrtihslh1Q4IxQV/nuuZi3c1
	 HlpjBE+L6PVM9vCGMMNWqrBvZr6+zbxW2DODDsd0ea3sozICJXJalLHaeArRODtjU
	 yVh837d/QUySVgdGmQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [213.165.67.103]) with ESMTPSA (Nemesis) id 1MRCFw-1xmEP31UBw-00WD4v; Sun, 06
 Dec 2026 15:32:45 +0100
Message-ID: <53ff8f43-9cb9-4107-a304-c3ad53a82658@vivier.eu>
Date: Sun, 6 Dec 2026 15:32:40 +0100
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
Subject: Re: [PATCH] m68k: mm: Set min_low_pfn to the start of RAM
To: Daniel Palmer <daniel@0x0f.com>, geert@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org
Cc: linux-kernel@vger.kernel.org, visitorckw@gmail.com,
 Daniel Palmer <daniel@thingy.jp>, Denis Ahrens <denis@h3q.com>,
 "Steffen A. Mork" <linux-dev@morknet.de>
References: <20261203235521.2914377-1-daniel@0x0f.com>
Content-Language: fr
From: Laurent Vivier <laurent@vivier.eu>
Autocrypt: addr=laurent@vivier.eu; keydata=
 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
In-Reply-To: <20261203235521.2914377-1-daniel@0x0f.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:QMZHdMc7VNbbMaYE/KffJa4XXuWT6BbrniOKxyKFG9BJkgMc6yZ
 zypzBQNLYtsbkVml3bU3i0Mf+rV+scxvxRG7590iRlTEthLaE03k/qzNcbgtADTJexVB8BP
 5m5VnSmcdWTHZliR1ZpQXplGSotC0jFXwGRDKC8/KRjTaMYTi/nEU2hp1MSQc1j8QJVEWeG
 mCsJ9NvmvZp77Gxy5oaEA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ho/2vVRvqL0=;hVqz/EmnVFyNJ2odjCoyfj69Yhp
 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

Le 04/12/2026 =C3=A0 00:55, Daniel Palmer a =C3=A9crit=C2=A0:
> Currently min_low_pfn is the first page after the kernel image.
>=20
> Freeing the init sections causes some memory at the tail of the kernel
> image to be freed and become available to be allocated.
>=20
> Since commit b12d66278dd6 ("dma-direct: check for overflows on 32 bit DM=
A addresses")
> dma_capable() checks the memory that is about to be used for DMA isn't
> below min_low_pfn so if memory allocated from the freed init sections
> is passed in it'll be rejected because it is below min_low_pfn resulting
> in DMA not working for SCSI etc.
>=20
> The kernel image itself is protected by memblock_reserve() so we can
> just set min_low_pfn to the lowest RAM pfn without having to worry
> about the kernel get stomped on.
>=20
> This also means the workaround the virt machine had is no longer
> needed so get rid of that too.
>=20
> Fixes: b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA addr=
esses")
> Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000, MVME147
> Tested-by: Denis Ahrens <denis@h3q.com> # MVME177
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # Amiga 2000, Amiga 30=
00 (FS-UAE)
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> ---
>   arch/m68k/mm/motorola.c   | 2 +-
>   arch/m68k/virt/platform.c | 3 ---
>   2 files changed, 1 insertion(+), 4 deletions(-)

Reviewed-by: Laurent Vivier <laurent@vivier.eu>

>=20
> diff --git a/arch/m68k/mm/motorola.c b/arch/m68k/mm/motorola.c
> index f3efa0d13963..ad7777541100 100644
> --- a/arch/m68k/mm/motorola.c
> +++ b/arch/m68k/mm/motorola.c
> @@ -511,7 +511,7 @@ void __init paging_init(void)
>  =20
>   	high_memory =3D phys_to_virt(max_addr) + 1;
>  =20
> -	min_low_pfn =3D availmem >> PAGE_SHIFT;
> +	min_low_pfn =3D min_addr >> PAGE_SHIFT;
>   	max_pfn =3D max_low_pfn =3D (max_addr >> PAGE_SHIFT) + 1;
>  =20
>   	/* Reserve kernel text/data/bss and the memory allocated in head.S */
> diff --git a/arch/m68k/virt/platform.c b/arch/m68k/virt/platform.c
> index 764f556b4b32..1b3b99dd9557 100644
> --- a/arch/m68k/virt/platform.c
> +++ b/arch/m68k/virt/platform.c
> @@ -41,9 +41,6 @@ static int __init virt_platform_init(void)
>   	if (!MACH_IS_VIRT)
>   		return -ENODEV;
>  =20
> -	/* We need this to have DMA'able memory provided to goldfish-tty */
> -	min_low_pfn =3D 0;
> -
>   	pdev1 =3D platform_device_register_simple("goldfish_tty",
>   						PLATFORM_DEVID_NONE,
>   						goldfish_tty_res,

