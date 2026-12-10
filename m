Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898437;
	b=RaK+1w7ETtNL2PVXT040he/IFdEn90stgQKg3+Fomk91ludxoe9SsChmrhi3J+x+enwo
	 AOv+x4H+STo0T2ruu3Pjx4JFZJVHEAfWFD3L3XTxhl8bGJiCW0DQOVVttDhKyb6U3Z67x
	 UMAUdgE2b5RwD9KXBoD1od8VaRZkqyesbwIndv3ENO5zLUF2W3/cANoBLTPBCzo9AUUh/
	 Wfo6Ivd6T0fbyxBTVtqhFBq56WT0HPW3bumy0jx8MwSTa6cJNZoI+xobDKIkAoqeZWaOn
	 m5DpfShoznk8o/aum7G6sXDktTocCCRtNBzbi/2N654fJ9ZVR0vJcJ50ZL2V+mjPLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
	b=VletYF1HDJG6euJ4i8mOwnfjH8lixiPgvWPhDUQLJJ1DtbiFTiclq0T1+NRilBzPSLBw
	 0Ea/TPNpEv3pu5Hr2cMTvo7ujoxLS0Le7BB5/+72oRsXij5JrKx9R2CpskHMwByZ3OnHv
	 I+8sL3Askbs9/bOx9jgY5tEFSegA+nuv6LiE0aEBfNY0tioG20V5/gA/K0AGF9/kOHdf+
	 3+CB83IGl7NjoL8Hljzy/GnYwe+LcaNCf5nTa8dEC5DPksPSYJ6GxLeaxjtapMnXu/y5r
	 k4u1BrUbEFYoZ1o0NVJXT8EnZ46j4ZyFZcQL5MEm+23JV8a060qAUVyxuW8hyn4Mhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=imcchJ6l;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C60B606A31A
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 10:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C60B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=imcchJ6l
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1136561a91.0
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 02:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898436; x=1797503236; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
        b=imcchJ6lZHwAXNJ8HLzG/m47TpaBUbWweKTlsoQjtSTHKdw9KlT9/w5cjKDVtb+Jt0
         feUOXidpZkdR/Q15q/S1/5N7PMWKNR67H56aF3khNPh33Jhc3cQ2M4jk1GQ7nbwdpt31
         dKa80H6EPRdz7JPtLaEvwh39y4As+/mmQqiFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898436; x=1797503236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
        b=ed7yTtlwaZF8GxkRZ+FLweLglhdasPXofVDSnqPfcSiCwU8mhpg3xHUnhFttvPfFCA
         JUvWDv6HJUlbmVWJiXuoYXf0YcS0+X7+jta3ERuBc8g0qLOvGckl55nWlJiPXRrbOkyr
         B1kSSbi/jwvivsJKXrJeNcoSM+mpsXeyk0602S9LZz8BfV5kPTdI2JWqbEqZ/wYqwRX5
         sTWyrdNgym1jpxjBbl7F4U7sHWNI4NpjEWTTp2kzNqFkXfqpbiNsFlpR9wmjR/x0W5lw
         s4j1GKkimmoSGFqlTAQL3sdgCMABUMyAKrTY5dK4Usz2aWAdwGzFBcEFcQPRcWV2XpRr
         9iGw==
X-Forwarded-Encrypted: i=1; AL+hErFcOfE99VYDLG77sGmPu+c2fKNU5qEAN/80k3/EzH13TB6YsmGMm0LnNjMYKkq+wW6eIW2zjHC8uzLx@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEWtuWcytO2+GRBXm33P0mJl9wGGDHRIrHrtDOEiWTvXP9+zOT4
	knBO5gG4kMUTBEzAqyaGHFeDxAd0M10haHwOR2PjOIbKaBD3I/Cw+qbYtoLDfhXOZag=
X-Gm-Gg: AZFdTZfl2yPfFoxQUB0Cni7B58e3jHPI4zlunoSO9HJUDCesMYgKmBdFFX0qnHXcIF9
	20W6bLJE3kxmckY5fyJiY8MkDm1klbNApBYSjEl01+9eJ7bOSEda8vMQiQkaXAgjpmSsufZvcyt
	REON1Rs0WFwk8MvuIDrG+9zO0aIX0EBzuu7rrfVt/Y4aTgs/GhsW4AyhcHqeDNDw8GwbWVuVHqW
	ZGDObtT8j/4/6NY8eJc8CAB35CvNVyTLXu2dawVBKrm4NK60dzSPg0JEM3BvmPYtMaZq0PcOfQa
	3uwaUApQlX0OX0rxhLw0n7ExgQOhwlE3uWyiuYmpmiKgp6BvoJ2XgRNUjn318Alr+R8L1fboRo4
	YQV7h+BdrI24cgHiorXXo0l5D+l13Net7QhuQVBczU2pp5TSaX7AErs+z6ghoGvGjlLtwClhUyx
	RP/pQIw5b2keB1Bh8wsrWwL38OQ7WNvv37jwzGBZeiE8XU6ADLrCNo31jqekCVObDuJT5uV2pJ9
	0VTxRov5w+W7FHoa9Uya5vnHy2Zv/mEC7aKei4VbAzBfuok2IlyrIUxtC38HM01J/Y+o+H+dIi1
	zObs0rWcb1I8Oc/CKOb1cxj0Q6SwYBnSP2OmtPewYowjjLVtOCmFTbICjiQHZm6vLuyoKg==
X-Received: by 2002:a17:90b:2d84:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b86f310e12mr5638021a91.26.1796898436449;
        Thu, 10 Dec 2026 02:27:16 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:15 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v2 0/4] m68k: Add 060 PCR info to /proc/cpuinfo
Date: Thu, 10 Dec 2026 19:26:40 +0900
Message-ID: <20261210102644.3643649-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Apparently the rev6 060 can overclock to ~100MHz
but mine seems to only manage ~60MHz (I wonder if some part
of it that other OSes don't use doesn't actually like
overclocking...).

I started to wonder if I actually had a rev6 and noticed
you can't see this info from /proc/cpuinfo right now.

So I added it. The only messy part I think is the FPU
asm changes to stop m68060.h from breaking the build.

changelog:

v2: Address the style issues from Geert.

Daniel Palmer (4):
  m68k: Add and use wrapper for FPU inline asm
  m68k: Add and use defines for 68060 PCR register
  m68k: Add helpers to read and write the 68060's PCR
  m68k: show the 68060's PCR in /proc/cpuinfo

 arch/m68k/atari/config.c       |  7 ++--
 arch/m68k/include/asm/fpu.h    |  6 ++++
 arch/m68k/include/asm/m68060.h | 36 +++++++++++++++++++
 arch/m68k/kernel/head.S        |  3 +-
 arch/m68k/kernel/process.c     | 19 +++++-----
 arch/m68k/kernel/setup_mm.c    | 24 +++++++++----
 arch/m68k/kernel/signal.c      | 63 ++++++++--------------------------
 7 files changed, 88 insertions(+), 70 deletions(-)
 create mode 100644 arch/m68k/include/asm/m68060.h

-- 
2.55.0

