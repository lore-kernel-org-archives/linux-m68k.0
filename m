Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.73.89.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331530;
	b=EqskfzGBEUzSguJtzP1jlc2MK2zoeEkl9aazOBShnI0TuE+x4hAEf30JILOt/FwqekZG
	 MvFwP9AzMfWk3iacJQq0HLyQgyNrXS+/DAO8M9mTjB9GIeziiBi3EiZv14Zz+corSLuWN
	 pmaCbslaWZvwlNyjyyhoXDEl8D7SRkgYu9nN0ehaA8VhOFMr3zTG1R3/nlASGmWL3jEGo
	 bW4XJqIeET47FFfNXk6t29QzCkzVDJZzx7lvVuyEJfYvch6/qGcXRP2BV8mba6ZVTyf2d
	 md0sDd85rmRE5D1PfKIKiPkJa4kELAxdPkJ19MwACHYAwd6iUTzNgxbVHPht/WmPshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331530;
	h=DMARC-Filter:Received:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=knvCboKYzk90s91G0GxsN33PPu2aK7j+mysqkgV8l74=;
	b=yi2uwcdmEC8jj0/NqXs6a4EYFKvw9vXQO1YWCBsjUScJ9sKRkMNnXteodIK32bBkDvJf
	 ZIMOO72I9QJl4pO+09pak3d4jYXxkGYCUNcfcAEmupi8b7SNpeJQnvwuIIootOouVsgNT
	 Lsuuv/+ojijgfa6W9pn8ZSOUvNw9Cqg+HQ4ILYANYXW9oNBlnX3b4afaIObabIo0lBSna
	 FZiT3SPQ174yJkGExAa0Vp4ZAysRmGreJqLfwMZUhiuuHOKwWaIYoi6BHtggPQZ0UDmjv
	 7q14yvaIrA5UmJNsRDAZvx/Mmtl63gIWEx9ad5MSb7SvKgYrKCtACkTMtvDv15AU/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=h3q.com;
	spf=pass smtp.mailfrom=h3q.com;
	arc=none smtp.remote-ip=213.73.89.199
Received: from mail.h3q.com (mail.h3q.com [213.73.89.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE71606A335
	for <linux-m68k@vger.kernel.org>; Thu,  3 Dec 2026 20:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE71606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=h3q.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=h3q.com
Received: (qmail 33143 invoked from network); 3 Dec 2026 20:58:41 -0000
Received: from mail.h3q.com (HELO mail.h3q.com) (mail.h3q.com)
  by mail.h3q.com with ESMTPS (ECDHE-RSA-AES256-GCM-SHA384 encrypted); 3 Dec 2026 20:58:41 -0000
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] m68k: amiga: lower min_low_pfn to make RAM DMA-able
From: Denis Ahrens <denis@h3q.com>
In-Reply-To: <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
Date: Thu, 3 Dec 2026 21:58:30 +0100
Cc: "Steffen A. Mork" <linux-dev@morknet.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-m68k@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Thorsten Blum <blum@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <72D31F7C-4EB6-48B4-9630-D76F245641A9@h3q.com>
References: <20261105132752.1226267-1-linux-dev@morknet.de>
 <CAFr9PXnkjAYc7OWc4TVcKZeJA93Jj+pPAz=5u8rVRLTqCq8vvg@mail.gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)


> On 3. Dec 2026, at 11:50, Daniel Palmer <daniel@0x0f.com> wrote:
>=20
> Hi Steffen,
>=20
> On Thu, 5 Nov 2026 at 22:30, Steffen A. Mork <linux-dev@morknet.de> =
wrote:
>>=20
>> With reference to the patch by Denis Ahrens for the MVME16x platform, =
this
>> patch works in the same way for the Amiga. Currently, all DMA-capable =
SCSI
>> controllers have ceased to function due to the same underlying issue. =
While
>> the wd33c93=3Dnodma parameter can be used as a workaround for the =
wd33c93
>> driver on the Amiga 3000, other drivers =E2=80=94- such as the =
zorro_esp driver
>> (tested on a Blizzard 2060) -=E2=80=94 fail completely once memory =
has been
>> released by free_initmem().

The new patch works here on a MVME177.

Denis

> Can you check if the following works for you?:
>=20
>  --- a/arch/m68k/mm/motorola.c
>  +++ b/arch/m68k/mm/motorola.c
>  @@ void __init paging_init(void)
>          unsigned long max_zone_pfn[MAX_NR_ZONES] =3D { 0, };
>          unsigned long min_addr, max_addr;
>          unsigned long addr;
>          int i;
>  @@
>          high_memory =3D phys_to_virt(max_addr) + 1;
>=20
>  -       min_low_pfn =3D availmem >> PAGE_SHIFT;
>  +       min_low_pfn =3D min_addr >> PAGE_SHIFT;
>          max_pfn =3D max_low_pfn =3D (max_addr >> PAGE_SHIFT) + 1;
>=20
> Cheers,
>=20
> Daniel
>=20

