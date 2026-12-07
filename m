Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679584;
	b=jvdDKTSmr84UAWqr7PCE3pdT7fLowimXywHsbm3Mf25X/ntJL1M1AE7CLww1qPVm9WJz
	 qcmSBq+k8Iit7yRqT4HV1skC3m6KDOpUQjKm/d0x2pJPAcf/k5Rxv5neYrZ0QRJ1bSkAc
	 eHNGfYUJQHOo6XRmqml7QI9KpYM3VAN/ZfKFGOHUFub6cwAfOb6H21fLE/7jR/G7dam8m
	 6OT1uqlFVqV71Nd/ajCPDtfvmpeYMJKjod9HMgNF0MMxvFZSmdNKXGoLAAmhwKJcrP7LE
	 xyfau3gyWS+ZHNZloZ4l6QDQiL15iedq5kgRNyS+kuqcfPC/TkHQNTFsG9uYj7wGVzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
	b=s8yliFVTmMl5GJQEV8LUS8EB+cyvEJ+LxVll5/2chriNuJxBJlEqXS1e8415Mw5AaTBr
	 II5l6Mwr3IMU0LI7kAt45j7a24wS6XChv9x+0kkzwruTbAs+gxWRjBVKl3FE5/YuUhvr4
	 t6fraBWump99XGP7npoIUXClckAlcm3fQCson4gRlPrgfi5JoKr7SRAQt94xtEH7E2EDP
	 zfcba2sYmLXj9o/c/sQF3vEZxhIQRwBku8GaOn9DpPiqZLQ5mPeYT7sPoCvFoDysPVPnf
	 vxTxbIJBDTGTLU4c9EPYnIB1ku7e9soGUk8O4vANbXJbvC5xU3cgTAosVpfvLqVwk0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElPgDRPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBFD606A335
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 21:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBFD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElPgDRPn
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so4005907a12.3
        for <linux-m68k@lists.linux-m68k.org>; Mon, 07 Dec 2026 13:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679582; cv=none;
        d=google.com; s=arc-20260327;
        b=brlqQS/vvGPJp3XeOkS9On5Dbc9n/d3O3m6nyQ6e3y8nJlQpgH/4ImPihkxUHooBAg
         43KvBCx2VjpmA/LMNdKpmbkgDWQjr/BgGZMRsjbfS76pZwz/hLO0UBf81AmGp4TURA92
         GaAy8lNfqcqFc4ynKluezZg1Pn7OG43FzHb5uUsGrl0Gyd37RUY3HFmF42J/dDwuQp0W
         WGe5ktqsWvLrVQJzAsglPO59A/tib3c+D3fBCJ+5U3d7mrPHk74syhSfUjey90+fw7eC
         z8cfP0Iwt1ZI+ZHFw2MCAOyjCSSum5zzLSIrLHutc8kSTFTr8vGPSX+D6Cbze2RMhmiq
         Uckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        fh=21jG9eK8nmLvNATsICLXh38jy0hZtUk9BvmW2MDiAoI=;
        b=iumRx7Zbr4IUqRSwAai24OuiAmV0FY3TfBlAnsNMQNljTXH0I8TgYe2hJrrFdALMVZ
         cM5PYtVd1ux9QjUDnF2xUS4BWThjS5HrpRgpIstfPu2V3cnqcgU2TMS43HGvGxr2Zmhm
         9WnLnpFFcepOGAa0uRk7YKzDfj6DaN3UK6M3wpA9rqYzz7fk/8J3siBxmw2f65jSxQz0
         Q/NdRT0PXC/+TuEbBQXE9CIWAVBBclPk79xd/VnLJjiYJqJJMezjIPAcjr6iqgNdJQCz
         OZBRlwFgIJxHOLMZpB4PzpJzoVjRsV/Yu7g0c1gCxojjoCy9B8T4fVZycgfLAt1Hbq5S
         0KHQ==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679582; x=1797284382; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=ElPgDRPnWYMlrtxKaxH29BmORLcv2EGfl0V6X7yYb3h/tiB7etZwDBYM9U+iMqmggE
         aMvGPbiFI7/jsb7/Ctf2cok+2S+d/fni7PAfgX96QIJZtd/wvACymtXdGHfHY/NQi0jv
         FiovtwmrOSDUHYI+p8aZfdjuNOdKb1uAMsMdAteQEEK2Sq4DmFyCeEI+jE/5mRzcNS9g
         7XEwrHHzrUlEIsX1gtR0USyf7sbU9KQJlR6VCeZxIdThiYuyFc0iqYvLPGlojYflerwG
         EvjGRJpW2RpS/Nn8xi2BWw1jROz46Bn7HEhXvQPEjVPxSgjYOtBo6+wGJeaDTnLyZe8l
         rSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679582; x=1797284382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=SWu7ZcHMw619LCksimieQ08VCRRm4mXh7kaJVWB2O54Gtbi/+NmeEYL5AiouZ2YVzq
         YqeWNYX7Itto4zm6B7sX3aNkPq/DmO0aKiR0de4qHFjpDmbK5K6gTaWmBWpQOsKfm7x3
         qw0iFs3MqZ3WEu8g1aFqLPzMfR66RCWKw7nGuOwlE7j2A5QukYxXfsiFs9oenI/RCFCc
         MGhpT7/wX2aiaUBN2eeLEFxJf0KqrlO6MJskP9yLKQlZUGCXncjXeSTbaunRCVxFaDWO
         5xdWxso9+Mdmv/LUOl5KBkHgMds8YlMoluMZKW9U8egl5hZze84/kMSMVHr9Lxrk7h/g
         uNTQ==
