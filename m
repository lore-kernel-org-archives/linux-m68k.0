Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554449;
	b=RgZ7sWGm4t8jxZpLRyfLB6EFMX7U0p3DJqmMl+hj44vsKCmSM43+EkCcL545Yw0h5FMt
	 zTiVKIPYuJnSre5RmA6buplHYT9vj0RHnzgyhhkqnc/7gzWynJm7nPwQmRv8WjKvzwoR4
	 tHUkCFxEs+5YvNZ25RGlSyJR+WbnibnosjVI587KgAKsBnYTLqEitBdHSgzTKkyWirWFk
	 ZPInV3m1BAqClNKxsl8HnoAWiaQw6JLvk6jY9cqGvoQY4Enum6P3PI4Xj82la4y4/LIQq
	 cnrA11TGPpk50j8iFGo6Z48wdDHmPeBGahReIRf5mk6wa6btnbc3EBh4mlPOckHJ0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554449;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XctNZ3N6FqeXll5m8kr2ILmEUV7TYJwJp+kduXiLkls=;
	b=Q/qBLbWwRtSlkD/HxHUiVdShY7mbYzIkTUefGPMkbrrOzYfFrXWB7yTnnp5GkX1slsX1
	 ZpbyvuDGxer+20I3lJwhMkBg7sugWfYlU5MQ0g3jOhj3XQeriXMqzxRgFtW15sZ9asmEJ
	 VpmwPLvBf0vd3Sw7BW2MU5RJgv08QleF3+UEgLjb9xmah46ePgGKCce3pM7aqGXL5JrGc
	 debn322CSnM3B8MdL4rcTzc8uXdLe6opBjLcN9/yIEHfnIpK4/O5REbnzdMq8z3OWpBz2
	 0fPedcCMzIyzZYlPpceNOz/HVyaGKL4jHzbrqid5HeqgVY7f3Fd22apbh2+a17OIjhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=kernel.org;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D614C606A331
	for <linux-m68k@lists.linux-m68k.org>; Fri, 18 Dec 2026 00:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D614C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49A664189F;
	Fri, 18 Dec 2026 00:40:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1681F000DB;
	Fri, 18 Dec 2026 00:40:44 +0000 (UTC)
Message-ID: <f6e60823-79c0-4a5a-9d95-0b946dc86808@linux-m68k.org>
Date: Fri, 18 Dec 2026 10:40:41 +1000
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
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
To: Arnd Bergmann <arnd@arndb.de>, Ethan Nelson-Moore
 <enelsonmoore@gmail.com>, Finn Thain <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Dominik Brodowski <linux@dominikbrodowski.net>,
 Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 Netdev <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
 <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <4872f19a-6465-427e-97c3-d8e28a819a73@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Arnd, Ethan,

Sorry for the slow response. I have been traveling over the last couple
of weeks and am totally buried in email at the moment.


On 9/12/26 19:24, Arnd Bergmann wrote:
> On Wed, Dec 9, 2026, at 05:04, Ethan Nelson-Moore wrote:
>> On 12/7/26 15:37, Finn Thain wrote:
>>>
>>> On Mon, 7 Dec 2026, Ethan Nelson-Moore wrote:
>>>
>>>> The fact that no one has fixed this indicates that this hardware is not
>>>> being used anymore.
>>>
>>> Apparently you can't build it, but that means little -- absent A LOT of
>>> flawed assumptions:
>>>
>>> 1) All users build mainline within 2 years.
>>
>> There only has to be one person doing so for this to be noticed.
>>
>> Don't you think that the fact that no user of any of the nine board/CPU 
>> combinations this driver supports has reported this in the past two 
>> years suggests no one is using it?
> 
> It's definitely a reason to take a closer look at the platforms
> and document better what machines exist or don't.
> 
> I don't see removing the driver but leaving the board support
> unchanged as helpful though, as that just leaves those boards
> more broken than they are today.
> 
>> When embedded hardware of this age stops working with newer kernels, it 
>> is often just replaced or left alone on an older kernel.
>>
>> I understand that arch/m68k is to some extent a retrocomputing 
>> playground (an idea I empathize with). However, I think shedding some 
>> dead weight can help it survive in an increasingly fast-paced kernel 
>> development process. I'm not proposing that support for machines with 
>> historical and sentimental value, like the Atari or Amiga, be removed. 
>> The less unused code sticks around, the less code there is to adapt to 
>> kernel changes (e.g. a potential future requirement that all drivers 
>> support Device Tree).
> 
> This is really all up to Greg, since he is the one that introduced
> the driver in 2012 as a cleanup from the shared isa driver, he did
> the bringup work in the 1990s on the boards using this and is still
> maintaining the coldfire platform.
> 
> What I'd love to see here would be to move to a more formal way
> of describing the supported boards, even board files would be
> an improvement over the combination of board specific #ifdef
> blocks and defconfig files that define what platform devices are
> present. That way, there would at least be a chance to determine
> whether a driver is used or not.

Yeah, it is all a bit messy ATM. I am slowly working in the background
on moving to devicetree for all ColdFire based platforms. That is my
long term goal. That should make it a lot easier to see what platforms
use what hardware devices at least.


> A few things I found looking at the possible users of this
> driver:
> 
> - M5307C3, ARN5307 and NETtel/M5307 are listed in their defconfig
>   as having 8MiB of RAM, but a current kernel/toolchain produces
>   a 4.5MB vmlinux and does not leave a lot of room for runtime
>   data, file system and userland. The older 5206(e) based boards
>   likely have even less RAM, and none of them even have a defconfig.

That is right. Though some of those boards did have SIM slot memory -
I have some with larger memory than the default sizing. But, yes, those
oldest boards are very squeezed for memory these days.



> - NETtel also hardcodes the an SMSC fast ethernet chip at the
>   same address as the header file lists for the 8390. This
>   was apparently used in models from 2001 onwards, presumably
>   as the network appliances were already running into performance
>   limits of the ne2k.

Confusingly the NETtel name is really a family of products. They use
a range of different ColdFire SoC models (5206e, 5307 and 5272) on different
variants. From memory the 5206e and 5272 used an ne2k network device for
at least one port of ethernet connectivity. I would need to check the
hardware (which I don't have in front of me right now).


> - arn5206 is supported by qemu, which in theory makes it an
>   interesting target to keep, but neither the qemu model nor the
>   board actually include an 8390 compatible chip. There
>   is an 16-bit ISA slot that could take an ne2k card.

That is right, and I recall that Freescale (then Motorola) actually
shipped the Arnewsh boards with an ISA NE200 board in the kit. That is
certainly how I always used it.


> - M5407C3 has 32MiB of RAM (upgradable), which makes it the most
>   likely hardware to actually be useful with this driver. This
>   was clearly a nice piece of hardware back in 2001 and comparable
>   to the contemporary Arm boards we still support, OTOH the
>   board support is incomplete (PCI is missing!).
> 
> Greg, do you still plan to keep maintaining support for those
> 5206/5306/5307 boards in the future, or has coldfire in
> practice moved on to the newer models that come with more
> RAM and modern I/O?

Probably not many people using those older models. But I have been
keeping them working. Certainly the newer MMU variants are mostly what
I see people using actively still.

Not noticing this broken is probably mostly my fault. None of the
kernel defconfigs that cover some of these boards have the MCF8390 driver
enabled, and they probably should. So my test builds have not picked
this up.

The fix looks easy enough, and I will generate one for review.
I will update the defconfigs to better cover this too.

Regards
Greg


