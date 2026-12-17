Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510978;
	b=amCV1sLII10pphz/Orir5s66Rc5k4m21nE71zfZE2AmxOPCSlGcTkyrPgU/d8r42D/KW
	 +AyN6yr/ZqxqCvwKiiNhEQjea5gRCWPwKozVeCFPVQfuo+98Mfi881ZeM3/63U3+JIXB5
	 uLkmPkk5zqVWd9FBN2g+RwF/KxiykT2tQcfWE0BPtOk/oJ4RdL9tDV3aGznDq4DvQdf8Z
	 UKc+JxjEwR9h26lbKdBsr/ItR3kk+Y117ycXX5YLoPB7gRlIM9M9zEr0bw/0fgsFiR+k7
	 jnIGOrQutAeTFP2jpQ53oYzZbF8y9olr32topmghUODs2OVp3TQ8MsLq0ycyNph18KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
	b=PYw2J6xNvL8BSq0oXw3EI8+ECbDQtv+gq0tLsNtUSxeIoBsVvuydNCNvbMnuK9XK0zLQ
	 wghvw/9Ax5/qHrwqdzf6rakCZ/xXdUIdkr4fo2B9UtdFYua/mHQSTyfi9id6Ve5vB+meo
	 A72k9Mmj+MvJ/GurOAB2/vbxHyx+QeoJgLocN+ayIiZr56pbuCI11/Qd3sErABzyPrHw8
	 5CzBlZvD8nhXXacW+15zucXXsSt3Vrmj1sTFW4K/ZKdR/o9Pht2i5I3FHBVzfkuY4PIGn
	 X+6uV+Ik69HMhcIQ2x9lpLz8GzqzEqJSRaEUu/TL1TLATvCPpXyvYklQZuwZY16ck5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4789606A323
	for <linux-m68k@vger.kernel.org>; Thu, 17 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4789606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5cd9b3131so566903c88.1
        for <linux-m68k@vger.kernel.org>; Thu, 17 Dec 2026 04:36:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510977; cv=none;
        d=google.com; s=arc-20260327;
        b=cRqJmKdxYyxP6kWKhvASeFa7mGZcDSRaRHjsokrVmfHehvrTnm7XzsX35kNmMjnVgt
         BMpAMgjiCfOObDAZwgaW8GsE1gi3xudnhQT/m6dUUVSnE7XPAnH6g2YwAmDTk4tidecI
         M2hqVqvnh3KyTqoduryS1C1avl6g3XrQEOBjFMIRxNP8ena187cUr/osBnrd8v71G7lx
         3Y/KqMjUpF45liSpS+OsxFTLjMj2LQq4ocPKs3IeTpIzM5xxQIDyuPWF7Fg0OyEvJjuv
         Y4IjzcWhUHdXnetYy3lRHbWWWI7MOfNFrUE7cnNuM7N77+0LCFCozWyvNobXtxRjupvb
         gKvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        fh=NFhdRqH+UWECEceP/pzN+3OZcNi2UmdOCmBLQUDoGkw=;
        b=SAlWT58N81znYRjBHTElq/f6du7aXCghE6ITEvg9JWQego9yZBx//p6abN35VrQEO5
         NgROOdauNswsH5OMBx+v97b15OOaNZjw9MM9vG1n9y6kZbnZNWiXTz+pPdH/QUFFsQcS
         L3ID4tRUFbUuAeqWKkpCSBWPxtDwurDdPhsfhduqDZ7rSmj9HnHXh5fJrwIN0UlByzNo
         TAevu5JHllp7ARpcKyCrrPFUc6J2oGEdqQ3gGwjIL+1r1OYkTCFBzjDeprDgy1SY6vS+
         OhawI0B21RmqHEaoBpNtpoVUF8xHGeMZDgGVQCfMHavH0cfGjdbBg8oc+yLYYkE4jC60
         d/EQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797510977; x=1798115777; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=tTvRct8G2EFU4R/NM64BhRbH37w5EvBxSLboxjcvMWdPtHDi+/b3wu9VYLnk88jB4R
         x38Na+dbaVh0VQoLn0tWWxfZK6ylwe1CpIjPSdSC5DSEW/2CVP1/tersprxbTfcxjWuf
         UoecS3DDwoZFvR2v1i+tCDgXOcNSj9jLDiI2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510977; x=1798115777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=z7llDjHiusMyCljuypA8PbH6lH+x7KoKhgEvlTAFewiXzX+inCi2VJYuujKeBXP4Dr
         SzihRKmKIFbkgLK3myB5j7Q/hvjCeSpvZdLJo7Ms2ODeHEoc/+irwblQ9BpANZ9ybUmI
         iQeVLvOpIzWSnX7IRSBCe7+mFKJKMzKn793UCiPhCtHVendpHB8P300ICu2Clgc3lN8N
         nHxzcJoRdAxRDToC7NHP6P25a+mMbI5tzpIvDfVtCkqo011BFABJY/EOnFfyLVCo9sv/
         PeZzJs3DBK03TpetsCt5h2O/2MVrCr5n/ur8c8mYIcWATkWmF18MSQb6zm6EsYliDU7q
         OLGg==
