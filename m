Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481398;
	b=NUe9La9zV+tGZrSCdo7XKNeRYhxzEHAKdoEu5K4Su2Mg6dOg9KSSqDt/N5231qNMT4TJ
	 jC9WmMJdd4wDQgphLsq6RSjU3B9rFixXVzCQ42xCRS6Z9D7jU27lFG1d6I5PU0fso8VZ5
	 y2i7cAc/lgQyvwqr6VK440I9w3NMG7S9gp8cDc3G2rIzTrVvKUysdOD3KZYCUU3GYdBx7
	 eAVn4bLZo6NJtcCRIiYMCvfixDdHryGteMQxM1OU80PnFFr87+X+kgwtvaMhfqrZZrcYG
	 FZ9gMYBhEY6vyQUECSEvY9dwZja/9NtL2rBjJ06rT6zMpxYRtLLDb4rcu6mcPhJ2lzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
	b=yZKyWfXtzh2l64hFWhjntGUi5J6mX87nKCW9bLKLOZmF10J9aYnqH+CFyqFJISuYAh4h
	 +AUWr3QtCRNvZIHWlVPpTY+Rk9A4soP/yRP6IWiKpGt4KipPaRGQXCoH1z19WIgbGEoPS
	 /rKg4QzZvIe/NvpG7qwleYD0Pf9DdNvk3V46F3ZOrnaRHID06KxpZR0pNHnvs4OOzEh+k
	 iwwv98VIyFyeiwGPsnkaUsCVqFkQ/46gUIFXP6Ftc/LsPgGIcROpaWwCkH9ow6WxTPcLL
	 xzQyra9T4oZkGtHgZoxq29hPds3cqPqHeOzaaC6tmy3EKDtAgKT1oG/wNLl8LGGDlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z0j34aiI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C39E606A322
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C39E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z0j34aiI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so1977572f8f.3
        for <linux-m68k@lists.linux-m68k.org>; Sat, 05 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796481396; x=1797086196; darn=lists.linux-m68k.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=Z0j34aiIKYGkiZ4k1ZHbSATAQ1i71lGyGakYYk+B+NGVTICbwJvw09U0R1bOMtjdEb
         khNvq357LHcJZidM99RX9cnxCd/IXio0P0auiPHiCFXODoHWnuoPLzH+/+oKeyxKyMrr
         x7Q6q09t5OsIiXT2Mf8cnojfh3JHLmxnCFs993B7K3z/vZvqKtFjXeelCGGRGi0klL5d
         PMOyfKC/OIvOzz35VeXBTUQgz1XKWL9KhpUy8y21K3DsuFeu7lDqX2iLjDQMkJ52ecwO
         5+WhUYfK2dNyKg5EdhKh8xRIafJ1WJElJGoR14uiMMLtM1I7sw9fy1uu92t12gEinkfc
         tMiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481396; x=1797086196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pp705/ipg9wVJsGN34t3baGUCVVe9OSr0b8HFkvM1EU=;
        b=W68WePRRWwhklCBoWLj8oEEgD1IcoFcZHmFtNnIprF5b+coCePmcN/QcrgVVVPlV/d
         fGM3taznQ1tdYTBWL+MqOiWjrGrLrQbZt1f7EiGqugOkM7Qc6TfOIsxUdXjSgFwHpVmB
         /O+r54icp0JLUX02K3nW0idbZ9nVhMQYaPQNfzqx9z74gJe6IHm7wEX+PK/94ZCLH4uh
         FR6PQR2+jF86EdluuAohM3tPZ4+KqfteXFs3XeXJ3XOytW3WpDLDILw7MXbfFH19qEOD
         lEQojdumVzLhhdBnUsrWuUe2fJNfdw916DVjd0Oc8868NbzbVO28XrhwAtaJOWGzaoZS
         eyqA==
