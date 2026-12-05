Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431282;
	b=xDbQb7+GLjX7sLMZpfusnGE6YLmi/0UDaPuTd2q/CK+90RRo5irZ2DQmwQqd4XdHFznW
	 DVL3jTT13OlsobeGxDGHIq3zJEX7C95R/YEaCY2g+tjb7bBnQXasBLZ5ljYtKA4Q1jlDt
	 j//4Gbwa/ksl6xt5HoM8cHb7h1c2iay+pEO56z+gazktuIjvX6HdaUp8Ovppx+N+V/sZZ
	 3YeMdwFDllUf/EUd/bGL9xi6suA7rsl5nC8Zwvkd1uSv5nhH4NQkz4Bn4f/1adDYaXEZ5
	 pg4TIle+rBhNw8YRq5Yyw9DMpPm9NJ9nR9qTOHKReNerDVZJJJzCmZIED4m3tLxEWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431282;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=K17OOtzF6WGPcaGzc8B6IuxU+KsswmZ3ORycrIB/VgY=;
	b=wErIPFadfSWaS4LH/Y39Mh9OKipdDVx4+BHDFUZsbw/k/V2ICvDpfONcv/iKxLqwP8BY
	 tvdpWTMv3/YwQM2oT222U86MDC38mKmod+cZkxHqpSKDvjgfXWT2FXPTnLB3HRAwuwJa1
	 hmcqaqq/SCcHRC+6LaSEcBRB9N3oS73shLt0xmeUEk7JwpkPYcNUzz9uh0rmGj529rbJ4
	 O5p7zMTVI9mx7rdfTPSFbld2RanunLBVXyhoxlUSOP7TfeUGAleR2qUUQJIbG4iBzeSep
	 giZ8EhCuGSAiusw0XcZJgLBOx4/OMagDghNVaYTPwtigPZJ+WTU8HD3BeoyG9Nbn8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tuX7u7Z9;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FA9606A32F
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 00:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tuX7u7Z9
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0186E7A0100;
	Fri,  4 Dec 2026 19:41:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 19:41:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796431280; x=1796517680; bh=K17OOtzF6WGPcaGzc8B6IuxU+KsswmZ3ORy
	crIB/VgY=; b=tuX7u7Z9OwLgxcptb+CWEE/ojWM/of+3pq3gOTdGcyYUGuhjr3N
	sYmCt+sdrDjj6piagvxx7DJqr0NKWzAaJjaKRhizT4ei8jlejNaFckGoiRGFzUyi
	AjeT7WUKq7aj/vf3aq21nnufw2TN+uSYbObEzdbAdv//hcM9pMvRcrce7DjXFEW5
	sckcp/3Ukr6LOgt2sLQjEYjUsva0lh5RIvj7n/troTEkT3DP9HbQs5Qb7xvwCfO1
	3oPQoK6KuSBaC9duqICdgGnDoRgLKdxvpFlVqooYxlJjHphxQSC7/UncdvBeySOa
	6OiHF57IalhDDCAQ+BPRzWxCtg+TxlmJ7Lw==
X-ME-Sender: <xms:sF0Ta6b7Z75Fo-zW0W_RWmSiVs1ALK7nuak0RAeuEPRiRHQ0-z9drQ>
    <xme:sF0Ta7NXhUikiBu6W3UzrC78UYQD4URhQyaMNyesLF2zIqU4IA2-BSMUdItCgejyB
    3XbjWlNcQ5GDb8VdJSbXIsxQFm5FDiLiEt-2lVG97UDQSf0jAcoE_1F>
