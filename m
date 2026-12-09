Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856687;
	b=fkcHpX1cdnwRBhfBzf6E10Dv4Ytf/+HCLPBwua+DUNURbSRu4C1o5nuvmSVQvSfZPHDG
	 cDEHBhWK81kHnC1l41iJQw85SOUHHYu1jTeJza1iCSK+dvcuhYSON6+SLP4FlgPGU3XJe
	 BEq+xl7B+C4m5L4+jQyh+6d8PH+HMqwTXx/tzyp38lOQxSwczQC0ZyMOAbzkB2v5XpNVa
	 4ZI1W+QaS0nG8szg0oQ2RBmRU2dR1V+spJiQ1r3wmaeb+oUqV7gYrK6E15yY2kvgJDcu+
	 ihPpTSws4c9rUeAyXefPCQ8RpTSnCXUx+0tW6EIvaq4VSvifT969p0GTi3O3pC9pUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856687;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-Original-Sender:X-Originating-IP:X-ZEDAT-Hint;
	bh=z9uWWpfT5Vqh8Lx4vXCO8lcldjb1KxBpt/4wLbK862E=;
	b=a2TjMjAC46uyiZ74gB4ZYkrP+I/7zdsUIDO6djJu6wVPbQEmSinXQ2l0woxbOz6Yaloi
	 I3SdMVT6ms7FeWC0NNUh6bmdKLGHIOuAjjF21an2AmKn6dtheAhJZ/WJTQZY/1vwlYRJa
	 1bcP0Nl4eq+f0lOzzlSAiaNQEghXiZLfZ+1pzko0pCcGjSpi1hXBdQEMC90mr+9IQqCLJ
	 0R2yt04ubaV2sBUALWWXyrhoPVY09IbByNyk6BwEICtCHbWqpxtnI+ueRVkqICpD4qemu
	 D1NJMK47By3C7+Nh7sj1IiC6YSX6WX37fM5V9ROxufHDLTfzz3BoOHctzSC19/LAN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=physik.fu-berlin.de;
	spf=pass smtp.mailfrom=zedat.fu-berlin.de;
	dkim=pass header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=BGF7wtyz;
	arc=none smtp.remote-ip=130.133.4.66
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7623D606A31A
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 22:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7623D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=BGF7wtyz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Cc:To:From:Subject:Message-ID:From:Reply-To:Subject:Date:
	Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=z9uWWpfT5Vqh8Lx4vXCO8lcldjb1KxBpt/4wLbK862E=; t=1796856686; x=1797461486; 
	b=BGF7wtyzN/BfLl/p3cubJ1Pq/yYNpkiV/Fdb+AxJbOZ+NViIa+0FAG0Vd8Lv9FfkjMM9tJ/6cYY
	eqz0P+hTfehMHrr6i9bYiRLevl9dPfisqkiax4GsQA62Hur8F8D0gTZCisSra2142sjUGPIiOiGKI
	gLDCeGDndS3H9YBbr4wT5Gwls/gyZkRLbLIURxuitF4mO7ez/EoBhQ/wtDAnvGakqTyD1ozBdXZBX
	7HnDxkogH31I7Mf3Y4DjPeSKxwvzmMIi1YndNH2DYQ0LMoh4VgEi/gtvEBxpyjGLOEwj/zqOQ4qF/
	K+lKYZgZaCmxo58RK/xweAWYHa246ASqKGJA==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xbQVQ-00000001wgV-0NZq; Wed, 09 Dec 2026 23:51:24 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=[192.168.178.61])
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xbQVP-000000021ju-3cH5; Wed, 09 Dec 2026 23:51:24 +0100
Message-ID: <92098a7b854e63a7ed4c2ffa5480d4441563ea03.camel@physik.fu-berlin.de>
Subject: Python 3.15 FTBFS on m68k (alignment again)
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: debian-68k <debian-68k@lists.debian.org>
Cc: linux-m68k <linux-m68k@lists.linux-m68k.org>, 
	gentoo-m68k@lists.gentoo.org
Date: Wed, 09 Dec 2026 23:51:23 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-ZEDAT-Hint: PO

Hi,

with version 3.15, Python is back on the list of packages that
don't like the 16-bit alignment of Linux/m68k [1]:

In file included from ../Include/Python.h:21,
                 from ../Python/critical_section.c:1:
../Python/critical_section.c:8:1: error: static assertion failed: "critical=
 section must be aligned to at least 4 bytes"
    8 | static_assert(_Alignof(PyCriticalSection) >=3D 4,
      | ^~~~~~~~~~~~~

This is with the new free-threaded build.

Maybe a new motivation to finally make the kernel alignment-agnostic
so that we can switch the alignment of the userland stack to 32-bit
without breaking the kernel ABI? I'm thinking of the patches that
Arnd posted a while back.

Adrian

> [1] https://buildd.debian.org/status/fetch.php?pkg=3Dpython3.15&arch=3Dm6=
8k&ver=3D3.15.3-3&stamp=3D1796831571&raw=3D0

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