X-Forwarded-Encrypted: i=1; AL+hErGFL9k4aMA3mues9ieR9jILg5byQ7JXiAQxcwTnbO2aRCj99Zb3ntQ+0erj1WVJqJJ372mif3NO2bcM@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGP8qG4sgbRHUrdjEq0Jr/BFfCHFtP9yc+mog11bjvSCSOO88du
	GdiHRIfvqQbV/sfAyVIONnZU9crKmk8iZT/Om7mK0TCu+8MiWj/vefWpENVyBzBZD90=
X-Gm-Gg: AZFdTZdxI8WK6IKu6QURNXAyYykgQA329iHUwGe+gM4RuUqQjwalOktdW0JM4du+jdy
	YBIxdL13tmtt5D/R85N3mBvsqgYcY8NA3CWy+NghQuv5KYTjVVRdeK2YbGNNNwaZKti7iEvpo+o
	OAGpa2x4yzRqhlXPqrnghcpJhLUjqvuBxPl1EeuuxfuXroXAWbExuLKlGYdJM8bTg8eWYDkr0o/
	gmBueNZdwiHjizT5UhK4kVCBrkKuOD34zo3HSS3pYS77aU5GXPwdhs+Ec0akkXRKIR1PZHjIKT/
	xsdgwS8Ame7LzkSwqiGMqJv7sp6fFEVbA6KdS+wDLDMmS2TXgj9mehouhH3L3S5za1558+oDGEg
	4ib6dq98QhQj9IWOFsnc6GhyJ+hyvNyTWNjbuD9FSnYm8XrpaZ5pQL9vhgn8NY4ekYw32gnh4WX
	8w4zT9jp73lNG6Su76zGIpP2ZhALP8pVzaZlQgIEOORqqCiExhiT/kTk8rsgF1snbA/UV8DIpCL
	VFnF60pQOLUbOsF3tuiH42zbVVRi09QaTxaXHVTkZispdnXYZ3qyhq+PFgh7JHvQmZDRyq680oR
	s4WUXHHRwklkv2frPyqBmwovc3KabyAyZQCWZ1Xv0/f9e018YUKxRg3m
X-Received: by 2002:adf:e001:0:20b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4d1e291e15emr7444778f8f.4.1796481395864;
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17426821asm11167191f8f.45.2026.12.05.06.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:36:35 -0800 (PST)
Date: Sat, 5 Dec 2026 15:36:31 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Nicolas Schier <n.schier@fritz.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
	Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
Message-ID: <axQhC5QzPXYJPSnf@monoceros>
References: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2vxsqkjdkndiazja"
Content-Disposition: inline
In-Reply-To: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>


--2vxsqkjdkndiazja
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] kbuild: m68k: Use target specific temporary files
MIME-Version: 1.0

Hello Nicolas,

On Fri, Dec 04, 2026 at 04:59:50PM +0100, Nicolas Schier wrote:
> Use target specific temporary files in possibly concurrently run
> targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
> breakage.
>=20
> A later beautification may provide a central cmd_strip macro in
> scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
> here.
>=20
> Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
> Reported-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
> Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
> Signed-off-by: Nicolas Schier <n.schier@fritz.com>

Yes, that looks very likely to be the fix for the issue I saw. Thanks
for acting on it!

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--2vxsqkjdkndiazja
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsUIW0ACgkQj4D7WH0S
/k57tQgAhNBhx6cbU2UHNR2NnUsiQBFWdjlzfhJK6ssMyg02M/L26qOehWhOsTxB
QDHtAH1u5KBT+gziNyCTOaOlkw7OPVVGjkk0MjIVKYYXpGGPcz8HeWCBAAM1F30m
oDmeLcs41GhZWVQrw5XVZpUc486dh09I8yCCad++1rPr2a0fUgRKCPzL3Dmx+19j
H1MKPFXPoN3Iv4YjNslk6Y0glALJs+Q7XJEowrtDw3qXAI13cY5RPRW0O3/GTJig
4yR0TFACliQGDEnZ4iD/sYdlTsusANWciWTyTWtIdvRAnNRCXx/xwLWoSZoYECTd
2BC4NIr+QbzZmuHJ976ZUx5AQ52ULw==
=SsPp
-----END PGP SIGNATURE-----

--2vxsqkjdkndiazja--
