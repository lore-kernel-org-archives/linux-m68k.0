Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808324;
	b=d1J6yHhz0wUPboft2FRNll/TKSTIIdE2IoCa3w0jtU988aMGZwMJBMi2KEIhLtU1ivLO
	 gIsSpqDr1+DJeN+JrW/f1t9cjW8ekkSIE5fj/sNfzz37Dd6vO2wNCgGzdElovJX0u08qr
	 UfF7fWm/KdQcAfpoa+bJWdjvYdZLQq2wA0qFxbnpJLFuQXoT3oiDvGoEkq+xxwS7Azq4z
	 YIheXorDTJyvCi3eP5ixhLmB+qxlPZ8Lu1+7Fck/i7fcpjiaQDrWDmI2BCkbyej1ABXYI
	 7udDiDSEf8I4Fsj0XFgNaziyIrJbDh8aRUhnpxQrlHQDw0StUmRy7PuXB008IDDcczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808324;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=d83Tq8tnz3kCKlmVUXsZxrQv+4JmoTjNJvf8Z1k9mTg=;
	b=tYYotQKEuBoQOqWUJE3ect2NJSvPf9O7hdg5+Mgd8wouYZ/l6uL2glXjHv8eqILLZtgL
	 MK0dzP+ziPqt1LjfUXzbB9Qqr0Z3qEwtELkQpf5/tSe5DU6MCf5u3z5kiL5ztyM5a2NyS
	 DRjQ1/Sa/CMN8NdyHZL19U168G5+waHCbZ35iSzNgSJ6QI9oVwPRtIIxKWAIgEZghtTeU
	 nhQprM/VdNErciMvlKBN4yo2pE1YMX7VhdkDDgPgGZdEpfA/bviEisUe2jVnuQOe6zq5N
	 lNFPLGvDx3apzAb2mYBkv95IW/W1dpK00r+l2Ihr9UEvilKC2KZJKy5gwTAKSuTupcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=P4a2V8Gf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Hw/ISZ3f";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9289606A31D
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 09:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9289606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=P4a2V8Gf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hw/ISZ3f
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6F66E140011F
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 04:25:22 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 04:25:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796808317;
	 x=1796894717; bh=d83Tq8tnz3kCKlmVUXsZxrQv+4JmoTjNJvf8Z1k9mTg=; b=
	P4a2V8GfemVeHZ3f+Stn1XocHCwNohMeaFzJhj97C93018+6RKeeDfkGypF2QAqo
	vwTXGcQ9XCaffzFr6q2lAgNJ7PYluFVVfmipmGbjUEF8e35ehMC4AVvZyFxqinem
	QwRf+/1+PfRfE+L7rq1BozhU7TzaRg0c20ruXGgWwXH3R5Iq612p815tamLI4Key
	0HA89rwnQAHTrVP+In2pO7CTxn1R3wv9ORYpdEZOl//R8JJu1NeEmoHJdGaxQr1v
	rUBrzDzs1aHrLfnUclbeOs92MsJtd5i/2PDHbyDfGPCMO74gBJFaNhPrnqILQ0CE
	/NIhvZZgr9vIEPJS+NF28w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796808317; x=
	1796894717; bh=d83Tq8tnz3kCKlmVUXsZxrQv+4JmoTjNJvf8Z1k9mTg=; b=H
	w/ISZ3fnM+VqXc9QZcU3s4TId0EAyIGekgLwBKZol3U9A+xbNhLvmFhX+ukd3I6e
	sejtBLxcNmjExE1Pn4oUBQ3E/LPdj+3uO/6tEjSgDCPhOQ9pEmxmasGu+OLfzfMG
	RYIPQEVeUKit/J6QmEGmr5VWqRoXxyHLD+qCqGgP0rRRaVQ1KX8gYACAp22lsxE7
	US1LAMx65hWnunJsjGx2K5SW0Gw9Pdb4emtC1ewmiCqJmgTYbTjLRf50m9f+PG6f
	8gWm7bKtuTnIQ/dDNOLSqdjpfnaNjw7w9bwX1Y2sTB5Duog4E6UA8DmsoVy6YFZj
	PoYgW6nJoF3whHJ2aPP7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796808317; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LW02OGtAbGlzdHMubGludXgtbTY4ay5vcmc+;
	s=fm3:rsa-sha256:MQZojmYd/4loKvTnEzeKOpbgglCj9kOSo8UZAc4qOhQsMyE
	85ayMTQv2Yicd2Jw/6LGFCXfu3+KYaxUmm6vgkAgF+qYcdO4JJaglbUISNTQhXYd
	3D/43vbTaBpsapvhnNp4GPfnIheekRXw6O4lEkN6hjojN5B2mFmR8Jxp41IPkaav
	58r0HbODTGhXh4mmni/dYqahoHwzSHutk3foUaWZGYtjmVkQ3sYwq61Uncmi/209
	7cvvl6Laj6gmfNKWC07KNVZadlQNQHCj+4EYf2Qnsfl1noRN71x9KdbwooZQDPXW
	ZZcQSRwiVIG+2EyaXjIujUIWMcX5szCLvZgmqgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1eoQJNbTI18z8yA9GYA/5q+QGta5wPX4DBjrr9fOmes=:iOyxAKwLtFSt9B6H0naOrVg4p7bEDrH4vvtnBKJ+pvI=;
