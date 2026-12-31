Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723067;
	b=tRTrkn8nPY6LuFZk1/TeHIFMpFw814+7xhcz++nT7xSJCvPanskQ9rtk8ojKFE95uNm5
	 MLRo0AVkF08xpEOTE+pC/pbumVa2VziE1bYnbh1+IktMY6UvmbRoIbeCkHc8CsWxxSO9x
	 fUnnoUHvrnoE904OVY1CpQxd4jLU4ogfiBJm8oSVgoEB2Y7f77wy1CLmvdS6wPUG3Cc3r
	 Y8q/k9SGkIlIVNXOGGURfVPUaxmtQkP7QXrogsdPKk+Qifu9UAmcI5jAhzONrtWeybIj5
	 n/KheQ+1R64ATOMdlQR3daW24htVcytpO92OAs/X5EMG6K1Hy36FreqZZlVgLlYQZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UewEJMI/WUwrcTm9ICyQdIGGTSWYl10jewNzmZvYI+c=;
	b=ieDeOASESQXexFctoyXJC+DfhVms65ZmDvGCAxJFpzz7aBVaRg7EBb1WeNslhWtMrePN
	 8I8lqGbQwz+xfmCPqpq90FAzKpA+bNLyWEyb5PswUXu49dGoXTWEjjeodBtvz5Lf6O+eI
	 LAaKtuAUIiF06jLvE9682qDq+TzKOQL2ncYWYFlUPqZB1aPECHLGuAZLgQau3w+3NbDjS
	 qC++V1w5r7ySxTk2wr5NqQxJS1lTs59OgOFNx7QFrz9K5Qbsr3VpbjMW7/lvhTS0S13xU
	 9xA9ndc7JFuKqVk80km8cFHIVbaiMO4pBomMr7ly1KAqk7KrDJqmKP23KZPG8QjhFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsTF29Lp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC511606A689
	for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 13:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC511606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsTF29Lp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so4123275e9.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 05:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723065; x=1799327865; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UewEJMI/WUwrcTm9ICyQdIGGTSWYl10jewNzmZvYI+c=;
        b=gsTF29Lp6oBGdGRBweRLsDhjNqkt3fcR7ORFTLUqojqAja1/Z3ToslmcjVRPlLtsZ/
         qHcuUCSdAvc2YzW3HHF0ttgAhOM7x/HIoOkm6/fRht2B9NRHQHULzMmCqs5J2zqGUIrc
         ktMGnmquEPH8orITBA5C2YR8WVbQVwwosuzE4CM/FOD+tb8+hExwREI6z5BexiaIux21
         rVNeTvAzv6nNYkKEy3m8tEjqHx2QtVZqxgVvR8MVZLfRLvbwoVkn6F+sDLmNqUQgm8g2
         HG1g7GlheCSkPWXn159SEsD8dIGFDUdSFvFL344TwVUmMq5SzSbELsswaAs/yaVgw5db
         sTBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723065; x=1799327865;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UewEJMI/WUwrcTm9ICyQdIGGTSWYl10jewNzmZvYI+c=;
        b=KoiomHzp8U7Cq76sIDQCSd91ppYsZE384JdDM9Gb71x0WaBK9Kz0YzV/ux179FHhfV
         FjwttQlUIfWpjC6MX52m9VktgSk+scji7NQb0JGWvi5J2zNs3pOThQoQR2FA53NVLC9U
         twcIkw5VZ35FDF+lGbm6VIy9kjGTDBU/8WWOHS3fVW+1liCfUOgDN6YRKAt6fT89QPpa
         ujPsiIGlDiuF4pvx2fbp+6kEWN5/2LcNI5hmy/+DJEp6idcLfLWWb5w3yXRMDLt36m8Y
         m5OsiXUaRWd11WLk0/fyAKmU8rLyYeOpXaRif3zF4emZnCNxw1A4WBP97sFOkOJUG0qh
         cjDA==
X-Forwarded-Encrypted: i=1; AL+hErGibTgOjbVe5pCqCNrBP9V5U2l7l0Cy29CvuwBTAGFYnw+LwJaG3D086RAic4YO4jw/j3YblUnLHTun@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGYAlGSyJovWqvCUz0hU1F4XfiuLMfVH7gPyVGuGGjwtx1Y7+qn
	59kfghG8SnPW4uXNSY9xkTGXqaBWtKWk9RdP99nilBesy9jmADuNKuG9
X-Gm-Gg: AZFdTZdFTWaMBL8Hs+9IzpLjs7gc+7HvcS55chWH+it9SBy/FOfA9y9rZGOQZkRR4wK
	kQ57bOMcGB8e0JSv8DHA+Od4D4lGaQo28kLckcaYlVmorp/AQJ1XBW6yVpbPQF+r229tr1ywU1A
	BwaYdlRFKhzX2CXOloE7BMfSLkMHDvGF9hY/23djtDLUQjQRJCPC4DtOouRuiD31nNmztp4UjDH
	jqN+SVwcWz/gDJ/aNVCfhOPXZ+Y0ZK1Rqwm26fvkAwhnMT1T5zGMa/YgYYSRWylqbWrsPmeYz3U
	RM5DUOy5z8il0rK5CWywAbcZd1NogOxDGGwW+LmVvZwkgUaD6IvrJvS9H6b57xDJy6ClhmnnSCm
	5hVe+qiBR1U0bBLswGsMXkVu2spWLbzeLp7hc3+TTs+cHWBH3aTyfZgkA6Zg4wBG3AGMlwub11v
	V4VpSjYt3buYk68/XmLm1FppGOF8wlUtWHTjtQrmLNhi/iaqNHLGU5Ydh2Kqq1Lx80okI/zKm3m
	BOqjCe5uWQ6rIqbCRv/Y1g9kzlTUcn/gn/xun8ruXtmdUGuoaIDvxAH/MobT2OCp9ib2ZAhksZd
	0flf+lzS89pKdcFCwne/Tr0Er+uZtRUw7/tNmZXVtC0aBSC8Q0QJNccP1jSvNQHFQslyChVI7O8
	N5nfQ9AH0VP4=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr468400655e9.10.1798723064892;
        Thu, 31 Dec 2026 05:17:44 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm463970915e9.0.2026.12.31.05.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:17:44 -0800 (PST)
Date: Thu, 31 Dec 2026 13:17:43 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: Daniel Palmer <daniel@0x0f.com>, sammy@sammy.net, geert@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <20261231131743.38d4fcc7@pumpkin>
In-Reply-To: <azZEydPxKz1vjJlT@gallifrey>
References: <20260924111851.3501100-1-daniel@0x0f.com>
	<azWiibkZHDtSAlSe@gallifrey>
	<20261231111407.075434c2@pumpkin>
	<azZEydPxKz1vjJlT@gallifrey>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 12:04:25 +0000
"Dr. David Alan Gilbert" <linux@treblig.org> wrote:

> > Trouble is it doesn't have a PSU, I blew it up trying to get NetBSD to netboot
> > a few years back.
> > The 'magic smoke' escaped from the main power FET (open circuit), the part
> > number didn't seem right for the UK's 240V (+10%) mains voltage.  
> 
> Mine was the older version with the voltage select; it took a while to
> get working after fighting the PSU; see https://www.treblig.org/refurb/sun3/

There was a voltage select on the case - it just wasn't connected inside.
I don't remember the psu looking like those you have.
I think it was just a single PCB.
I gave it to someone who said they might be able to fix it - but never
got it back.
But a modern PSU to generate 5v at 20A will fit in a matchbox.

David
