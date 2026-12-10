Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873822;
	b=vivMv5nDVUuZkuyDVbbexKamzfQSil04EVPecXZJN5klK0pNJL6fR0SvoEjIuE2sTXi8
	 TA7UBJL3CbaN9/BoRENt8cRhocLrxUpXJvrrtuDSFqxf+5LJHxcEuP/aK7Nx6uWYI5692
	 WSH/a5GbBUFcycbIqQAKZNU1msNIaHNPjDxm/KcZ8UmETZjepBsCd2Xj7JdsRs4Muni6H
	 jdIaHLhMNZsb3hAQiO60uHNPq+cN1NVo3TErJmAqAI8jMrEMm+1QI+GxASyOhHiwmTplv
	 uUR0p9qhXz3FhtWEGK+azmp9pIbxP6CTBEWRSgJ2C5iCJQhAHMBTlRv47cqPmNDDRTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=GVs8jzJafiJz/aWe4IlIeJrUgUltUjMXVpQosWLVoZw=;
	b=NBdfwQ/tG7sb6Pj6iVPRY/g40D61jxaQAHIP2bC8VpmNOC/WiKXTT+qep1hNkwjyUqXe
	 rjy0Ld10wy/9H5f7X3LiwKm5lDk3Uxi7TxqKIDi6m3xz30K8ERT6GQmrNxhkFbeINULwy
	 iR8BaF235vrwS7Ap34Uj1dbEKQrwjGxgEdp8slLiIPHawDYdRt2qwknQPGleRi28XdF1/
	 HSFz+qLCgOcaEbYh7ojN59h3TB1adMVqPc7tOOD+DFQ8bGMmyj8/yiwFm54MOhRD25SFA
	 H3/qOJiXQa07ELeRnlj8SGThlGPzY5JbzrNN0zpkqS5qvXKZ2U9bTFShOrjcB5pZvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ig3x+GOT;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FFD606A31A
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 03:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ig3x+GOT
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 9B262EC01CF;
	Wed,  9 Dec 2026 22:37:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 22:37:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796873820; x=1796960220; bh=GVs8jzJafiJz/aWe4IlIeJrUgUltUjMXVpQ
	osWLVoZw=; b=ig3x+GOTtrXh1GEpqaZEOVM35HHS9m8l06+pWBYQBfh64GzWFPp
	vArpdrOpSCxF0wsuegDHaGIjeYfPhexJ1sNhUZn0qGLt4+z9mo534rmHJ4OejM6l
	1Wr4M+Xge0LGHGVmZYd2fQeHN32sreIcIwvTrEAyUTaXr0eof3FaCRYjDJB3ZYKw
	C+k2VYVzRmpCUNRuhNSmN5X26LOZ7WGVZvUVlLt/tAimslYOaxIhmTDvfGosY+ah
	CPvdcTk8wQ4fFQwng3KjikKjTH/qcdt5+r9npAtQAsJl4kBa1TCOo/9jo136HlZ/
	J7PtQ6PLtSM4YiYYow179dp36ZPL4SmScUg==
X-ME-Sender: <xms:Wx4aa8LzogjWL730TbkA9KTIXcCA-_YpVV8C8RHGjsavtbI2JyDKWg>
    <xme:Wx4aazD8ZiKSSc4SXi7pjnm2yPmh2VYDkO_IvQBuaYGXf6egow12Sf5REtWKxRj4f
    f1tZNkgE3ofg_S-B2xOqwYG-vy0tAMiDQMrf248ZmgeL4xlIvGDRWF->