X-ME-Sender: <xms:eB4Za9nhJleRqrFmMQVtyiDCfhnG39hbZOY82bjXzSHzAIUt34Oc5A>
    <xme:eB4ZazrzEUh9o7aXVY1L9VWr92AU0ZCB_p1OiVl8GOVLXj7D0XPuj59X4SJ7RNN4-
    2hktpg96CbciPUZRkBU5eaYaMv1aVHPh_cgaVqanANIW5BtkjdcmQ>
X-ME-Proxy-Cause: dmFkZTEdQDy6lL/ATm9BwDQEFOZ/P/vXgED19CMvyfjGfVdW2/hfwNHsGNYsrHPclScrwT
    sRp/UUT8ZBh3hKkbJNe288j/HXsXAFEgRjtK0HOAZx5lwrGW++XvIAIGz7IegEY01MnOmT
    VTknIMgIT8h7x5rXQL+nI9Ab6e8qHVADJT/XTUN2+nJ/rFEvXjyYX8Z8R4YaZZVbKQRjn8
    4HzDKE/IVZx32o89C7a2M4Seq60A4gdLI4VcHjofwxPImxlanNWMvNiNhDSJZJxJqmdhaD
    CvqwK/cw2FwZKCZyyOWlKsviWqC+IyaXmiVHIkhhWE/Nsh/vlKV6PeHNolxhaC88NcLHq1
    7/T0iVTqkbWfRDhEclJN+6ceJ40b6gvpZEAi4fd+3ouFy3Rh811/fSpDZdIQ3gNXQHgkql
    lX4nrUCO3Ml5EAtrr5nKiwhprwscv4LfKbv7KXULPDGn2Igb0ahNZLMPxjYa0SN7oHPdMx
    oF4CqnbssNFYmmgB9Rm5xzagqT3etv6ZeAyBJbVmUYTLUZTUmui/XNJm/ema8FVJaB99fy
    ckgl09J2Wph8c88T+o3WC9d6MeIhO/+xIfioK/Ck+UTBYyhpDlmMKLnrD3rUrVL2F+GtuT
    vME/RUIxrHjV1T6onMm2TVcXzZ1GFqhghKVScOd4roTjoIxqG6i0tH0GI8ow
