Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798771780;
	b=KlJxWAGSfwMcNgwTciTH36cRqi1s8h88ee5awN9xbuA3hGbH4S6Xhoql+nXwmaR2zd0I
	 bfZfUE6XpQN1d2SavZf5396wJZRLAKpjJxbVZEPIutQSPp2gdCrvDllkoZ1X0C7pmA2LC
	 7TyNto6oBLiA5Zmi9R+oaxDKylXGnxMWyogLmusnzAA/yEPDRk5auOVRJDsAXvdDVveg7
	 Mu3G899x80GWAMyI79ubnuNQPlHk/RO6JcyWRxXZM/S5Zt2cdMQhhilywEnfRivJ07y+c
	 NcrCHcPJpV2SJ9xbOXN6nhYBvlDLPDNbUkFxIiIKgw5aU9Z57hyvGAQD0mo1P4kMNVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ffgsbCiwPX4vFh19EdzWuourccAdCfvdTx1elEvdxjQ=;
	b=IFs7eqfcwTHUxd1kM6EfjqEKz/N3DsggPLh8gTB+9KV20v9u9xb0TLoFuLnAd0WY1877
	 OqnxJb7So2v4EayhcuftIigN1zbJrsbyOHA+CJKVR2kWaCOPDGUNe15tcyclAq5J/UjOH
	 x60eJKKM+SY7oWq6eMIdVDNDOVPEC9/bCg4wqsIFXFCLFVPYMCZ8uj9EGiZneYSXMq0NN
	 QS6pGOdwMe4usBc0/QNtfrF8FbbSqPbXAmFYSfp2c4rwTCcBrxfvGyrRuM8SD0tHWfMS4
	 WotYpjP/gydod3BI7OkRvQn4tdwe5IgMM5CF8bJkyFqa65o0Erundi22/GyMP9BIM4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=sfHJBWzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9A3606A31F
	for <linux-m68k@lists.linux-m68k.org>; Fri,  1 Jan 2027 02:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=sfHJBWzz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1c00498b978so4939419c88.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 31 Dec 2026 18:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798771779; cv=none;
        d=google.com; s=arc-20260327;
        b=Xdj4rf6Qpi3PXdlXuuByycRnldMpZ+UgOAeTZ2bXGEELfqFY6HeiC0WADZ4v3+XrAP
         6lGFLofTIJrZOgeEErjG7yP54RqqdDxVVrIgyNrAvdlzG2kcivFVSm9nN/wJBrB/1qqu
         Im2+AIQD8GfwJNCoEqVuVGngkxsxmiU+k3fXWoGIm+Egz0oc8YvG+bedSec4qTvuaGKh
         s9jX4MpL4gCk9dZ4VaA+YLjG+ok2RlH59UPTKQMaHWlfqlRgBno4wds4gLpEy9AET9jW
         0L+ezGwB0vIWyfm9tGzg3foa+/8Oh+6muAXtBJqJGSpUA9FG9dlfaCRyEUoUrMVbVLfY
         J0TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ffgsbCiwPX4vFh19EdzWuourccAdCfvdTx1elEvdxjQ=;
        fh=tNJC5UUlJrcmRN0ILbjCIf39bETUB8C9dKRysPQzhtw=;
        b=Tg0vvthwoxSP0BYG2TWk5Lr7dVvM364zR3FkVftulvM18t0hzRdOYiEcrOvjr4qjyN
         JNeQmZs/hsZNpAmO2lrPtXz64mi5PHP6C+mEDzBhWkqX8mVHoI+hG8LqZSZ3hkXPZxb5
         SGXahni0p7jhNCls+da8MioJsyXQPiWK3KvNq2MWfskS0GTb4R+CAufwSkaSH1ztO/zc
         jValkMHbbUw7iVusi7VlENflrbESr+yQjEcmsK9D01M62wh4/pwlslVJEkjzSTS78x5S
         mXWZJDkARFwKLVvtePGLMNsmVKsNKv2LJiD5SiZg1gE/UIYvo0WX/+lS9L7WJD8rKtFB
         hC7w==;
        darn=lists.linux-m68k.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798771779; x=1799376579; darn=lists.linux-m68k.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffgsbCiwPX4vFh19EdzWuourccAdCfvdTx1elEvdxjQ=;
        b=sfHJBWzzVlVeBYxzz0k1k1q5xKOYspXQfBny1K1t3lBcsO61NnKEEpMNtsmnhtDlXq
         M03pY+IG1pTxCZRqGQL9lMkLQyKF5uM2SZ7Yw38wdXum3DYFb4mQiAMB2FoXRSKiYSRE
         PDglpVqjWqTRwxE+4cBkezF9/ArIZg0oMliLc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798771779; x=1799376579;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ffgsbCiwPX4vFh19EdzWuourccAdCfvdTx1elEvdxjQ=;
        b=gXr7/xkI+SsHQ+ZNwbKWaDX4d+Ns9vg5Wc86P56++1qLTM61H8MdOJDZAOXCYomV0I
         Ywoyiyas5aWvjwxSXelFD7marjTdxWucWbOoZ2MZVuJFVlbVN8XbHC4FTjeYUi6SVWXz
         hGuugRrpK0LEC0MdoABQSYRGrCY1Ibxa1eLxsN4YSxcPzQKnG5Vv3+H0QWn+txXvYluE
         rPyudOSiP6uwxEw41YIYuyLWGw+ZWsI91M3sK4PsUmahb65l14GF/SqKNJ+QuL7hWDFa
         8NOldLWeLqq9oxTBVOOvixMt0TuTb0+7p8WwbgVrds2JieNGefjcPvOGVzEd0i/GtYNM
         bp8A==
