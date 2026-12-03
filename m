Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305373;
	b=H0raWgzBLgTaedWumanD7gnXN4y83AWxSr3VhF7K7LDusH4g2kHm4YSdCNscfOr+ezKK
	 DreU/Gk8uRs9NXEVhdYNcT6Q1tC5h06DHEAXfDcIpBBDKDFXa5I630a5DfsPc0VebZjba
	 OYQBcSD4CoOYZGKvGc8YrkboXSC/1NfdZ3bPFIezyqsoYb2IT6yQVJwYBiKZI+XOFFzMC
	 ZClMdYSsKjo/pq2zRl3Mk9QeUt2eVDrTgl/0JHme8k5jfb9DDznpOI6a37hU3g7ZgBV0f
	 cGCW10t3EHnhEkC9Gw5+7TJhS96/WcI2/6kakpY7eIV1wiwokwAftw+pUQa0puJ80oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305373;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=jDdXb8Dw13JQPeL1gB9tAunFVLYRZW8QNL5wXB7JPAQ=;
	b=Np+IkQlK/dQPrlVHzETqR2XR0Javi9fT0KmNRctWP+Jer+D5/dSov+LKYYCCQdmIQpm9
	 Se+0ofR2Ra3hr89lXDH701bj+QSm9aCXlpdsL4rBqSSMpRAYM+VkI12OR/imUIMSSHYXN
	 Le/hXEU3j46aeyRLRPE9H8m4IFncWP4l1bCer4+PcKfuXsNNnFoCTIbROxC3GooHYOqZp
	 2cQHUVhjmgMQncCa2RXispDIQJtSTaT7gZTVXLG1pIOlD3NQ92u/k70xRyD5YjoIdjsm7
	 PJJv7xJeF1t8Oj/2IYF/QzAOw1HdLLTWcMr7LQGGb8nlwqIU2Kf4hDvhKvpN2is3SiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=cSVRDh1L;
	arc=none smtp.remote-ip=217.72.192.75
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA48606A6A8
	for <linux-m68k@vger.kernel.org>; Thu,  3 Dec 2026 13:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA48606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=cSVRDh1L
DKIM2-Signature:  i=1; m=1; t=1796305370;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PGxpbnV4LW02OGtAdmdlci5rZXJuZWwub3JnPg==;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:d4UA0EnN+NBd/+KROvhJ23DJDnXp
   eNlpeSdrH4pExWEaFG+keT2mrzZ+NTWoEtcenLsLFLBOhuyDo7TmUKYjvSOGl7lVPTZr4S0L7IB
   1sOjiCWwHUXOX0FLdWtk4hBXLHGFXzK8+eGYBRD5Xvtkt09piiy1b+KAl273w8IuZLoYO9MEXjy
   hzlBcu/3WzkLfC0hwNfCNj1XEBPCWRbtF10KPYPttXNXgmRRWLSClhFduAMGgadTqMSEWxjGNXk
   9fgVRMYUl5O1WGzieO1rDF9V2BlV8gmjJlFFCKSWNIuJ9cpo7XdYiMfZt8Ba/1C7gb9H3PClxeT
   NqzNu/xVlaW/rA==;
Message-Instance:  m=1;
 h=sha256:
   Al4J3+j9iROxifyZOxl+UsUKapzR/PD1pqyruiCvjBA=:
   jDdXb8Dw13JQPeL1gB9tAunFVLYRZW8QNL5wXB7JPAQ=,
  sha512:
   wy0NZhxBvBlEnJ50W/iaxEgIkaVIIfLgGCBh9caxUfy10b2BbmKpRIIAHmYT2T6FJTkAln8bhl3wA92gbNEvCw==:
   KsGcxr3Z3jue6AvDzpAhAuV2aZmHPBCpSN2EeXaniBdHR95S81/wi9YwD/MEOSyqcmKmsEvPqqDym8PIzfIqeg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796305360; x=1796910160; i=linux-dev@morknet.de;
	bh=jDdXb8Dw13JQPeL1gB9tAunFVLYRZW8QNL5wXB7JPAQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cSVRDh1LDniYiXdawUEFcFWfPdpbGMOxufOWC4m06LbwkXES+pYi5nddg6g7z2aK
	 0/3cdXxXnw4yDH+uZBLQsDSMGJXwTTy3Mu9T3peNRbJneuc+CDfKI+sQqG5ae4r2W
	 ooXuRYVRd13p1cm33cBYVqi44+nrFsQHEBZxsl+gngu3WYFuSGj4M2m5aHAgkHUff
	 jNigGsgoog2J64z1slXAaaR2IqVwrIWJnM2ETye3N8h7CMuDj/otd9LqgK1gmiZIX
	 y44jYGhHiej6inhvO2mSO45VIqeQ03ISGSVkTQ5AS2va6uCHptMnYh26UpefRczZk
	 9iut0JwM1EoA2OdoOw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue108
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MuDTn-1yT0xR2yvV-016X35; Thu, 03
 Dec 2026 14:42:40 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B3DgcgY1447369
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 3 Dec 2026 14:42:38 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B3DgcQG527524
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Thu, 3 Dec 2026 14:42:38 +0100
Message-ID: <1d922af4-5518-493a-b7df-f277597de113@morknet.de>
Date: Thu, 3 Dec 2026 14:42:38 +0100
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
 <1a81fe11-524b-43c1-b1cd-e8667f76d593@morknet.de>
 <CAFr9PXnUSH0xxNEGDwQOTk=YJKkH_2zDVsxz2He+rSR3Ey0-Lg@mail.gmail.com>
Content-Language: en-US
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
In-Reply-To: <CAFr9PXnUSH0xxNEGDwQOTk=YJKkH_2zDVsxz2He+rSR3Ey0-Lg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:htz+/pisOm0q54cALNpea2DqgbTITipmJOPBfUnC6hzqGocE1QP
 UFp8yPU5gQ4lHBYlqrxJVqTvrv1cqTEjCdUle6UDwY7tsanEfU/EvVkaloNwV2kMpZUKJfC
 ygVluDOtc2+6kw4aPNDSN9nyaXwJNHTsYkwwLBCx0Y0ADkR83btHzVFVBkvfpBJ1Fn/oEOW
 +6ke+9VvBk3xIolWc8OFg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+8rZGC1WboQ=;eWefCUrONdmzSKpY4S5lNpwodai
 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

>>> Can you check if the following works for you?:
>> This simply works. :-)
>=20
> Awesome. Once I've checked the machines I have all still boot I'll
> send a cleaned up version.
>=20
> Since you have an Amiga and an 060 do you mind me CC'ing on Amiga/060
> patches in the future?
Of course. :-)

> Cheers,
Cheers

> Daniel
=2D-=20
Steffen

