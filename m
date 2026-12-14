Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258782;
	b=1Xsm6mynAk6Bq40R+r+2rK+2QgLXrtyxCDu/iv45HUdCGng51k6kn85DUhzndVmAbrTW
	 S219mLHs3NkwuVRys7CpLGk/W9c+d7xvEBxteM5NbjZAZWft/OTfjqLSv2iAZ1k8QoqZt
	 T4YUrkictuO+xrSnLOcXJvk3gjny4xrJC1rfuGx/vn4m/3JDOKffdHK2vU1DWQ9tSckVp
	 1siLEFDkl4s4w90kvrPLYrK5URs8x7mC3vWSDgSAvAMJfVFH0z5QsQYBQhVuIFX98gEXY
	 ZeS8heVKkLq3yKRkBQF2V0CrjwMzaEDcD2iaWs1vjfwftQJOzBw9k3FI48Pm/B9vboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
	b=j+N17tB57KHyUm414gIhKRxRZcvhJih2xsdQMzQUz1FaR7kUfCa8k1oX9XW4y2GSNCbe
	 peeU9lQDRwKm9v/0in6p4fR+i01tAeu27GPF03ci4YLUh/sNhkUVyrp8WpaaByl6WvNOY
	 SEJodnJ+Zd9sOEF9r8GrW86owCDuwAUxEV+4VOjiCWKd9VAyRoImxLxkc+4YPRPLISLMZ
	 eZNAnW15SeX5MfgHjWc9EPUJiLL3VZ+CxcuBJfWm4+awqEY3kW/OWku8I0Rpxg1/Nym1O
	 ufazkDgojKs5ft1/utSH62yxH711CuBtBK1RFfYE9Q/INRthC1Dsic44hz6TP4OO14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+0P+hfX;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D4D606A329
	for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 14:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D4D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+0P+hfX
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so742647a12.0
        for <linux-m68k@lists.linux-m68k.org>; Mon, 14 Dec 2026 06:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258781; x=1797863581; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=f+0P+hfXSdBfTl8r5WoQpBBMb/+4JRvmYnwpMS43jYAyUuBCZwvPKDg0vF+7ikYaj1
         xu6tSB8tzUVZYa38TmBAcS9tbDgE43D2JUlEvZ7v5/1s63ZcrmGL6H1ikB9Sh/ROJrUl
         ovrSQsdEYm0W+pkqfykMaci1zrahkClWpab5reU7iHVJGVzsutj84P2umQSCDnWXdYgA
         igP22N1LB6Ebh9p78y4DO/cJRYpYiu6NdwEu8gbwoC1Y//SuH48AfABa7PPPrXXZwHCq
         bDkwvoFh9ggsS/fj6HXJGjBJXTGOg+f6PeMn4WAqqbRSHtUDxmukooxwXpqhXQDejB8f
         Ax5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258781; x=1797863581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJUBz1wsB1ISE7xZGR/TM8/TbT/W36j+7WrdNBq8ZDM=;
        b=eQ4PuZg8+abCliEgW70ZrqHRFeOhI0yJhR4toM3Zjh3zvWtFowbLZtvV7bdSCJDlq5
         EPjsjvjF71PVSC8rvjAQHISb4ERfQofg1ca5sNYEqYWiru1+ndAOueHrseCUD9QBILfA
         xJXGqA8eb04pkCCw2vfgq3eOlqgpKH//BhQPAY65L91viSCzOarBJoZSm1prGsQ4jXEJ
         /eYi7f5EdJnM/qiqEVMRvurI6i11fbHR7/gzmqQ6MG0oni8ygQxIalRbUqQRqnXL7mkV
         tW9wrR/KhNgc3S5kZN5niRK/P9ESVtmiRhM+tWzj0yvGiVveumFsGcWQZZdbk5MNpHaT
         YoWA==
X-Forwarded-Encrypted: i=1; AL+hErEvW8ZMg1pfQ/xwSFncu1KQwOwILPJg3MVrsy9WezKT+KAAl+MQQsd/iiEMZYwzf1QOV+X/U35787e7@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uF24ShRdI7L4+p2oMtCSREboBuVM8FpxBmCgnxKs1JCL3e4uw5F
	yzHMQGGLzvyhHRD5evXbW+j6uv5Xg14HXBmS2RL3B4xJ/n2lxIjsG929
X-Gm-Gg: AZFdTZfZiJEgw1+A0Fbmoj+UPDAYdn+2FK+wzOy6aXwmjggARZNE0X2mZQ7bQo5CAAC
	00fj6ufxsDkWgLVbpjxFcf5BGsykeso/vIkCuuwzDbnSWiYX8kCczLC8ouczCw1UcWQagQaMAMZ
	3NCIvqkMAfvKtCXqYNr0WmUM3DXLEVFSMIl8P/dvFHXGQtdIB5zE7uNG9bbmZ7ETyeZ//nTTxXc
	BClSSBGMVzyTO1dP/p+u3CDzO3UU1vPOp61WbW5KX+WKJZ1VSD+UIei/ioO0/BGftWLBDCWHBmW
	BV+CzNgX4bzL/9cpMUTqZhmtAkq8CUEpKJ1hoA463KsefXhUTHsT59rzaFKEKZFZn0gpQU9d142
	CS/Vr4UCTQQOPuH5yW8Enle6lWm5dHYENbH1CThvNuj7fTthTTONs5+PJNUuHnHOMzRj8ol4p8r
	SSmFxrW7aRxAS8M8Wl03WnAWWHtYii52AvlAEbDv9vVvP4Pv0htfHLdPMvNJdDArdrqRDr3e7ri
	fj76PwjBL3SfHqZCjo18MCFyaMXvpnEcha8GjIr9Y3JuCBppjM9WIp25S3GE8BlBZ93B4flSpoR
	7GAf6SejV5tuimuzCevEL1idEynGAdzMiA==
X-Received: by 2002:a17:90b:3c81:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b8e05dffc8mr4961110a91.11.1797258780862;
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm10744654a91.4.2026.12.14.06.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:33:00 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Mon, 14 Dec 2026 22:32:45 +0800
Message-Id: <20261214143245.246601-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026, Daniel Palmer wrote:
> I boot tested this on 68030/68040/68060 and it seems to work.
> It is a tiny bit slower (measured on 68060):
>
> Before:
>   [   66.040000] find_last_bit:               129455001 ns, 163993 iterations
>
> After:
>   [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

Thank you for testing on real hardware. The slowdown may come from
the one extra instruction in _find_last_bit() from the notes, if you
built with GCC 10 to 14.

> Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
> (040), Amiga 4000 (060)

Thanks,
Tzu-Ching