X-Forwarded-Encrypted: i=1; AL+hErHYLrhiJp8dgesQC1rpveeYYBREMA1hwy+ZGocCMGg0z6rpzr8JYtXm7Fck5g3ie1KZDKnwnDD6Y3yK@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uHxKQaXhXA6mfWyoQaLLlZiolH1djQi4We6mIybadv8/W2o/etU
	OXB1XZSeq+LjPEBL/xgncpne/s3IA4F0WeF9kCtpErbEglJWXDpdhpIgx+W5smC9T4WaNhOwqjG
	K4THqVtxtLWCaId7jRVQc5uu1q8tDjso=
X-Gm-Gg: AZFdTZcGC4Q0vc/1KwD7nSOo8jmiTZdqIDz+c67yXMWa88mlEDYBwpQ0mWtjQ9rBowK
	K9t9/U+eN1Bp9cNV1R021FBEs9l/IhRE9sWF6TwUTvHxlOosfkFC1RedtkgYQPitQgCCCoFm0bJ
	/4qeq8GwZb3znABP6kP4k0dunr2Bfmxn5tashlIJ8Eaqri+MttqXGL/Tl7E2aQ8WwqfInxj6uKy
	uy+8MU3Ukn3urvxrJtMkEwgRnpYsBMfGK5R3qBOVqk7LWew+aat8wgXqAByvlHAXib0iNFoVIKf
	y9+A3uoqcT4FPBMIiw2TlIBmjdJA4nsTKEuPXntHJRMWd6h1S+CrSp/lGM9YOWEaXimvWBKZQdJ
	DkwRdljqzU/wxKhmaiZLU7e9SiNlLJ0QEgjRA7UR8x+UnPEXt8KZ6TV0Lpz+Q+SZ4P28H4zcosm
	70M7aKnV8Ckafod+fzYTfSqQ8=
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr7327377a12.38.1796679582415; Mon, 07 Dec 2026
 13:39:42 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
In-Reply-To: <axaaB18hgF0mUc7t@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 22:39:30 +0100
X-Gm-Features: Aa3M54rbLoSU7_hRKNzdBXSJW-mVcKYepnlJ8qvXgoB1nXSAICGTdHZ0z44hM8M
Message-ID: <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd, Geert,

On Mon, Dec 7, 2026 at 12:35=E2=80=AFPM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> > On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > > The legacy UART I/O port addresses are hard-coded in many places,
> > > including architecture code and serial drivers.
> > >
> > > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and st=
art
> > > by using them in Alpha and m68k code.
> > >
> > > No functional change.
> > >
> > > Thorsten Blum (5):
> > >   asm-generic: serial: Define legacy UART I/O port addresses
> > >   alpha/serial: Use shared legacy UART I/O port constants
> > >   alpha: Use shared legacy UART I/O port constants
> > >   m68k/serial: Use shared legacy UART I/O port constants
> > >   m68k: q40: Use shared legacy UART I/O port constants
> >
> > I have looked at this a while ago and I think we should remove the
> > macro entirely.
>
> Hi Arnd, Geert, Magnus,
>
> I haven't caught up on all the details here yet, but removing
> SERIAL_PORT_DFNS should be independent of this series, afaict.
>
> Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
> for now, or keep the series as is and have Arnd's patch remove the
> macro? Any preferences?
>

If Arnd sends a v2 moving SERIAL_PORT_DFNS into the 8250 driver with
the fixes discussed here, I'd suggest dropping both Alpha patches
(2/5 and 3/5) from this series.

Arnd's patch removes the Alpha table that 2/5 updates. The Super I/O
cleanup in 3/5 is still useful, but as posted it needs a change in my
Alpha for-next for <asm/serial.h> to expose the new constants.

Leaving those two out lets the rest go through the serial tree
independently of Alpha. Once 1/5 is upstream, I can pick up the
Super I/O cleanup through the Alpha tree.

Regards,
Magnus


> Thanks,
> Thorsten
