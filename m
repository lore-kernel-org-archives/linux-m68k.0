Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798720147;
	b=2lwMB6y3LmtvtRZmVjR26XjMIhnbROWCzxwRJAjLCO320e+RcxHHxxhUZSEs4rI+agDl
	 vhBK1c2E3gDpirfGyhI9CdrrM7hewUUY2TsVd5ZIMmQedt6Zvl9SOGa2gk5pwIHjsaBwB
	 jMEu9dRKPI+GVOghs+phV/MJZvjWdU8lkDcep8mJ0gpuETo/fPK5fsxfnN/UrV9fA3OSw
	 QJkRYa7pUXVSeGEjy6OLnu1PtpnRAigb+FaQSy0ZQWoscFEIvjsxcAbSh1zHCukwSqCpb
	 gdWDzASbkSGhERA9bkliqzjTrDJiC6hpoLYfMA2DkErIg6dTD4io99uQgfBylfdx4HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TgiDaKIkPQt/sjhgT+inDmRmwJhvzdF7oO8DKmHweH4=;
	b=vxkvTNyc4JvJz4cd0QQ51zBMXdivxtmfnI3DWs0JSvXBFjHM2DZGmX+J0MqlUbGTIqPA
	 S0YFOUqA3hJKMgoGJaqLWQ5yM00Jca8D59t+vlbvDua/c4XE3Ei5kcOOHmO1GvGoZ0y2w
	 SrPVCc9ixzIUcwfHMQolw1Gp8Zwd7A22ov5UMe6YdcqbMl8946dPDB71Mtz0hmNEoGHZi
	 OuQanOIWGifGTL+Zc/9BB0Z+xAPyOKI/NkLqYmiZN/OwmucKsb6ivbq/qW8iSJNbgTv0p
	 EH7ruclyjYtgnqvPjfVPyf+BFl7n2JnklMc5egy0ffmehYTYXsxmrrcblC9pqQWpF9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=PTF0B4Mf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DFB606A31F
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 12:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=PTF0B4Mf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38abd922fc3so12755851eec.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 04:29:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798720146; cv=none;
        d=google.com; s=arc-20260327;
        b=Z5m3CSMGwaRNcQJ3OJZ5V+Ycbxqkcci5Y5JlRvM3Grb7IPNCuJUjDNOMeI0SvcJuJo
         HZhemnEOdVqzr7JJszPFuAVfOv2j1JCeni4Kr79EJG4k0oeLByTUrO0iywjfqpRUZBzV
         Jv+zvyCJHd//oZQMvL3UVcLJ054nJ7a2Bcn7AOBCRXnru9bTuZ9+dsxyzjq6C7LwE2or
         Ba1MBh0aeRvdVA7+DBjR8OyGcy3CUxzFPrnHEbVV7mGN4v+z1TUSoy8cIKyXq7itiLC4
         3xz210pgJO7sIcOinMMZCIQ+OZQ0TutosyS5NwIVEgyV9OnM8GgBplTirYuTri1QDfsd
         oJCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TgiDaKIkPQt/sjhgT+inDmRmwJhvzdF7oO8DKmHweH4=;
        fh=Q5qIcsRSmcl4YRjoIMaqkv28zrdYT2aICJd3SR3PJr4=;
        b=sqiVZ912677Wti17bwR1ehKSlu+lphgtxdiz3eh1wTTOXOiVn1BJKSUj73KKBUeetC
         WlRJWAoKcnvRLBFW6z0uiM69W/akC1KIqszl/9LHx1+CrtvhaGU6K5GnOyEKhgKn3aGJ
         rI9DgwTi0pLAdCi270j4GwsLegfj6BARfmvO98WNOvM/00nHoJFhbL8FJJMyGJbdK0af
         cu/YlHy8yHffCkthvHUyvdXq0egtQXzx+n23qVidxLDjDb2DVhsAmTkgpomqRkDsDnpq
         I7hAeoCRV/l7EJCxzgAm3QIj4mjV+3DjJakHLNRJj89ju9NojSEsBuuGw1k0J5CswlcS
         D7VQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798720146; x=1799324946; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TgiDaKIkPQt/sjhgT+inDmRmwJhvzdF7oO8DKmHweH4=;
        b=PTF0B4Mf1jTPQJ/um9gwF13brbNIBZ+a+SLjLAC0DymcWxW7wAjKGfBWfX3TDpqIEJ
         QeqiP3Kokki22i4oz3dsmG/UPeFZI8jgbL2e5OLnDXMgrq+pawqStnjw3yEop5GcYozh
         RxM2hiZzEFxaUAUHogxiRhtVErNZRCiutF3dc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720146; x=1799324946;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TgiDaKIkPQt/sjhgT+inDmRmwJhvzdF7oO8DKmHweH4=;
        b=Ase40xB3ozWqlwG37NKWUKum8dLk9ziKhVH6nS3fqlzH6imXT65fklKlNepDW1e8lw
         9lq0zRz4dpU+n0BAPqnfqu9D+wMt+KLQlccCmOShJ4WQq4Q7VfsZnkoYNen8+B+dfeVO
         mz3wMZEgHQyGuw7bxtxubJKMq1X6n4kGAlT8pZ/K0th8FmMmnAf265xKpCRtyX4sGcWh
         ZF/5LuI/4x8+9cs6MDVgTG8nS/tb+H83UhPGudnipK473OqMiPhVBPNoWvl7Po4Cd4uy
         jwm/6/LJm33kgSw54MC6Tc4rCruhtcbTixXHQgOef3kCq3UQUvzH2hFwactRRYhvpt+p
         cFnw==
