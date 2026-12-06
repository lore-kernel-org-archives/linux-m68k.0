Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584051;
	b=ttBftrFFx4RcNJ1arWBrHmTXprSCNGt/kkf4v0Bl1Vut32VlzJy/e5jEzU1vRD7zETDa
	 WnhHLjFh+/W01JEp/aAR66Sb52/rWa9rwbGHq/CL/UgbA/1oCFcXvkFxcDn2E7jBo2Vtm
	 iwIdt224H9IS3NVlx16cXFBrVFOgc7X4NG/v316DgJEqZ+zt23SdIHV49eMLfjw1mOGxO
	 N0C2nfTspzn2P8KC7jEFLUl+W+lEOJJN1hozPHrV/dK443ab3NxACRAcS9bWfyZAGPRXx
	 ZkQdlTuvkgXizLpKps0zyY0PseylM8Wi3sK70u8SxzN7LrdrL7dzhtTmxjlvdWeraYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584051;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FUuGUJS6+Yv/Sxn+R3FY6QNKvs/gkfLfYeztIyho+HM=;
	b=BTJBH1oIlbuvF1hHcm/J2mQAu19AQIsQELI7cxc673IX6KWMvPWwbEqDTDsIkM5ZMTbW
	 lk43eM+XksqEuif3J5jW5HMpkOzukNKMpMF9YjHMsC3Uo326M4FLbQS8tz7PnULRBdL83
	 wBo6Xetqc/KpzF+z/kp/Wz5a/VkFHTQHwS5sCquknCL2HvRJhP1P/w2CcMVZ6J/mco/wi
	 JFgpzItqotjiiADUYEFifAE/IOyyoEehMcJPoRW1D7dO+9DYDKGEy2GPbE3TO0NynvpFZ
	 k5XWF3yfjSgaaHBrtGSLKAXnR4RCt3WfGuu0Zt7CqF86R4ARh3Bcx7VwSwz/mzktE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br3yBluC;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AAF606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun,  6 Dec 2026 19:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=br3yBluC
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8FEBB60100;
	Sun,  6 Dec 2026 19:07:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC331F0092B;
	Sun,  6 Dec 2026 19:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584049;
	bh=FUuGUJS6+Yv/Sxn+R3FY6QNKvs/gkfLfYeztIyho+HM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=br3yBluC7pyvgYrqy4xqi01EGITpLAxRs/9kpW/qr5j0m4dwBF8RnqRYQBAXKsa3q
	 fQHxOp56eEIN/ShaRCa+i5L4jLF4bdU+zz0uhnh6f6PH7x9jcCgcdYId+e3GSB80OB
	 besp4y01fCk7CJjBN/kHLN4XeCT8YKuMllCoMYu9X2FL9GSEUeqInyded2+V5gAs7d
	 +1cRzHArBawtdSiqweBtq9Va8GB8dhUxFwhp4xb1ZWk6Stg6/pSdSuvsF1TgcuaRDd
	 NW1Dz5GwN80gHT4lRsTSlhvWH65yfAD0/cy+uHaDrkv56ie2CqcBDcei+TROIQL/yB
	 M1xfpjh0uEQ7g==
Date: Sun, 6 Dec 2026 20:07:24 +0100
From: Thorsten Blum <blum@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
Message-ID: <axWybNdZNcgSnGhQ@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
 <751392ca-2bbb-47e1-bf1b-39ab91af851b@app.fastmail.com>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <751392ca-2bbb-47e1-bf1b-39ab91af851b@app.fastmail.com>

Hi Geert,

On Sun, Dec 06, 2026 at 05:14:04PM +0100, Geert Uytterhoeven wrote:

> Any specific reason you left out arch/x86/include/asm/serial.h?

No technical reason. I'm holding off on tip-maintained files for now.

Cheers,
Thorsten
