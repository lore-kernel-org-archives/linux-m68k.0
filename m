Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029361;
	b=f0knErOlvLgmgot8oOMzI2Qu3H3Tfm4tAYYiQ8tpKZ2iAlHhbIoYS+jx1yfnQPQE+CuI
	 RD2zdpXYnSvBv9UheTBonRGFrhZGrB+A28r6y1FPRQLHvr94POxvZwOK8T12jw2T1av00
	 PjGc4tm0YdV6RT9YDGRXcKh0q+TKmi5JeQutLiKHKDUdTR8dgFNd6j0fvrMqq4warxGqp
	 KT4vqChqBln74K+kZF3XYBRt2B9uuANJHmlg2y8ep7DGe2H0Yf3RS/f09PZc7r/KzU5pi
	 0Lmclwx6XCi0aFk8IeOf/M5qoO5bSTDRudXQieMS1IDRmj88WgpE+hc1sx4UzT9q0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029361;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-Original-Sender:X-Originating-IP:X-ZEDAT-Hint;
	bh=cl41LwcpOZEoP5aI0Hu6QZcOmPYDyMkAhDYRe1TtgaY=;
	b=3Qaivqs6Pi7YVwrHoUtL2xNuDKfUhJyDeupgZTifO+3D3TSRgADiK72v3alQNOSfAYaq
	 JEyzcTnInHU0ZHpToajrPGZXFAcF/tOAhloEmRtH6Cq4rr2ciqXicTkFO7celUoIdA4VE
	 gKdJlrgij8gHujVOheojAudZBzjmwv3OzU3I5Dv07+D23y45Hv+R4fBRkwhhZxGfxGYh2
	 FqqsM/My2JXGwkxVersCATQxAj5ccZBVtJbwhOBS/EAyzOWyV7rjVISQeIBxkYJ7KGXVg
	 5o3WXKOvwZLJLdqiNl3paWdjw7g3g7WP48cAc0RQNOPC6+YmMoXtGUvcV6q1fGhFxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=physik.fu-berlin.de;
	spf=pass smtp.mailfrom=zedat.fu-berlin.de;
	dkim=pass header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=peJpeURK;
	arc=none smtp.remote-ip=130.133.4.66
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01D2606A320
	for <linux-m68k@vger.kernel.org>; Mon, 30 Nov 2026 09:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=peJpeURK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Cc:To:From:Subject:Message-ID:From:Reply-To:Subject:Date:
	Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=cl41LwcpOZEoP5aI0Hu6QZcOmPYDyMkAhDYRe1TtgaY=; t=1796029360; x=1796634160; 
	b=peJpeURKRih0RjqsHW+oT1Lls2S7P5Wdf6jFvsgOXnuP1AaShWSVJkllbOMHBdxIUfERluqS5lj
	jK9rVXEDxmbh3uCndtJiGvneoWhHcdmqrvo7zbfibUilYbPs23GcPJDgkF4tw2O7zW9EbQq9QgG+B
	/LltugyB65NZJLCAyhy+ae5xcW/AD3lTMa51SYdUrbMUvxyfC7q80RN+wgh53ZDQa42E4Quf0zSGj
	IAapjpoekOIxzdD5WEdvZG6lGI6azAJSblPMBozdO69a5h8ua/Ih6AipUwcmINSzRjGF5uAWRxF1H
	q+89a+le57Brv2/AHVFx2GtfZKcWxExG7Qsw==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xXxHL-00000002hua-2Avn; Mon, 30 Nov 2026 10:02:31 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xXxHL-00000003vVR-1Dxq; Mon, 30 Nov 2026 10:02:31 +0100
Message-ID: <a5bdf3c4028c57da8bce4cd3312f5e9e0a51227c.camel@physik.fu-berlin.de>
Subject: Kernel 7.3.6 fails to build from source on m68k
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k <linux-m68k@vger.kernel.org>, debian-68k
	 <debian-68k@lists.debian.org>
Date: Mon, 30 Nov 2026 10:02:30 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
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

Hi Geert,

kernel 7.3.6 no longer builds on m68k [1]:

# CC      kernel/ucount.o
   m68k-linux-gnu-gcc-16 -Wp,-MMD,kernel/.ucount.o.d -nostdinc -I/build/rep=