X-Forwarded-Encrypted: i=1; AL+hErE8eHT3JJhNbrQtrabA8wlqVYajafmyU1tZ3Ag9Tj9OeyBY/Smbq9omLEmXwu3O3ulpRfh4WJFwLgGb@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uF+aI2Gajq9b5TMCxBxlnuO0O/YEwzgrJxC6Vc3eLX9b4LL5TxA
	p/95XBfahMBMC+p2i5OGBH1cCalyd1AaAlzSttM8iyOfgylGP0N1U34mnm2iweWtl+J+OpQ/dgx
	KdmlL7NESp57vu/Gm7FQgUQQIUJMu0XydNIqzXc22Wg==
X-Gm-Gg: AZFdTZeIEBsb0YypGrfqdzq2oM2OpA1wlOw1EjIpMmTzIdCmWfPy8S7RSUEM+1lFr9R
	KxYO0yC8970QR05HUk0BrMpdYWu6wt8uuj1d0IGgYrrMqaQgVazkJTYt8EDbRlDa8+pNzsYofzU
	UvXGf9JwaYtJmLMBJsc+y4li9iMnHf/iNWMA0eT1wrHk6jK3grjWadHNULal2HGLy8fILBm1Gnd
	Ptz6cVVnigYrizJdrIyY0H46KXL4RStDpTo2Y8Ot5pcRB7WEOvcXFYffdYmdfF/c+hEv/qACwkJ
	TlEwu7pMnGIPzpxgwlTfnCBd/KMwJzd2hinFCvVEDpTz1B+xwsGvSckDKUt4sNaHZVjPd69HRSG
	fWnTVmBKUXItVOmrLAq0ONNZGZ0GpcfnDplk10EhkI3fHG34PiE/bsEIrI0RrctaaQwIBlTFRr4
	JXrjFBcpo4i/JWZqAR
X-Received: by 2002:a05:701b:4506:20b0:1b7:8093:dd17 with SMTP id
 a92af1059eb24-1c9b210df1cmr26006912c88.1.1798720145739; Thu, 31 Dec 2026
 04:29:05 -0800 (PST)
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
 <20261231111407.075434c2@pumpkin>
In-Reply-To: <20261231111407.075434c2@pumpkin>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 31 Dec 2026 21:28:54 +0900
X-Gm-Features: Aa3M54p8D0WVgyveP0qgz1yref-lbDfgLED-suVZIjEv5tqno7s7eK24dRvQNwA
Message-ID: <CAFr9PXkKKh8AJSwNBHAZFPWHjchyCvWnx48Bz9hZChBw45BBwA@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: David Laight <david.laight.linux@gmail.com>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>, sammy@sammy.net, geert@linux-m68k.org, 
	linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"

Hi David and David

There is a messy branch here with a bunch of stuff the bot has found:
https://github.com/fifteenhex/linux/tree/intern-sun3x-linux-20261231
Maybe there is some stuff worth having there. At least some hints on
getting things working.

On Thu, 31 Dec 2026 at 20:14, David Laight <david.laight.linux@gmail.com> wrote:

> Maybe its time to get my one working again (IIR has the colour graphics
> and I might still have the monitor).

If you get it working in the next few hours we can officially say the
linux sun3 user base has massively grown in 2026 ;).

> I've never got around to wiring up an AT PSU (an old one designed to deliver
> all its power at 5V, not 12V).

mmm my Amiga has a lot of stuff on its 5v (motherboard, memory, 060
accelerator with its own memory, PCI bridge, modern-ish GPU, G3 PPC
PCI card) and it's working fine on a corsair modular SFX PSU.
SFX is still too big to be hacked into the spaces on the broken macs
and sparc stations I have so my plan is (eventually) to make some PCBs
that replace the PSU with a USB-C PD input and a bunch of buck
converters.

Cheers,

Daniel
