Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473447;
	b=gcjYlRmUl/bg1oTKVz9rnqW2j6Iw4l2EbKTlLPhnPrUMfipwdvWDzWV9RMOEt/XNrJRx
	 xxWS+8lBNjovKv/Hkteg7bHdpkK5Vc2Jg03IpPPVYW7wedSFuhG2Jhtc6kb3mAfiKI1Sd
	 7VoAsRwXnaORqiGxda3EjlryYD/nglLgXrpL+hhi9fEyAK3K2LurrmPg0aMcr1R98VD7t
	 NA5a2Vyr27zJGoxoUL4xjnw6x/208QvgaKUdBFI4oYINv7RChDs2gdh6rvGbJLDtCZ1kw
	 0/LAJVwG4h5/hlOjshBdz5dpTy0j7QZ9pE4Ea/4KemwdCA7dHfvWEPrSOmXQ6KoYrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473447;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ngMXCddus9LmDWtBsq+pgLPXq14mPsULCkOalC2Jo5Y=;
	b=IFWmDOTyuP3veiVPoViANv9m7aWwTkDOby2jZPYX2XVjx/oYezdN0Ej2OI/W9ojBaheJ
	 O21XunDgvMTCWhZ3vwPQ5CpH7OBJCcsgoqoZjwEyAvbx8nUHHnW9JxVd0BKAB6a0anpuH
	 vqZAm0UPIIHlBiMBQMKXP9sZyUUkhZcOqTueNXrO6UEB19dQ8DTz2NbBgoNomq83r55jr
	 ironxV6k6mJ+rW5oGtZJWJA75wCImu3Bxpr9iNKqw0Fc1fUrPd+HS1HbFZVfySQ8U6nUN
	 m/1zfttyrOSPjbgEUdrlMuB9PAtZfmCW79I5kcqs3KXNEXCDDeXyKM4G5CPORad+eLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.org;
	spf=pass smtp.mailfrom=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlfEutJl;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EA0606A334
	for <linux-m68k@lists.linux-m68k.org>; Sat,  5 Dec 2026 12:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EA0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlfEutJl
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E31560147;
	Sat,  5 Dec 2026 12:24:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D29F1F00A11;
	Sat,  5 Dec 2026 12:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473446;
	bh=ngMXCddus9LmDWtBsq+pgLPXq14mPsULCkOalC2Jo5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JlfEutJlfQ/JB7JzYRp6KS1xSUfZgF0t5Q/o6fgoD8r+2/KgNm6e/FKv07EDDND05
	 Tul2L4mmDC0P/mQYJ7Z+VwMLs7hkR24mNIAzL075E+cWPeQ2MeFcb5ZZKezFNSYm3r
	 TVNMgWEcTwZaawhQQtRU7H714AXfXchBkZ4Mbp0WfbWkfTc4LnCFhLLU03rzYdP5Al
	 WcL5Dpu1GT2nYOsWM/wUVPVwHozbwlYWDP4lbzmRg1skHoGVbp+Fom9ZmApdJP3IT+
	 4CXSB5P1ZXddEwR2cPf9TZYykJAmwjODwIxynqZg5cB5sGcJKpRXFUdEx3wtpA8+NK
	 M30mfYGiVr4Aw==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org
Subject: [PATCH 5/5] m68k: q40: Use shared legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:15 +0100
Message-ID: <20261205122309.104396-12-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205122309.104396-7-blum@kernel.org>
References: <20261205122309.104396-7-blum@kernel.org>
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=855; i=blum@kernel.org; h=from:subject; bh=w4+DE166q/e9DDV3br3XsXpZl6oalr+hxSbbUKceGvo=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkiTE6+rB8fGnCpNy5b6dKdHVp/ifGctGiosvwv626/Q y336jZ1lLIwiHExyIopsjyY9WOGb2lN5SaTiJ0wc1iZQIYwcHEKwET8chgZuqq8Xqm/L34ifd5+ 0ZUP4Urhh/WCmzLlE48v3CA5M8CzmeF/VnWPzUfTw3fO9EaecvLIbCrZ1yk1Z3uX/p5d8uIvfr9 nAgA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Replace the hard-coded port addresses with PORT_TTYS*.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/m68k/q40/config.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/m68k/q40/config.c b/arch/m68k/q40/config.c
index ed59a742baae..934f7a63d75e 100644
--- a/arch/m68k/q40/config.c
+++ b/arch/m68k/q40/config.c
@@ -24,6 +24,7 @@
 
 #include <asm/io.h>
 #include <asm/bootinfo.h>
+#include <asm/serial.h>
 #include <asm/setup.h>
 #include <asm/irq.h>
 #include <asm/traps.h>
@@ -124,9 +125,12 @@ static void q40_get_model(char *model)
 	sprintf(model, "Q40");
 }
 
-static unsigned int serports[] =
-{
-	0x3f8,0x2f8,0x3e8,0x2e8,0
+static unsigned int serports[] = {
+	PORT_TTYS0,
+	PORT_TTYS1,
+	PORT_TTYS2,
+	PORT_TTYS3,
+	0,
 };
 
 static void __init q40_disable_irqs(void)