X-ME-Received: <xmr:Wx4aa1ATv-s6873A0ssXI6cxlincZqztS1oUqYmSTn5S_j-SqpIanBcy_L7uNWhCxLBTkMP1g1pX2qm57EHJrB2Y0TM8KSmj0HE>
X-ME-Proxy-Cause: dmFkZTEQL1Y3DGkU/CwrsiRtWyHIQzLq0N9n/goURKB7WoNEThnvXP0ffVa/H8A6AwAFHk
    CjI1YfwuDAVEwL13HXEyAynRVhy1gNIsIObvU6EqPlUMjN5LKWMvzpNcmyOYfmEIScwEYV
    ohmxUm2Qp083f9X8BLtKbZMB+4CHPTHNlp8lQiorH+5RdVN2Wc0s+1ZlEnFGRaroailOnH
    wkfQJ2g1C0ezGuQVnj9KS/xxAvrdyB70S96ZdzepWLtdcAOks2e1riW8XpbmBGwapWXm3t
    dMS++/tLZFFYHlZi3BBvt3h6FC3ZwoRKJjg5xt0y+Ofe5I90+RQCBzD2gG+ON+YslnqqJH
    LSPNW4UgGBmdb2JozSoPcgAXVqN5I0ARujOJ1VmYY0M9TT3FTBAIpxOq/957FkSQPRX73i
    VlExtGQgygearxi+4mvWsL1o5Dh2w3/MHOdXtjYbpy9DN5iPuaBKThRLCmljXgetDrNW5e
    NMUQHpOmLu8TWQ/SW2HIo4VQ8CKqvjsefqSM/BcLRJdTcCMO0vwUVQ9eEB02PCpQEMmKkZ
    mecOfhtUlQk1dlHPoraEE+Q7Es2XvqgkY2KPTydyqt6fXcNCzL9KGMnEsfuRJmoGnRwaLB
    P9gtYJa6NkPaXjvUKRp35nWCDULEGW6H067NHwEogU8v7TCk3CYG6ahlrReA
X-ME-Proxy: <xmx:Wx4aa1BDFr-Iy_pOoH4oz5z0oKGy5QoMzd-MV6fZZ5br6jod6gIvfQ>
    <xmx:Wx4aawpGyv-CpNK2ahJcmNom9bxxHfqwVUL65EsVM6dNY9tOJIhMOQ>
    <xmx:Wx4aa_knQeULCKRupGX-riULNh2l3ijaemyU1BN7wWp9sBy1bM4rGQ>
    <xmx:Wx4aawwDbUR_DlAPEN2cl7MYYKq0gSCt_F6Z55CEGFwT-EORaakPLQ>
    <xmx:XB4aa6aJqai-MSqB6n4GzKgTvj5zWEohMskJGzYG4KhUCRH8sL9b7z4z>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:36:58 -0500 (EST)
Date: Thu, 10 Dec 2026 14:36:55 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: debian-68k <debian-68k@lists.debian.org>, 
    linux-m68k <linux-m68k@lists.linux-m68k.org>, gentoo-m68k@lists.gentoo.org
Subject: Re: Python 3.15 FTBFS on m68k (alignment again)
In-Reply-To: <92098a7b854e63a7ed4c2ffa5480d4441563ea03.camel@physik.fu-berlin.de>
Message-ID: <8a3e2ecd-8a6e-a1dd-9f93-2c181d529a6f@linux-m68k.org>
References: <92098a7b854e63a7ed4c2ffa5480d4441563ea03.camel@physik.fu-berlin.de>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii


On Wed, 9 Dec 2026, John Paul Adrian Glaubitz wrote:

> with version 3.15, Python is back on the list of packages that
> don't like the 16-bit alignment of Linux/m68k [1]:
> 
> In file included from ../Include/Python.h:21,
>                  from ../Python/critical_section.c:1:
> ../Python/critical_section.c:8:1: error: static assertion failed: "critical section must be aligned to at least 4 bytes"
>     8 | static_assert(_Alignof(PyCriticalSection) >= 4,
>       | ^~~~~~~~~~~~~
> 
> This is with the new free-threaded build.
> 

Have you reported that to the relevant developers? Do they really blame 
the ABI? Why don't they simply do what we did in commit e428b013d9df 
("atomic: specify alignment for atomic_t and atomic64_t")?