X-Forwarded-Encrypted: i=1; AL+hErFymWSUF3xy9fPTN4ZimaTgYaJy6s3lFp/186WwAG3cVWWEP5MvTx9EXV7INz+aglYLX6713N6lIhM6@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uGUkXH6n+ZgPbfsi0aDl0L4kj3HxzwHg8sYilbU+BAshdvXCAH8
	TE5XksoDHlRrJDY4GPQDVgqcswCS9Ml8I+AIb3jFz8TewbJE2Cov3FSOrxMPar9HbQlRmR48Haa
	OsYD0PRBjPhZsIV/fH/humUrbRx3pS0oIDZuFrIhDcw==
X-Gm-Gg: AZFdTZdYlcc4OkT5oEls2EhJGRTOBb8Px5FyEiUbBo4nV8iQTMfFgtPeTliAS0G+7Ae
	3irJQW2Pe156LYPKdyKsp/7dhG/IY5kwCEJMw4mjWc4hk3Lt22NfU5gp4my5WlKqgHTW7feB8k9
	toGLgImpelCmhABz6aIrX9vYkkQh1E7d7hz3lRPeNiok5xC8ZBpHj9Z0xk+/zdDfM2HlKQ+kner
	PUQeDkAo/yT5gxuL0zaaD8cDEREOiPN6czvFOv4bhR6ytehAFXKhb6arVnzY4n3jNzFzYwXIB2W
	zoeWF3r1MVkMvqPTVxyrD+q+1OHn/okSOC+i16I1a5pX1dBQuBEINYUqIh1Sx8irOG/hiiwZapd
	YD1W6bZMl9E5Q70OC0FD2dpaIM1KLtAk4APRhllq/8gZPHCep9KkwosY9G6TjVBVl1AeNHQT88y
	Oe7IYRcI1QlXgapD+z
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1c9bb0c0c2fmr29999175c88.10.1798771778751; Thu, 31 Dec 2026
 18:49:38 -0800 (PST)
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
 <azbxpNJun9jDHC28@gallifrey> <azcI7LMHanTFSuX9@gallifrey>
In-Reply-To: <azcI7LMHanTFSuX9@gallifrey>
From: Daniel Palmer <daniel@0x0f.com>
Date: Fri, 1 Jan 2027 11:49:27 +0900
X-Gm-Features: Aa3M54pDoUw994vU8L-IgfqRMHMTduLY38Xs-bGyhx158uH9lCAKCDViouoHtaE
Message-ID: <CAFr9PX=QTNS949XS8U5rVJMhjjrbwvHdWzuM-7u8mom8io1E-g@mail.gmail.com>
Subject: Re: [PATCH 0/2] Make sun3 work again.
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: David Laight <david.laight.linux@gmail.com>, sammy@sammy.net, geert@linux-m68k.org, 
	linux-m68k@lists.linux-m68k.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Fri, 1 Jan 2027 at 11:01, Dr. David Alan Gilbert <linux@treblig.org> wrote:
> I guess it's time to start building some userland stuff (anyone know
> of a distro that builds lower?)

My robotic friend is working out what patches buildroot needs to
create something you can use.
I'll share a branch and a tarball if/when it completes.

Thanks,

Daniel
