Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776743;
	b=YQkVuL68mYi2GunBHJnSABNqPd0yt3k5YUeQD5nvGhPi80tCB+NFhLH7UrXyZX6YElW2
	 uzvTLN5t9YkR477/qNwMaYpE2fVlEHSv/a4B+BehBCNkFU4kg96vLJJp+9f7yRrTYG3Xt
	 VdYK0svivQCZVFX7a+tM6tN0NzGJvVmwWKJfNO0SUkcRIthZJvGHsxGtcmg7spWX5Riog
	 ThqPgH+meTCBYEE7tOTRVMa89KF65A2vzaEvsdqFPqopRxmz6RaiyXyb4scyOufFcqC9b
	 rm5COhw6T4M7nhA7HbSmM8v1XCTZ0o0CuPIyrhY51rds4xrrJm0rFZFL3GW9svg1k0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KntrjcABGQKPXcmb7GUY6Dl6AuvJiV6GtyeZsO7wocc=;
	b=KvsRKvovk4FrhR5Q/CHOOYv7afldkDLVdj5FQjUT5OVWTQcpmebk8KOvSVlJWnZoBm9g
	 gagvqKuyDdWRGrraJokcG16pL50YM1GOf4UVLhii5+ULkwz8yWKrIb6+ouVS9BgaK84oK
	 IfsDaFVWpXZT9XUzWHnb0vn8SThvQLUonmmH9vEd/MWFAYacT5laHE5U1yFWVFlBw4Iap
	 P66wvyZjH/Dp4Eleki1hrLLsSKwhNZ9TgJkcdEwcUo4rcUQN7wxnppEieJMM648nLjEgY
	 imt2lrrSjr7vt7sMwGXV/0fB/6VzjsQRvwFpaBEWHN1LERn2n50uVP5NYX8FTJ0bkrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=GxMAT+0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19984606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 04:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19984606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=GxMAT+0L
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so10283089c88.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 20:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798776742; cv=none;
        d=google.com; s=arc-20260327;
        b=pSkwv7uXq+5hkWBTjLU9dQxvBPvUKg+Y4sLqPFPhdGEuFFFoTOyn1ETNTgwpr8iO1w
         QK6ArJ4mhdqTs7iPfuyBL7nrCf5H+slUnHCAMaIK65gC/0k13mRPim5TvffMzl1CTjpo
         Pf/O5HF/S1z88XmEZ/qmI5OmDkZlSau1mxa+cMbTxAAsO1/lqvWa8Lf7nhG+GnU67BYV
         Xtt0hL5YC+84Ina8XnVoZIrAkzRNlF1924CkMRFxj7Bvit31yjynMajKuq7e1NF0RsZE
         t5SQ7xn6lrcchDqptQmPABq1gaXaKWP3mgrrvGXPkuLa5+o9QmHV6PmdjXJlzL4SR+h5
         TcWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KntrjcABGQKPXcmb7GUY6Dl6AuvJiV6GtyeZsO7wocc=;
        fh=vHoQ+HR5uyCIO9MDp+ho5ZhYqDW8mwBj//lH6L6/WS4=;
        b=jZ/aefSXBUY0MlGfNx40ZggRtRXBmzdAMjFdZD9koeXBs9Y0RYNH80zt1onrZPEiSt
         psRLN6tpfwVTgEuyIvmJz0bvvyvrfUasJh4gFPu8Xg5QpIKgLBaCUjbwaFIqgf38gOwX
         hzVagV+Ai1xBRWwxChVO7cnXP3Oy2OsGSwfcKtCaGuXWQt+JOGR4E3yZRO13KlpWCW+N
         ucsoBxdKPSP3QCQNsYJ983FpnJFx7RhVBjvf5oUDTk3MIzjSwIOiDZjXI2q4/9j8VsST
         9iRwBLhPA7YJVdzGr35rmmtp75TYC0xcdSrXF/XerEJ1Pc4bs6TwWClECQ3KiwJbIyug
         us/Q==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798776742; x=1799381542; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KntrjcABGQKPXcmb7GUY6Dl6AuvJiV6GtyeZsO7wocc=;
        b=GxMAT+0L5UE+00Vni6pTvOCIiq3NwOQCb8cN04ya4NU0DKv+T+cXPm1Qh0HimaH1+O
         E6asryYeULBnx/hWW4JRIsUcTp709X2CuMUesJKXwHcNti/X8gCymZLjmMhOV6czciNK
         +aX260RGe9GtdY+b/R7zXleF5O2u9ZrhokpAw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798776742; x=1799381542;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KntrjcABGQKPXcmb7GUY6Dl6AuvJiV6GtyeZsO7wocc=;
        b=E5Rl4PRWwVcy7v78hp3KAViP9n5RkyfW7fLDi9kYNbgiJ8FK6WpPYjfBW7cjqS4KF8
         cFX8xKEYILIgW+Ssp3jfNEt3jbR59g0PiVCfGoDnHFHXUwH9Kebq2Gla2UuvxcW7n03Q
         Wg8UPu9kL9SSfZP9SrBQIjIq2BaaD53SVmmeUoe88E112QlsDGCRFxOJ7PWdUZguEVi8
         fSJ2/lmk26ng6J9IZUoo6BrKsaQQux25xk7YpG2T2ATmh0y4FUFEQI8InWJNZAqQzXz7
         BjVatSpMDamNGEScomo30eP0If/5ffaUiqsiVAAyHHpmXtA8Yb+ojT9tGgX6wiRq+DDx
         +MVQ==
