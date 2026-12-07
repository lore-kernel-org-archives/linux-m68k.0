Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672024;
	b=LeiY0+PRgyZMDpabnvy50wYvh1jvrQ1ZOhtwMsrdYdHomZCwrRrpivrDq1ShwCLP0XOj
	 lqjUPlV5sVOzvnrRXRnX+6KsTY8AfaUj3nLGfPz8D4cHY6FGS3svY6t5Lc2aLyK9p3G2m
	 EICymdDHYVTARzQdf84xvi9fdF2fCawDHLEDiyzrkwH+rFQ0ZDgYx+Msmchlf03gifW21
	 o0EVaABNwR12nW/7SeNfHs+Gz5uSMb12WLDPWp6ReY6Olc8lQfB4G+BrCOtxI32XXb1DW
	 qqZy56bAZsMHKRPZLztlpDmwBpmDPzAZqkXT/7bPvVHKXpLojwfjWbGN/r37wMzIByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
	b=giBtIFH7+mHfKQpF7mdxR9vsrAyUHOQdJq7io9jAlr9z+DA+S8miSK7v4IDIJsblW+tm
	 Q9GvcLetvCtXrzLvZm/MhjB7ZDQ2eYi+Zd6+XxDXqfMcONv1OxoCYDZh9b9TmlIPlkroT
	 L+yR9zWW/Iu3mt0NFo9SEO++fy2nc59oMkmaIV2iVl/84qm2cuFk3InL16W5LBZ6kCXKa
	 UDBFyJ7Yb6cWZz5MBKNUIKMY6o0Rsmyt74PtbxvVcklQwBeT/3Xy9gHtHQFaFqg6HgwIs
	 NU7++5owp0QSnRra4G+b45YezBCsRMjdo3F5mH7vH00PW/8DC66d2eRnC9UMFibTEZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sX9ts2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49BF606A31C
	for <linux-m68k@lists.linux-m68k.org>; Mon,  7 Dec 2026 19:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49BF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sX9ts2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so29166055e9.0
        for <linux-m68k@lists.linux-m68k.org>; Mon, 07 Dec 2026 11:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672022; x=1797276822; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
        b=K6sX9ts2VUpP1qeCpbKtNuVN+yA5vwz8Axfm2+wsIbjNFzcNXOXGs5IvgpwGRmFX//
         XvrAdN/0m3ztZszC/DdgjL/BnJBSEqO0ED0D3pBbARMy1A7tLwMeGGW0KagdX/BtoPEZ
         Um8elKO50HJxtx+KrWzwhZhk5kq3iW5TiMAlqA5tpPffM6HCzB8+i9zu4uYmyjJdPyEm
         /xT9+H1V8zut1pdjwEyBTxcyXr+H9k074xXcWs+QRTIUm4WGjkjGbKP0kJWdTOA6cX2v
         VeXAoNbFmlqmrhWX50y2Ee8L2ORCB5mP76ZKuFpOcWKtPDMWE7jvRN7H65rXT49wHfkW
         Cp0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672022; x=1797276822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
        b=WbluAopkQ4Fjn68xcH1yAMS93LF+ut5XBdeiOidyEhLmwjMylpXB8UWq2Om3G1FB9F
         pbXDVMX15itj5FAg5j/6txS9YZkQYVaAhhXDtC8OoY9mEgMjR/FWWUS+0pj7aO2m48o1
         OJzZyOOtuFGyfLOq28ZLZHIaEE7joWkkHqZK/BtipzjDxtekh71fiTXSDsrqoCAVDTud
         ZnF5hqc7YnwhaTQW9SWFdLlHO+TQRyqo/ugzPJtDtx/F9pkLeNeeIcypFkN43Os4J0hQ
         eYC7o42mw/VjOybhDJ4DP9Li1VzcEywk4W054I2iCjEFfKVbFY2kcmf/MHk7sZjszXE3
         B9Rw==
