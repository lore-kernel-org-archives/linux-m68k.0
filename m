Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551557;
	b=MWx8a7vMY5V047StcpPinuEO1rFbJQ6DgqIYdVOMuxWkoh4Qlvak8QtJg1KFgQF9n+3H
	 OL9W5TeOsMS8FOXM9jETo1UCKJaLIIEAZWU02g8FQFJWIoAFjXbHB2oKxEekcatnBDaxN
	 7TtiqZbqfpn9/aR72paZlbOOBeeiWTZ5bq4a197L5b7AdzpS0Da/1Dq7Gg/FLMZY8o6yx
	 EwBoEw5brsAb2AnZ/6p25y0KlU6z8uEtNrYFW8eBooWy6R2jnPpuadnRPRQ+mlGJxob5x
	 4iZ5Qpms2Zx8NzK2fEJ8ZhaKqP6J6hVCbJf8QJW/48O6kNCj2ng9eer19C87N5wWw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
	b=W6jXikiyhxCR254Dcg58lG1bATSGGURNxrciMkIq7ML0YLRu+9mBsvDR1/4I/0jrSzZN
	 i/doG/WqMwMPIikixG4xfe5uzo0Z9hGzdwDeGrzSk91rSJvtH8RlFrS/LzYA+3RRgDUoM
	 hBPI1KH44cGftpBqSsbZL9lo/VIYfoDVBjimKPoJhS0Ni3Vj3fGG+dx2e2D3YHX62mUgg
	 4tpNalOzPEHvDpLpdzAbhZLskg8xypJsSgJl9bXUbyPHhrG5/NdHnVxe90qCUipbA+4eI
	 oR3QZp0MMdI3Egj5M2Wx4umlKY1S4zRYj8uuLAlsrbDWGXggL3uIl8WnYtb2/bSa34A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f8cnEA1s;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BD7606A69B
	for <linux-m68k@lists.linux-m68k.org>; Tue, 29 Dec 2026 13:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BD7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f8cnEA1s
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so8230085eec.1
        for <linux-m68k@lists.linux-m68k.org>; Tue, 29 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551556; x=1799156356; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=f8cnEA1sO2zpgl0e+rpezr3lSlcO9gbTqMK9k8eADnGe7MImbBsqk6gOWFFmw97yxx
         WzFPi09r7afV/UUwvGqc5sqZnteVWJSBfc3NEpeqEzzdGbZtOWBNA0sICgxkqc4C+x9+
         UctEQGLk3ndmH1dJiMtj329Gxjg2jBcdSQ47gK3ajFrizaVFk1I0QUgxYz/Qo/MdWIte
         yp3PTNst9vsjy5L6/qf+lryhChp97SDGklhpxRMvFHoGi9fz+vU2J3qbuKVZoUG2BIe7
         i9TcoH+4Mpk9c2Q+uNiPjmmfKOU5R/HgSj2ieefGo5BPsuPimm4KMx3ha4adHpZfFOu+
         wmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551556; x=1799156356;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZD5s2AgXQs02CclDXU/VRUaOg1pD7SwaztGXmheBNo=;
        b=Q3xwNIe8xTo9E7yn0UWtC8Obo76xBD3lXEsGTFeYGTZqyGc4rlzi+lW02DfC3zu6lY
         A+jqXABF5YXMqUrG/ZPw6Omvzs036rPkyZ4A71FEdqYDF9o60zeQV2mNmS/5fI7bZQZ5
         zzKgv/ef5QAze/TaR+aTMptnTzKSzcyl4IfF1ecC+fcSDWEBc7jBVPq0uKl0TMnwd2SH
         3rZGtAy7Le+X6/BUQyi8rs984XuXdtcYj8D9j8Cod5OtpSF8UUHt9Bh8eubNYHcEQyjD
         JNmlozL4s7PlTvXq2yQxhhQB1jq0FY4ai7ktKS7h+KPTCsfgTxpNcisVKbZW9lLfBfu4
         W7Jg==
X-Forwarded-Encrypted: i=1; AL+hErEHl4T3Oon/6V76tXviBErTRP1HQ5SN1M+VbdW+7IRaeu1OqXTn3ARMlLO/g5c0TXEJ8fqYOozLcGo1@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uFviFFktl7bTXr5HEJQSS5BSZuXHO0p/ee8mur6nU2x6IYpKTfb
	vV/rXoUdwfNoqWju0EFcKX7k48kjMoX2B68a1zPtqx/zQlgXBliKbBh11aKlfwrTOfk=
X-Gm-Gg: AZFdTZfU3zclz25+x6iJk9BfAF2wNEPOp9TRBL9nB/vG9/Fq9kM0ID3t6e/mIDFao/k
	ls4XvaMko0az4e+IrCbXdlQmD3ADUq1Mdd4h56spr5nkaXlEqIZl4WPh381tRwrjgPNtOLaNUiF
	pjGYkcLsZUwepk1zpRmS8iYBBPAVXMCKcVCBeaXU70eTkcEe8dH8IC8AL+086GnCXLX/l/5ElMu
	YVlVyh1BR8vetMpPr9xS2kx++NUPA6/ma32v080tDbnVj8UOhL8hQAmTIWpEfR0f0l81DE+1WqA
	Xskea3XRuZLQFsU31mF6BiTpBOTgZA0m2nLXdPR36k0jSGGKiYaGPHf5pf8l1TvRkFr1u0M38Ee
	MP50Nu3djDG6LiOENodov6CfI1R0Ow9niPyzLRX7l7WwWp+VARol5c1BfZGVTtU0Q3V9EqxsnQG
	VDbH4QIgpmiaRFmdbpmK/+XzsuLyDQDjIH7DxK4vNKIk8320GYvTAxqgNkz5vDBqqvRnk7VQZwo
	xlFWTHerLKeZHlH0kNW+8g8St17mwOSMh3bHatS1lbiipxkZc+9H+rWL1uWjCc7r19r+XNDwIRz
	PsX/SWMWnumG5JafQcEURRrvumMBhPrUsGI0qQ7qjfIMhPBS9+iEs6hyIfwzTtP+Hu4wrru/sLM
	TwIcpOxQ7fBsFFmhgTyXFUst14Sz07WKQaXYQF4pz3sTeY2wVEMrICuaPGyP/Ssf0LJ+f5yeH
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr34948947eec.13.1798551556192;
        Tue, 29 Dec 2026 05:39:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm59060626eec.23.2026.12.29.05.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Daniel Palmer <daniel@0x0f.com>
Cc: hare@suse.de, linux-block@vger.kernel.org, 
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227130844.908512-1-daniel@0x0f.com>
References: <20261227130844.908512-1-daniel@0x0f.com>
Subject: Re: [PATCH] amiflop: Fix regression with multiple drives
Message-Id: <179855155560.250307.6918299372087142605.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:15 -0700
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 27 Dec 2026 22:08:44 +0900, Daniel Palmer wrote:
> Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
> broke having multiple floppy drives connected to an Amiga.
> 
> fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
> (first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
> the system.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] amiflop: Fix regression with multiple drives
      commit: 8a49385642f700e3337f55fc318a3d08319e4442

Best regards,
-- 
Jens Axboe