roducible-path/linux-7.3.6/arch/m68k/include -I./arch/m68k/include/generate=
d -I/build/reproducible-path/linux-7.3.6/include -
I./include -I/build/reproducible-path/linux-7.3.6/arch/m68k/include/uapi -I=
./arch/m68k/include/generated/uapi -I/build/reproducible-path/linux-7.3.6/i=
nclude/uapi -I./include/generated/uapi -include
/build/reproducible-path/linux-7.3.6/include/linux/compiler-version.h -incl=
ude /build/reproducible-path/linux-7.3.6/include/linux/kconfig.h -include /=
build/reproducible-path/linux-
7.3.6/include/linux/compiler_types.h -D__KERNEL__ -fmacro-prefix-map=3D/bui=
ld/reproducible-path/linux-7.3.6/=3D -fshort-wchar -funsigned-char -fno-com=
mon -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-
extensions -pipe -ffreestanding -ffixed-a2 -fno-delete-null-pointer-checks =
-Os -fno-allow-store-data-races -fno-stack-protector -fomit-frame-pointer -=
ftrivial-auto-var-init=3Dzero -fzero-init-padding-
bits=3Dall -fno-stack-clash-protection -fdiagnostics-show-context=3D2 -fstr=
ict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-check -fconserve-stack =
-fno-builtin-wcslen -Wall -Wextra -Wundef -
Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dret=
urn-type -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -W=
no-frame-address -Wno-address-of-packed-member -Wmissing-
declarations -Wmissing-prototypes -Wframe-larger-than=3D1280 -Wno-main -Wno=
-type-limits -Wno-dangling-pointer -Wvla-larger-than=3D1 -Wno-pointer-sign =
-Wcast-function-type -Wno-unterminated-string-
initialization -Wno-array-bounds -Wno-stringop-overflow -Wno-alloc-size-lar=
ger-than -Wimplicit-fallthrough=3D5 -Werror=3Ddate-time -Werror=3Dincompati=
ble-pointer-types -Werror=3Ddesignated-init -Wenum-
conversion -Wunused -Wno-unused-but-set-variable -Wno-unused-const-variable=
 -Wno-packed-not-aligned -Wno-format-overflow -Wno-format-truncation -Wno-s=
tringop-truncation -Wno-override-init -Wno-
missing-field-initializers -Wno-shift-negative-value -Wno-maybe-uninitializ=
ed -Wno-sign-compare -Wno-unused-parameter -g -fdebug-prefix-map=3D/build/r=
eproducible-path/linux-7.3.6/=3D -
I/build/reproducible-path/linux-7.3.6/kernel -Ikernel    -DKBUILD_MODFILE=
=3D'"kernel/ucount"' -DKBUILD_BASENAME=3D'"ucount"' -DKBUILD_MODNAME=3D'"uc=
ount"' -D__KBUILD_MODNAME=3Ducount -c -o kernel/ucount.o
/build/reproducible-path/linux-7.3.6/kernel/ucount.c =20
In file included from /build/reproducible-path/linux-7.3.6/include/linux/ma=
th64.h:8,
                 from /build/reproducible-path/linux-7.3.6/include/linux/ti=
me.h:6,
                 from /build/reproducible-path/linux-7.3.6/include/linux/st=
at.h:19,
                 from /build/reproducible-path/linux-7.3.6/kernel/ucount.c:=
3:
/build/reproducible-path/linux-7.3.6/include/vdso/math64.h: In function =E2=
=80=98__iter_div64_u64_rem=E2=80=99:
/build/reproducible-path/linux-7.3.6/include/vdso/math64.h:33:17: error: im=
plicit declaration of function =E2=80=98OPTIMIZER_HIDE_VAR=E2=80=99 [-Wimpl=
icit-function-declaration]
   33 |                 OPTIMIZER_HIDE_VAR(dividend);
      |                 ^~~~~~~~~~~~~~~~~~

I assume it's the result of a bodged backport.

Adrian

> [1] https://buildd.debian.org/status/fetch.php?pkg=3Dlinux&arch=3Dm68k&ve=
r=3D7.3.6-1&stamp=3D1795562759&raw=3D0

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
