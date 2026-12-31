Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682108;
	b=xM3YU5MDl12bSYTRdU84rUxFcYV0zMhr0vOzhcRhBCvqu+3SnjjhKZwnU7Yd9JHzIIwy
	 azZ+cebYPgEPCz8mebIYDe6q9+VWtp+tjTGThG3ElWJ7TBe6Jd7qFTPu3CEeBxUZO82k/
	 asRwI9YjdzfTn3D8OEWsXgbcMi6iHGdZA/0+uSJF+zLnb0B7Prkbc74yfAe3tVRQU7D6X
	 b02SMn//6Wja2VGrrfeERKm/D3rxlX4/P590jilTmiyh6T3URKgwYNSXH86o9PqZ1U2d7
	 H3Ldj0inIzDJ3DxnxpLkw9V0Ln8i+l5UrthOXbAoQJ66JHoDRrf16ZeoJwfTrsHomSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682108;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=MokelY6kUyUdSFdpRZwhNwYoke0OA0Q5N4UvNaOOk3c=;
	b=X4+qURyf+Sb4owEL1LXMPF+yHeCsyaG1KglUvqklgtxK/wgr3XA/sQmA4XiYzVoPCc/K
	 LGH8UxV4lMfuqP4lN2Ym2RsVg2LMyM7nDxUYprQBdyMimMDRSzA/CabTwrHzLueHr64aw
	 Eczp4fUaUz0t+pMJHBd4Vv9jE+wkcA8JNdX1cjd9bfb2xN3JT/TYj+VhUjK8W3WEmirHj
	 s5GWb3IlfC2YGH6RkgoKAliOP22MfVBNnrli9mfLKAUsZItPO4tnv5uM1JPHKGRh3J/cT
	 BBDdLcbh1dhPnE2WE49Xa9bmZhgeo4A0mTwUh13XpAjfMJcUptJLbsWrIAXZIsmlYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=pxCcYn0O;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB073606A31F;
	Thu, 31 Dec 2026 01:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB073606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=pxCcYn0O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=MokelY6kUyUdSFdpRZwhNwYoke0OA0Q5N4UvNaOOk3c=; b=pxCcYn0O1qzStTyP
	BgXf6fyPzOp7oP8ZuH1pgadD8cpgEFOH26+Mb3v7/9xdF8xht16VUKMsxlNc63kkkeS/3BccSrVxz
	CSjTbgRrz+2UMghen3ySrh0CjgKeQZjsDCji52dBclfdNgYncfJpceGt03SdK1gN/hSsw+nyzj/IT
	kvJOB0IgngsUP+4XWemQoL5KIq7a1GgUtmXgGzJYYu5kQHgEm69x9r3hPZ/+Shqp3Lhqp74Rj/0EX
	8GW6NRLmzMGSCylei4zuRdCQeIChKgpAdDZ40LWMRnpCYaTPIkgiW0jwAlRuOFFjBt4MzudDVsebg
	XRzL3mGhXvBr5SpZ9g==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xj5Ng-000000005XN-3p5w;
	Thu, 31 Dec 2026 01:55:04 +0000
Date: Thu, 31 Dec 2026 01:55:04 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: Daniel Palmer <daniel@0x0f.com>
Cc: sammy@sammy.net, geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azW1-DaOvk_rYYdQ@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
 <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 01:45:56 up  7:22,  3 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Daniel Palmer (daniel@0x0f.com) wrote:
> Hi David,
> 
> On Thu, 31 Dec 2026 at 09:32, Dr. David Alan Gilbert <linux@treblig.org> wrote:
> > Nice! I've just booted this on one of my real Sun 3/60s (log at bottom).
> > So,
> >
> > Tested-by: Dr. David Alan Gilbert <linux@treblig.org>
> 
> Awesome!
> 
> > Some questions below:
> 
> > > While doing the QEMU work it also fixed up some of the machines
> > > so they work again.
> >
> > Is this a separate qemu from:
> > https://github.com/MelkhiorVintageComputing/qemu-sun3
> 
> This is separate. It seems like everyone is burning their AI budget on
> similar things.

If we keep the AIs busy on 68k then perhaps they'll be too busy to take
over the planet.

> I'll have my bot look at that tree and work out if there is anything
> we can donate. :)
> Hopefully some of the fixes start landing in mainline QEMU.

I think the last version I'd seen on list from them was:
https://lists.gnu.org/archive/html/qemu-devel/2026-09/msg00739.html

but someone else found me their git tree.

> Since it was pretty hard to get QEMU to boot some of the OSs that use
> less exercised parts of the m68k like non-4K pages etc I've started
> doing the same thing as I did with QEMU but now in FPGA.
> There is a ~$100 PCIe card with a massive FPGA you can get from
> aliexpress and that is big enough to fit a complete version of any of
> the m68k Linux supported machines[0].
> 
> > Do you have a git with your other patches in - do you have just the
> > serial or anything else?
> 
> Yes but it's a mess. Once my bot has finished on some FPGA things I'll
> get it to create a clean branch for you and I'll send you a link.

Thanks.
For reference I've got a pair of 3/60s, both have colour graphics (the 3/60
version of what I think is CG3) and I have a SCSI emulator on one which is happily
booting SunOS.

> > Now, to find a userspace!
> 
> I have been working on a completely static (no libc etc) userspace
> that uses nolibc from the kernel source:
> https://github.com/fifteenhex/smolutils
> The shell and stuff is very limited/crude but I needed something small
> enough to run in 4MB of RAM on a sega megadrive.

Yeh 4MB has always been tricky to fit stuff into.

Dave

> Cheers,
> 
> Daniel
> 
> 0 - The current bitstreams are here:
> https://github.com/fifteenhex/smol68k-bitstreams, I will make the
> tools public later.
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