X-Forwarded-Encrypted: i=1; AL+hErE8cVU6CPCftWESF0j+lKPReSnIKycLt3htfOfRjxr7hETwSVLTfIwl5hjT1r2vkxugwetHTAMNumaP@lists.linux-m68k.org
X-Gm-Message-State: APuU4Z/PQ+mYLl1Pd3z8N58ECT7qsbYRN6gkYd4cDolci0iwfuTM5BOd
	SkR/KmwJyHfWLdsSycCE6WSINpBoUBVyreizEiwFWYA17g0XmUlBq57/
X-Gm-Gg: AZFdTZeg6YW0bYSpgpj88b4xHPzX0yldZM60gCmQmaqmqgMo1B+fPC8vxxMAXJOXwSj
	jNZy5QjA2OsUj0/0g2wFP9S/dfzzuaixquDfXYSIE+PV+TFlo86GKiUiiyERuBdk7mjqi61kdZy
	eV0Hn/2vpxVmXjvQdTYc1SNO8YfbQNw7DXjCdTYoQ0HbC4L//I3WejhJtjchqE5Lgt8rbOCA9kr
	u5bpnBzZchfYOmvA113cljIVFsmoM8ayq/zF2A+4mZb86VolkuLTuca8evmzPq4VgG5DdztRohC
	tBpplmIz4ev4CNFfcTGJ/mAniKSd0P3bmd/S2Ks7tfnA3hzcvX6tSJgZSzdXLUUia5tSHJ6Zri6
	iFHfgszDn4t6eQ3fdrCXS5xUAbYSNzlMeKEyNVFqva+TWw8my2xnfobrNQS6YbKpEoHXo4ZaoWF
	dv653h9lHYAo2qvici/OOoPuCULIwuA66q3+FF0txYct2T/sjLLMkXtu2/6Z3yaDzEfFkjimvXV
	dGwTusIKPvKTlslS/auoB836FTkdTC2LRbLN9rCJUgKR39MpTaeAuTgtivLLiBNJG3nyMtTw9SO
	wj4y9xJ/U6rQ9kd4FITAZUI0QrEl7ztzlS/DukbVLAm+Z5A9QY/wlNkQkY3r7EXlnjtr8n7dysI
	uA4g+VonWqkF5rkRJID7bXq2gjnxMPGmZfH2UDcY=
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr243875305e9.15.1796672022037;
        Mon, 07 Dec 2026 11:33:42 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1b1bsm11080655e9.1.2026.12.07.11.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:33:41 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Mon,  7 Dec 2026 19:33:40 +0000
Message-ID: <20261207193340.1754503-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207183029.02ba4658@pumpkin>
References: <20261207183029.02ba4658@pumpkin>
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

Hi Geert, David,

On Sun, 06 Dec 2026, Geert Uytterhoeven wrote:
> Taking longer than requested is fine; returning too early is much worse.
> Simplicity (and similarity to other architectures) is IMO more important.
[...]
> Avoiding 64-bit multiplication in short loops is definitely a good
> thing on m68k.

Thanks. Then v2 will be the udelay() fix only, and ndelay() stays as it
is, with its 32-bit multiply. I'll send it shortly.

One thing to be aware of: the current ndelay() rounds loops_per_jiffy
down to a multiple of 2048, so on slow machines it returns early. On
my 68030 (loops_per_jiffy 17792) it counts 1 loop per microsecond
rather than 1.78, so a long ndelay() runs 44% fewer loops than it
should; on Finn's LC040 it counts 10 rather than 10.78. I don't know of anything that calls a long
ndelay() on such machines, so I'll leave that for a separate patch if
it ever matters.

On Mon, 7 Dec 2026, David Laight wrote:
> Can you replace the:
> 	for (d = delay * scale; d > 0; d--);
> with:
> 	for (d = delay << const_1; d > 0; d -= const_2);
> which replaces the multiply by a shift?

The scale here is loops per second, which is only known once
calibrate_delay() has run, so const_2 would have to be worked out from
loops_per_jiffy with a divide after calibration and kept beside it.
The loop itself would be fine (on the 68030 subtracting a register
costs the same as the subq #1 it has now, so the calibration still
holds), but it adds state and an early-boot case for one inline
function, and Geert would rather keep this simple, so I'll leave it.

Graeme