X-Forwarded-Encrypted: i=1; AL+hErF3HH7tLPXnr5hcEavcEuQ3ZFo/hLYN65KF2Vv4C/v204cvrglF5x1cJ5M3tnTiUmvrVVtooCsYcbf6@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEM0ckW9mQnO2wyB61L86bs3lkplV8BGxtnGvtaz1cZLIlz8GUc
	9mj0R8TfdOOAhh7FpCqT/49XEKhYtr/ROL+No8uPreSWoWR97VjoH3hyaoqNSnYmDXZnER3icmX
	Wt/WRoFs56qYOpD7HmRRUPIzBIxAYOMImo6JstPvfBQ==
X-Gm-Gg: AZFdTZdGgZM3hbHwm0q/zah3NT66788iEbW9PzLgSnEQUEGDSk3/l+/M89v6Rf6K73W
	rcIrmbuvPs7eQY0GPnUE5mp/Mk/cUtdZFnHiDT8QS1KuatQbvw5Rdr2ZYJPEBTeeaJHVl64HkyQ
	eQjWeOyaFPXysRDE9nNmcmt0eYd/hFtwAywdhDFjaOBqc23AZxdxjgUz2Ny5erC8HmcEiwk8pCM
	RzTYp8hVYecRcEhcdX80UXO1r+cZXYynGW91axqycQ5FquSEr4ZS/BaCfJ9wif9sRayXCj4T5lS
	9ZD/TtIaksQy8fqDRbhjpLES5omniasd/w3iE1kdJVGkOSIKVKOhFkfYM3XOGFmZyS84IWksgxe
	FEXkkW5A6zRpvVuQmbwvEOaH5QsmNgbvUpJfOM+fpEx6Za1fmI5PsyzivtQ26IXUe6FSX504Tm1
	Q8bqPPgf9dmLpFQ2x6
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id
 a92af1059eb24-1c9b731bc18mr28557304c88.14.1798776741849; Thu, 31 Dec 2026
 20:12:21 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260924111851.3501100-1-daniel@0x0f.com> <azWiibkZHDtSAlSe@gallifrey>
 <20261231111407.075434c2@pumpkin> <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
 <azbxpNJun9jDHC28@gallifrey> <azcI7LMHanTFSuX9@gallifrey> <CAFr9PX=QTNS949XS8U5rVJMhjjrbwvHdWzuM-7u8mom8io1E-g@mail.gmail.com>
In-Reply-To: <CAFr9PX=QTNS949XS8U5rVJMhjjrbwvHdWzuM-7u8mom8io1E-g@mail.gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Fri, 1 Jan 2027 13:12:10 +0900
X-Gm-Features: Aa3M54q9U2ZcwOfttzywpuVQXFVW3_PyyZHru2Z2od78kAkx368rcxisok9mjWQ
Message-ID: <CAFr9PXmaxsTzpx3MMQWnMbjbRkw4-sCkXkr+YknC=H=20CmnyQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: David Laight <david.laight.linux@gmail.com>, sammy@sammy.net, geert@linux-m68k.org, 
	linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"

Hi David

On Fri, 1 Jan 2027 at 11:49, Daniel Palmer <daniel@0x0f.com> wrote:
>
> Hi David,
>
> On Fri, 1 Jan 2027 at 11:01, Dr. David Alan Gilbert <linux@treblig.org> wrote:
> > I guess it's time to start building some userland stuff (anyone know
> > of a distro that builds lower?)
>
> My robotic friend is working out what patches buildroot needs to
> create something you can use.
> I'll share a branch and a tarball if/when it completes.
>
> Thanks,

Buildroot was apparently pretty easy to get working, mainly needed an
020 option:
https://github.com/fifteenhex/buildroot/tree/intern-sun3-20270101

It seems the secret sauce is to build everything as PIE so the kernel
can relocate stuff into the weird memory map.
This is presumably why my nolibc based userspace was able to work
previously because I added static-PIE support to nolibc so normal ELF
binaries work on nommu.

Cheers,

Daniel
