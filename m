Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762921;
	b=wdeo/VZjFAhc9pht93pEFO31hIRqFLnn1P7FsiSBKrMN//ZkirzarzUiKifWg6gJclQj
	 tfsIWWQbb2eqrvg7id6orSCd532xLld4l8eTUKd65B7AQ1diReWwhfBqCKmvKt4wJQ9cK
	 wKBhQyXk6N6wwxXTOkf2EPMEhTFpsgHwsvJOt6jJIHu5+shMlNdf1l0V8QqDqzkeZJ6ef
	 WXpGrRA+MojtkEol4ccuBjmTA849qbXNj/8x63+AFUSJhdHlsCxMUszvhV89vWuE/t87j
	 6AmXyr5mFgwkwvKPMe8FXD9CezLwgA0Ay3XXZv6F06EyjDwtMHFU572dqVE0vSbXthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762921;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=zR7dfIIC1U9qaRzwbbf/FxfVpnNIStshOIvxzAF3kUc=;
	b=kDLwpyIYAfjWHN9K5PkzdH/Z3IIZtuuAlyZZExZ5pSeRgYPhkBwEUATfLMRpeykrzcjw
	 /Zp55LCRrZjTlLH2wQCYIW7Lcy2r37N/LWjI/edV5926eyxduPHTXMDJlcM6zBpjlkkKM
	 w74sqNJTmD58hv1dSLio4/h+e/Rwol6cgckUtqJualJyK+3otgArD+LhuN/AfsvNxvCTI
	 qauWwT4QPVLcgUApigJC8dL6VupLDsbZII7XXM1HdMIpiIgu33qYyIISJb2pe+KkIl/NC
	 5BCvj2RQMvQRs+Fxynph6VBxeSELVurdZBvJdie9rpDbRfH86B5EQc+qbk2r4wSDEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=bRsclGwA;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A107B606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 00:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A107B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=bRsclGwA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=zR7dfIIC1U9qaRzwbbf/FxfVpnNIStshOIvxzAF3kUc=; b=bRsclGwAB6pLJyEe
	Z1qCu/b3pCAqDTpCqz9NM6F7OBgWLgo7mutNaWbCuTTGNNJoTpEbTJa3+G/jznudFA7DwazvQI8UE
	E+OfO2qQfeQNWUUKp335mDQGZBL1yMTAUzuPewjRKAp1ooHP352DuV06ehXmqjQpauTqdrEQSAc3p
	Bm/SBSLTXCvyM44IHkadWqyqZPoHliJMQYM9zJesidWAW61y4r4YdU3mQ1sCfXwrYJMxGEvFFeeqY
	IyFyjr9dW11mCkyg8Eu/Gtp69gB+qqBShRkBx8uqBGnhX7o8dK2xo3pbU/7EzLC8+yPIr/IaV3eQQ
	SOKtYknRtJO1dCHCzQ==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xjQP6-00000000J2m-1vHp;
	Fri, 01 Jan 2027 00:21:56 +0000
Date: Fri, 1 Jan 2027 00:21:56 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: Daniel Palmer <daniel@0x0f.com>
Cc: David Laight <david.laight.linux@gmail.com>, sammy@sammy.net,
	geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <azbxpNJun9jDHC28@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
 <azWiibkZHDtSAlSe@gallifrey>
 <20261231111407.075434c2@pumpkin>
 <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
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
In-Reply-To: <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 00:19:06 up 1 day,  5:55,  3 users,  load average: 0.00, 0.02, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* Daniel Palmer (daniel@0x0f.com) wrote:
> Hi David and David
> 
> There is a messy branch here with a bunch of stuff the bot has found:
> https://github.com/fifteenhex/linux/tree/intern-sun3x-linux-20261231
> Maybe there is some stuff worth having there. At least some hints on
> getting things working.

Thanks!

> On Thu, 31 Dec 2026 at 20:14, David Laight <david.laight.linux@gmail.com> wrote:
> 
> > Maybe its time to get my one working again (IIR has the colour graphics
> > and I might still have the monitor).
> 
> If you get it working in the next few hours we can officially say the
> linux sun3 user base has massively grown in 2026 ;).

I'm currently fighting with an error -12 - which I think is out of memory,
(even when trying to run a busybox-static); so I'm out of time in my UTC year;
Happy new year.

Dave

> Daniel
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