X-ME-Proxy: <xmx:eh4Za1dzxgb5F7ckQk9Qc09z3kifETMqbMgxtDToxUPUotfRk-kPog>
    <xmx:eh4ZayyFcZIJCYfMArOdgu8NXfzR3PVZyqs2ZNjlWIxEdWytDbfXNA>
    <xmx:eh4Zay3PBieHIAGhFdyXyRqHWN7rJaUioUrXdnisSmwoqHjOwmNTdg>
    <xmx:eh4ZaxckZQCO_W7cCYZNT88vgar6WHRh73xoLy5nsCQwbJ95IiQFRg>
    <xmx:fR4Za9pW2oZF8VhSEB_XHoxkkB3aMoIDUZQo5fAH1Uu8UNdp4pHCfvB3>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D562032A009C; Wed,  9 Dec 2026 04:25:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AY1_gZxSDbFo
Date: Wed, 09 Dec 2026 10:24:52 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 "Finn Thain" <fthain@linux-m68k.org>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Andrew Lunn" <andrew@lunn.ch>,
 "Dominik Brodowski" <linux@dominikbrodowski.net>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 Netdev <netdev@vger.kernel.org>, "Greg Ungerer" <gerg@linux-m68k.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>
Message-Id: <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
In-Reply-To: <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile for
 supported HW since 6.13
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 05:04, Ethan Nelson-Moore wrote:
> On 12/7/26 15:37, Finn Thain wrote:
>> 
>> On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:
>> 
>>> The fact that no one has fixed this indicates that this hardware is not
>>> being used anymore.
>> 
>> Apparently you can't build it, but that means little -- absent A LOT of
>> flawed assumptions:
>> 
>> 1) All users build mainline within 2 years.
>
> There only has to be one person doing so for this to be noticed.
>
> Don't you think that the fact that no user of any of the nine board/CPU 
> combinations this driver supports has reported this in the past two 
> years suggests no one is using it?

It's definitely a reason to take a closer look at the platforms
and document better what machines exist or don't.

I don't see removing the driver but leaving the board support
unchanged as helpful though, as that just leaves those boards
more broken than they are today.

> When embedded hardware of this age stops working with newer kernels, it 
> is often just replaced or left alone on an older kernel.
>
> I understand that arch/m68k is to some extent a retrocomputing 
> playground (an idea I empathize with). However, I think shedding some 
> dead weight can help it survive in an increasingly fast-paced kernel 
> development process. I'm not proposing that support for machines with 
> historical and sentimental value, like the Atari or Amiga, be removed. 
> The less unused code sticks around, the less code there is to adapt to 
> kernel changes (e.g. a potential future requirement that all drivers 
> support Device Tree).

This is really all up to Greg, since he is the one that introduced
the driver in 2012 as a cleanup from the shared isa driver, he did
the bringup work in the 1990s on the boards using this and is still
maintaining the coldfire platform.

What I'd love to see here would be to move to a more formal way
of describing the supported boards, even board files would be
an improvement over the combination of board specific #ifdef
blocks and defconfig files that define what platform devices are
present. That way, there would at least be a chance to determine
whether a driver is used or not.

A few things I found looking at the possible users of this
driver:

- M5307C3, ARN5307 and NETtel/M5307 are listed in their defconfig
  as having 8MiB of RAM, but a current kernel/toolchain produces
  a 4.5MB vmlinux and does not leave a lot of room for runtime
  data, file system and userland. The older 5206(e) based boards
  likely have even less RAM, and none of them even have a defconfig.

- NETtel also hardcodes the an SMSC fast ethernet chip at the
  same address as the header file lists for the 8390. This
  was apparently used in models from 2001 onwards, presumably
  as the network appliances were already running into performance
  limits of the ne2k.

- arn5206 is supported by qemu, which in theory makes it an
  interesting target to keep, but neither the qemu model nor the
  board actually include an 8390 compatible chip. There
  is an 16-bit ISA slot that could take an ne2k card.

- M5407C3 has 32MiB of RAM (upgradable), which makes it the most
  likely hardware to actually be useful with this driver. This
  was clearly a nice piece of hardware back in 2001 and comparable
  to the contemporary Arm boards we still support, OTOH the
  board support is incomplete (PCI is missing!).

Greg, do you still plan to keep maintaining support for those
5206/5306/5307 boards in the future, or has coldfire in
practice moved on to the newer models that come with more
RAM and modern I/O?

     Arnd