X-Forwarded-Encrypted: i=1; AL+hErGTdmG27eMTu2a320Q04za+Zc8bdKpjWumAonIRlBm8s5hJ5K5PPjoAQAezn46u7Y7xWD0w5HA8l5UV@vger.kernel.org
X-Gm-Message-State: AB4q+uH0eOn2veb8sScfAzudMK0ld4zrm8p2wj9f2n/k8zaDPvNjrXFE
	zoYulq24TWcPrP7pR1EvFBLpOuLo+mOrR+dW6dvT+sO9QO69g5XiPKGif3v530frvSVyZIhFr9M
	z9zHjsycLjcZ9dr6zyqvQgX+nUWNRh3ZkGAEyBJOLlg==
X-Gm-Gg: AZFdTZesATE4XAsLTv3kUCGnNGfRXWAdUScAwPyakWWWaaCiZiiVc1Y4j7OHK7EHU4t
	iuvTKxQ2Qpc0TC+z0AF+VutLbrXr0wu6HKRmxExastHsHjPrW0aGLQ2Kn9m5Tnq4WIoysb4GoDP
	/3veJI3hqVf5WsZCos09cmQU5uvAcpsjjDWcHhmHNCDWXxDPwPAwnVGNdWX4nY/rdBEDIUovrOk
	iAzhQTAHaUyeTMjxZ3XzVTM+I3jUlnEtQ1zVAPshOW++sczjLCbKuKmy1qplyB14iL5F1n+2a0S
	dCh7Nd8RALXykQD0uTd4q6GVkJdrgQbswDNFs5pHNWByZ9yDGdfH8kjpLhUaLzARkH8qrtXrBbQ
	kYxbUURr4kfwN1IPVdciH0e+5UaG5q6xx5KZcNFAJQuGGBugL5NCgoftGymc=
X-Received: by 2002:a05:701a:cc5e:10b0:1b2:6b17:28e6 with SMTP id
 a92af1059eb24-1bc09e4876dmr1456159c88.9.1797510976995; Thu, 17 Dec 2026
 04:36:16 -0800 (PST)
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122518.1587192-1-linux-dev@morknet.de>
In-Reply-To: <20261217122518.1587192-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 17 Dec 2026 21:36:05 +0900
X-Gm-Features: Aa3M54q-1VQw10YJ-2T3zKcNaZq45oVUcbRbCyGi2xWMA1hbHbW1aO0Gv3AIGDQ
Message-ID: <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
Subject: Re: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Thu, 17 Dec 2026 at 21:25, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> On Debian/Sid, systemd is the preferred init system.

Not strictly about the patch but is that usable? I gave up on debian
on these older machines because even just running apt update was
painful.
My amigas, sparc stations etc are all on buildroot.

Cheers,

Daniel