X-ME-Received: <xmr:sF0Ta_Ze1m1bbL2nlXSh95dKwpKU7OEe3jtlEuTqqQT3vWxiLzPCkINGKB652yx-ZfzNW8xvBjM5-F1y6ea1txW6Q45T7UOAjGE>
X-ME-Proxy-Cause: dmFkZTGdv9OcUB7Ke3fuBFdoXL7fR1Y4BvjE9xx1vZuQSWzQvoRNghticMuj262FIPQ2M8
    lgFlQq7xj0QSS9aXMsuKdIrh5gTnDIQectT1gsSxD9tzm0fRgTQLD64EWWVyDAQw81QC8C
    wpV4NDYj7Ir5ctVozF63TDTNcvFbV3NnAYhsYf25x+iN6x/SmonL6BPmai902zwczJYUQU
    BsWBCpGA/+hokgHIPtq56xY1q7+MSaaXY87ck+t4sRtVC4RTm0Gt1kWXj6rANODNdskLf0
    rSzDq93RlxmSSgNsdyj4cu9F69XNlJRwcxlxGtQMyfYDhik4XbN8sBdA/B/LGYgdkiXwgx
    hnrKJIw689ooZ//DSmt37ik7i1IoWfxBvAQEBi23hHmR8wiv7f8EOLdEWuMih/hqlwpTqv
    76gB6sILK4gNE6qvdJQkn5DmVsUBkgNL1/zECM/s/KV7eQJDZf+RjbYbnlHjbNG6uoHnqb
    w/r5PQB7jbmoWzNsZO9rgzBHqZX6ogmw73cCUEIZY8huV7KAmt+7gbFB4gOuadJWfVR/Bu
    7/kEiuSLgRsmQtuH4fClpckTJH62+haB1WBjAlRRJKo3rKguFoI/OXmzFGeotDqtSmtABQ
    s3lb03Sl0rjD8zhiV5dO4xe/TgNiKWTK1yjxpKcDVeNTIxccyoGnm9dKJ2PQ
X-ME-Proxy: <xmx:sF0Ta53A9Yr1zck4ejjSVqiQCBoBkVovNddmZf09xLcaiSbL3hLx0A>
    <xmx:sF0Ta1ckVzQlPToZWvr3dPHm3i6E-U1D-vjPQwiu2w-cV8yTfJJyFQ>
    <xmx:sF0Ta6GJIaH6u_g1IG-YXNQi-xMT8oK7SHvq3IOPq8nU5Ba-wxIRnQ>
    <xmx:sF0Ta23SbN5XIuB07DfRV-CMpRdi9E0MVn8oKudMUz1_1Wy687prGw>
    <xmx:sF0Ta3q6PpE400CoA2-j_ExeiZI9AQ551ujbr_Gi0OG2_bgYovE7eVTc>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 19:41:17 -0500 (EST)
Date: Sat, 5 Dec 2026 11:41:10 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Artem Novak <artem122novak@gmail.com>
cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
In-Reply-To: <CAPufuhZFPh3=Kwb8sxo=csbEYHjRR-gOnDg8SrHz1rvR1eJn7g@mail.gmail.com>
Message-ID: <2647cd41-2205-c25d-fd59-af78caa24a9f@linux-m68k.org>
References: <20261202073219.96697-1-artem122novak@gmail.com> <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org> <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com> <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
 <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com> <d2b7ab99-26a4-4239-aef5-da64d84a4843@app.fastmail.com> <CAPufuhZFPh3=Kwb8sxo=csbEYHjRR-gOnDg8SrHz1rvR1eJn7g@mail.gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary=8323328117306042179643127038

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328117306042179643127038
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE


On Fri, 4 Dec 2026, Artem Novak wrote:

> On Fri, Dec 4, 2026 at 2:02=E2=80=AFAM Geert Uytterhoeven <geert@linux-m6=
8k.org>=20
> wrote:
>=20
> > While Coldfire systems using U-Boot might support loading=20
> > zstd-compressed kernel images, most other boot loaders don't support=20
> > it yet.
>=20
> Looks pretty obvious for projects like U-Boot.
>=20

Everything is obvious given sufficient assumptions (e.g. unlimited boot=20
time). Problem is, such assumptions often lead to bugs and churn.
--8323328117306042179643127038--
