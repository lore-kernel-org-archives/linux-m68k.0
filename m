Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847674;
	b=S5UdwlLQ0PanvNfbFBvx052/Mq2EpnPrOVMVF8Cp6PUgazNquJMF5JaZKxLPPLGGCECV
	 nKLqKr9WWUd/hOR2bjedcCuaUFqe+n1ZFUwnAJ/82SqYOJB5xQwhuY/g1/7eH4+SXou1J
	 6U9nQqAlUtrrT5IBCWKWWIjN9R4xnVTlt7xnb4uT3PMb3gNx8fxozA/M2XC5L31sTYUY3
	 QjLYCTjr5cv+jjURjLMRXnLQYqryFhLYjmr4kwo0KsIwDQIIegJGrB++Ugvv5Jk+4ocxc
	 dEFPgbiFf1PdPCHrjjT+u0vOaSi+iCNW4ZZxwre6sFhBVpezRXrdO6ysfgU83Li1fkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847674;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=4kunrp9fMKaPBFUfZk3Pxp2lh9viRjxmDkZjXgAv0Wc=;
	b=Iw0HZ4PUpB/U+j2cCFqFu06Kq3KpUDOhO9K4D7GZqrTqDHe1Eoz4TC1MPxRls8wMxpnH
	 o+XJGEFPq+eg50fIh0eJmYio+rlXlljrU7hA4VO8oP3UjwZ1ut5e8IXxtFYvO0+g/qtOT
	 1y1B1PqLBz+2I8MwHyTDjjERRuH1pYlqc58CSKzuOG0SqQsnnXWJ5ZNh7UpLZEiU7wIA5
	 rZ7Hceff0ipF/SUQyAI/q7Jy/stGAauxCXinboyTNFCGsMzWJLN9b+NdSXViKeJCy3FP+
	 hug7P7APn1rO8n7BReJazc6rn0vF+JyOCjhAq60MotJP/3/ab0/tTn/WOJsLXw3uJYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EB0606A332
	for <linux-m68k@lists.linux-m68k.org>; Mon, 21 Dec 2026 10:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EB0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S2;
	Mon, 21 Dec 2026 18:07:43 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch asm
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-m68k@vger.kernel.org
List-Id: <linux-m68k.vger.kernel.org>
List-Post: <mailto:linux-m68k@vger.kernel.org>
List-Help: <mailto:linux-m68k+help@vger.kernel.org>
List-Subscribe: <mailto:linux-m68k+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-m68k+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-m68k+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S2
X-Coremail-Antispam: 1UD129KBjvdXoW7GF18Gw4fJF48Jr1rCr1kuFg_yoWkuFc_Ca
	1xuw4Uur93Aay5Xw4UA3WS9ryjvwsavFnxWw17W3WfAF1vkr12yw4vqFn3Xr1j9F92yr45
	CFnYvrWrtrn8AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbs8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l
	c2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	XVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43
	ZEXa7IU5DsgUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Under CONFIG_RMW_INSNS, the CAS loops in arch_atomic_##op##_return() and
arch_atomic_fetch_##op() list "+m" (*v) but omit a "memory" clobber.
Because Linux's value-returning atomic RMW APIs act as full memory
barriers (including compiler ordering against unrelated memory accesses
observed from interrupt handlers), add "memory" to both clobber lists,
matching __arch_xchg() in arch/m68k/include/asm/cmpxchg.h.

Not build- or runtime-tested on m68k hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/m68k/include/asm/atomic.h b/arch/m68k/include/asm/atomic.h
--- a/arch/m68k/include/asm/atomic.h
+++ b/arch/m68k/include/asm/atomic.h
@@ -48,7 +48,8 @@
 			"	casl %2,%1,%0\n"			\
 			"	jne 1b"					\
 			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
-			: "di" (i), "2" (arch_atomic_read(v)));		\
+			: "di" (i), "2" (arch_atomic_read(v))		\
+			: "memory");					\
 	return t;							\
 }
 
@@ -63,7 +64,8 @@
 			"	casl %2,%1,%0\n"			\
 			"	jne 1b"					\
 			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
-			: "di" (i), "2" (arch_atomic_read(v)));		\
+			: "di" (i), "2" (arch_atomic_read(v))		\
+			: "memory");					\
 	return tmp;							\
 }
 

