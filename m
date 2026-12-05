Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473428;
	b=15012b2Y+z8ul53yheOO2zqzb14pkujN47sSZpYfa1m5BNqmrX8QIBr+oGynG2v0ZWMl
	 vlwQGVCagExFo3Li1I64Gn1lbf5dU5TKcaHeQDW594+62eQi1N3KaXwFrucOwa8cnzyQC
	 mSZTQMtuecOfSgmiQCMPkeWlSMv2lSXqWhg2km2WdexOEAILZ8Mz4Uf1jzGrKd+Z/eOhk
	 LzHo4kxjnc7wYNpxrlKzYa/GcEAuivQt2FnrUZcqy3/Ea/l9XqVJThLpvjgvVCU2w8ol2
	 9+N3a52SyDOHoEopStKciT7VOksNK/JJNMJLe7ud3LQDXpXVTivo3woS6XwsiWmku8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473428;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=YvldDEwlqWyRyxRAZvFAOr26J2Sp3Q25vJ6yTKxakOs=;
	b=KgmfUoM0taIsgWUqGOOIj5phLP9TnaJu3rpMWbUElI6b5MxHKpvJrDWMpFS/bxqqOHfe
	 NY1QQ6e6kso8gUp4b7hyQRj774AG7ZyP+zxGFuD2s2yLNfNbvUvvc/cW+guU9Txgd61dQ
	 8zHOyckZrM/4x0TCB6gyOQn56BykBNnJo9NiZiabLxyqrxGs90+glLd36yMqWoB4xpdWP
	 qcBdXdQssAv9KtaRWA3ApS87h8C4cEdsSXxWtqSv1AmDymRM8kMVigeLMu65+SF62wea7
	 Dxt0Xr0k46SgxjP5YVwb+xEsSnY7Ots5D9IiZxImt28NaQ0COZMEbGy3IE4OSO56FYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyHo0B1z;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4378606A322
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 12:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4378606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyHo0B1z
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7A9160147;
	Sat,  5 Dec 2026 12:23:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5603F1F0092B;
	Sat,  5 Dec 2026 12:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473426;
	bh=YvldDEwlqWyRyxRAZvFAOr26J2Sp3Q25vJ6yTKxakOs=;
	h=From:To:Cc:Subject:Date;
	b=kyHo0B1zEfbGTf2vSx4XHJeJfd9vdT/vFYdCYMdkGuMOQEIktvd52cryjeElhSE7O
	 kgXVCdSbduOA+DahgiyRONL1oS0tUhi88sWwCWLUOKLnJDRZkxdT70VpCkS88/Lwzr
	 GhHOfw4UHk/KAGEZgRnTXBZVVEx7I9BnMNFFq+NsplA7GJ+A8/BxiU0Mj/EfAyiEvY
	 QlOCW5V50RCdey02RWN/4uMZgSfUb1y/LPCWs/5CoKXEEfDEzgEHF7cfyp79KZamux
	 LpK8CWA4mnd7ZEHZt9xC5Jd3tsOlzKQExWJr1HvaTC3ezT3wei2IVKuElV323cg5J0
	 8zhNLxG3oVg1w==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 0/5] serial: Share legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:10 +0100
Message-ID: <20261205122309.104396-7-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1034; i=blum@kernel.org; h=from:subject; bh=4NiNzTgAbh1ev7/+jug5erfKyvm/NsV2/4TZEkpdK0k=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsUAi2hO8QokqH0FwHfQgBzFHcXUysAx7ESsofLawr5p7D8S 4h1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsUAi0ACgkQXqtxINjMdS6SIQD8ChvB BHOYdF27agfRDJdHWAtr+MkXzXl9zGzWzxd/nmYA/RDyraSMAmmxyqBnXOYLtb0pX6mGKowb7vE 10eW/COYF
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The legacy UART I/O port addresses are hard-coded in many places,
including architecture code and serial drivers.

Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
by using them in Alpha and m68k code.

No functional change.

Thorsten Blum (5):
  asm-generic: serial: Define legacy UART I/O port addresses
  alpha/serial: Use shared legacy UART I/O port constants
  alpha: Use shared legacy UART I/O port constants
  m68k/serial: Use shared legacy UART I/O port constants
  m68k: q40: Use shared legacy UART I/O port constants

 arch/alpha/include/asm/serial.h | 12 ++++++------
 arch/alpha/kernel/smc37c669.c   |  5 +++--
 arch/alpha/kernel/smc37c93x.c   |  5 +++--
 arch/m68k/include/asm/serial.h  | 12 ++++++------
 arch/m68k/q40/config.c          | 10 +++++++---
 include/asm-generic/serial.h    |  6 ++++++
 6 files changed, 31 insertions(+), 19 deletions(-)


base-commit: 810cd143ca5511202e503b8ed6a963f680b47a05
prerequisite-patch-id: 9c149ece8f309f5bfb8631896d8563179b3c368c
