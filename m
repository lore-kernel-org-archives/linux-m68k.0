Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898439;
	b=LvkdpSryC0MMDqNvcaHg9WJ2kaA0NMp+u3dA6sdBzlWwrJWShTzFJ1l39K04gfU8oD7Y
	 fMWoBrfheRKP/lrfMb2ARqDaErWIWEtgnni9so8cYAjXUZg7jaLSQ4bW82OchXQI/jI9m
	 8K7YkqKp+xvAjCm1UJeHu6FifcHtE4scmYzqMSjBWMeo3w6cPA+inO35rkc6pk7+ove3I
	 QOUMw3vl7+BiU4+IpuJDER+KND+82rJnXFOMjriW6aWMqAIvTwGT/2O2EgkZiqvHWgJRv
	 9iaZqtQ/u7370TuF+c4mgEwikCEh6i8JH4tM4Ql8onh8pRJhUjUVJJ7cQgG5PQA/rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
	b=1vDaLLgRip5VpG5Wzm9e3m4gWq6eNyICeQb1YVoPvePbmqu0jHm6VI4p2ot6SdAGuUPY
	 /XjRWI1jdA11+1k9pcnamegQHYjhEIv9+1tm/hvURNWydksyTrtBf/QYN+tXc3aE+jWuO
	 V9y5Qo23oO2d+Bptd0yLzOKVeQsMh10VQLHvQeAXuW1/q5svac0kQHa5JOpg875BuyRIJ
	 YqZInzxBC33jcrifSXSBvjEdTpPM4gSOCn03dJDW18J+44BkVj3wMwsN3si5jpsrVY7rK
	 wo8GGg8sCAReVOnH/MdPlkycAlphjD1h05HL+Fp8ivKXVI2CaVm3JO3/CEdBY/BKz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=EIJ4xV52;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE9F606A323
	for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 10:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE9F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=EIJ4xV52
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so302591a91.3
        for <linux-m68k@lists.linux-m68k.org>; Thu, 10 Dec 2026 02:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898438; x=1797503238; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
        b=EIJ4xV52JsguleTD8STVJqzwTJlmgNaEDHHEDvT76EWv5XjDRvPsKmoZNhaOJ+1MHt
         IjXa/AYZGIq3mxA9YeIIiphCJ7NbnVX0Y7vWYXDgcJYBkruFEcNFbDL1pbmVT2RC+liK
         ecd/iyi/OJrD+Y+5JjrLfje95d8DKoDfahdgI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898438; x=1797503238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
        b=j2ckAtS6M8YNBhLusyuVqFOmvfzluOVj7D6oQb7t/SfXbTBJW/2BYNC9jX5JRlr3XB
         h79vzO+wRSw0boM0OiOU4ii+l3G+JdIZfVPqjnKIigUBMbSJyyzBZRT/Bi2Fr8n7ujrI
         +dQf8u2AthnXnB/w+Z6fnRFxc+x8jxahPMG4AmRSbfHFeQLzbWcejNZKHhbgtJfaIwEm
         emuCW5Bxd+uBSmfM2+g1+RRwJ05+zpLXqnbqgTNN3MYLMppqlHl6zNZ6aGCn1Yl9MchA
         bAto2T6KZCYJHTkKCI3xcn07SKM+8l/lpVDSIdV6nFFXHHfa6A6rRi3ZJ+c1evGPSGET
         PExQ==
X-Forwarded-Encrypted: i=1; AL+hErFh7iDEpj98MIQapaDnG9XXhDEK6i3hGBZ7TMK15msU4CLhXOL4vPQPY7Fz/tWfhdjeLr7ZCLjvUHSx@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uF8oh9bvz1TPZzZ6OodMfzTn1PY6/LfXD5byifJm9TaefeaHWij
	lZfYL4FcUqtGOrZKWPwaZ5u74Ida1RU3z9UKFSX1AO+05PtIcYJKwGHOCdun8FPIdzE=
X-Gm-Gg: AZFdTZd86piSrTOmDitYcI6spVDhS27zLSBV3q9ew2XAhO+cyrBOHJM/K8jqA6qLLGO
	njLIUpau+29cBsJZgNkvoH+yJQ+fkXAVLbxfI/X/sLz5ypt/588GfKuA9ZP6Ovi1vOBrXZR2Ylb
	vUAv2rcCXFFe2TlDQvp95J62tKhJ8pQm0red6fks413AtLp0AYEPITYcHxu1Y/Et58Dt7nqI5qU
	uxl7Viu5tx5IJKRxaQZgUAVrKq3RATAL05903t94UTyCNEmC6ft3J+TKjQtMaua1HgzEGfhzCvI
	+KNd9p9JqRp/OVg8pXkjBUkVUcmzc81PruqbmHdIw9JQM9gyBzN01abZRrDTnpfztMe4e4womNV
	d9WibxnK539F3Q2wTSvTkXRDhVJPEQG7jhELVR4RMJzR17bmzhTCwNBdr3r8XCYkUyoSaaZWYYc
	bhKP23vDGtm29fOrO/PyL+lZz6yNME9sDQFqCBccL+1YAJurphjrpn1NR9nu0BHv40485entZEH
	g3R/F+l1gENYB45zuhey/nsfgihbO/InE4Vq0idsJ4A/8tIk1YW7IoRRI8KIq8i95UgOWdaBxnD
	ICUqlBgsG6vKut81cy0z/pzKUx0HwIxkK99TuGU46CxNAPYHCJOgvKGZXGUH6ei9i1esr0LxG+8
	XkIq6zfJi82Oxt44=
X-Received: by 2002:a17:90b:4acc:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b86f4f95dfmr6295679a91.55.1796898438393;
        Thu, 10 Dec 2026 02:27:18 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:17 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 1/4] m68k: Add and use wrapper for FPU inline asm
Date: Thu, 10 Dec 2026 19:26:41 +0900
Message-ID: <20261210102644.3643649-2-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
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

The assembler will refuse to assemble instructions that aren't
supported on the current "chip". This includes the FPU instructions.

For inline asm blocks that need to use chip specific instructions
we manually set chip to the one needed to get the assembler to take
the instructions and since chip propagates to all of the following
inline asm blocks in the same source file we set it to generic "68k"
after the instructions.

The problem with this is that in a kernel built for only the 68040 or
68060 "68k" doesn't allow for the FPU instructions. Currently if the
above pattern happens earlier in the same file (maybe via an include)
chip will be set to 68k and FPU instructions will fail to assemble.

FPU instructions are a bit of pain because we also need to consider
coldfire. Coldfire doesn't want the same chip as classic m68k.

Add FPU_ASM() to wrap FPU instruction inline asm and do the right
chip dance for classic m68k and coldfire, and use it in signal.c
where the fsave/frestore were duplicated for coldfire.

Reviewed-by: Greg Ungerer <gerg@linux-m68k.org>
Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/include/asm/fpu.h |  6 ++++
 arch/m68k/kernel/process.c  | 19 ++++++-----
 arch/m68k/kernel/setup_mm.c |  2 +-
 arch/m68k/kernel/signal.c   | 63 +++++++++----------------------------
 4 files changed, 32 insertions(+), 58 deletions(-)

diff --git a/arch/m68k/include/asm/fpu.h b/arch/m68k/include/asm/fpu.h
index ab12be88d75f..5ff246444e67 100644
--- a/arch/m68k/include/asm/fpu.h
+++ b/arch/m68k/include/asm/fpu.h
@@ -21,4 +21,10 @@
 #define FPSTATESIZE (0)
 #endif
 
+#ifdef CONFIG_COLDFIRE
+#define FPU_ASM(insns)	insns
+#else
+#define FPU_ASM(insns)	".chip 68k/68881\n\t" insns "\n\t.chip 68k"
+#endif
+
 #endif /* __M68K_FPU_H */
diff --git a/arch/m68k/kernel/process.c b/arch/m68k/kernel/process.c
index f5a07a70e938..ef76d2aea12c 100644
--- a/arch/m68k/kernel/process.c
+++ b/arch/m68k/kernel/process.c
@@ -34,6 +34,7 @@
 #include <linux/uaccess.h>
 #include <linux/elfcore.h>
 
+#include <asm/fpu.h>
 #include <asm/traps.h>
 #include <asm/machdep.h>
 #include <asm/setup.h>
@@ -97,7 +98,7 @@ void flush_thread(void)
 #ifdef CONFIG_FPU
 	if (!FPU_IS_EMU) {
 		unsigned long zero = 0;
-		asm volatile("frestore %0": :"m" (zero));
+		asm volatile (FPU_ASM("frestore %0") : : "m" (zero));
 	}
 #endif
 }
@@ -182,7 +183,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 #ifdef CONFIG_FPU
 	if (!FPU_IS_EMU) {
 		/* Copy the current fpu state */
-		asm volatile ("fsave %0" : : "m" (p->thread.fpstate[0]) : "memory");
+		asm volatile (FPU_ASM("fsave %0")
+			      : : "m" (p->thread.fpstate[0]) : "memory");
 
 		if (!CPU_IS_060 ? p->thread.fpstate[0] : p->thread.fpstate[2]) {
 			if (CPU_IS_COLDFIRE) {
@@ -197,8 +199,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 						"m" (p->thread.fpcntl[2])
 					      : "memory");
 			} else {
-				asm volatile ("fmovemx %/fp0-%/fp7,%0\n\t"
-					      "fmoveml %/fpiar/%/fpcr/%/fpsr,%1"
+				asm volatile (FPU_ASM("fmovemx %/fp0-%/fp7,%0\n\t"
+						      "fmoveml %/fpiar/%/fpcr/%/fpsr,%1")
 					      :
 					      : "m" (p->thread.fp[0]),
 						"m" (p->thread.fpcntl[0])
@@ -207,7 +209,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 		}
 
 		/* Restore the state in case the fpu was busy */
-		asm volatile ("frestore %0" : : "m" (p->thread.fpstate[0]));
+		asm volatile (FPU_ASM("frestore %0")
+			      : : "m" (p->thread.fpstate[0]));
 	}
 #endif /* CONFIG_FPU */
 
@@ -235,7 +238,7 @@ int elf_core_copy_task_fpregs(struct task_struct *t, elf_fpregset_t *fpu)
 		char fpustate[216];
 
 		/* First dump the fpu context to avoid protocol violation.  */
-		asm volatile ("fsave %0" :: "m" (fpustate[0]) : "memory");
+		asm volatile (FPU_ASM("fsave %0") : : "m" (fpustate[0]) : "memory");
 		if (!CPU_IS_060 ? !fpustate[0] : !fpustate[2])
 			return 0;
 
@@ -251,11 +254,11 @@ int elf_core_copy_task_fpregs(struct task_struct *t, elf_fpregset_t *fpu)
 					"m" (fpu->fpregs[0])
 				      : "memory");
 		} else {
-			asm volatile ("fmovem %/fpiar/%/fpcr/%/fpsr,%0"
+			asm volatile (FPU_ASM("fmovem %/fpiar/%/fpcr/%/fpsr,%0")
 				      :
 				      : "m" (fpu->fpcntl[0])
 				      : "memory");
-			asm volatile ("fmovemx %/fp0-%/fp7,%0"
+			asm volatile (FPU_ASM("fmovemx %/fp0-%/fp7,%0")
 				      :
 				      : "m" (fpu->fpregs[0])
 				      : "memory");
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index c7e8de0d34bb..51b5881078cd 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -223,7 +223,7 @@ void __init setup_arch(char **cmdline_p)
 	/* clear the fpu if we have one */
 	if (m68k_fputype & (FPU_68881|FPU_68882|FPU_68040|FPU_68060|FPU_COLDFIRE)) {
 		volatile int zero = 0;
-		asm volatile ("frestore %0" : : "m" (zero));
+		asm volatile (FPU_ASM("frestore %0") : : "m" (zero));
 	}
 #endif
 
diff --git a/arch/m68k/kernel/signal.c b/arch/m68k/kernel/signal.c
index e628b859ef21..fa36d519de69 100644
--- a/arch/m68k/kernel/signal.c
+++ b/arch/m68k/kernel/signal.c
@@ -45,6 +45,7 @@
 #include <linux/extable.h>
 #include <linux/resume_user_mode.h>
 
+#include <asm/fpu.h>
 #include <asm/setup.h>
 #include <linux/uaccess.h>
 #include <asm/traps.h>
@@ -306,24 +307,15 @@ static inline int restore_fpu_state(struct sigcontext *sc)
 				    "m" (sc->sc_fpcntl[1]),
 				    "m" (sc->sc_fpcntl[2]));
 	    } else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fmovemx %0,%%fp0-%%fp1\n\t"
-				  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar\n\t"
-				  ".chip 68k"
+		__asm__ volatile (FPU_ASM("fmovemx %0,%%fp0-%%fp1\n\t"
+					  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar")
 				  : /* no outputs */
 				  : "m" (*sc->sc_fpregs),
 				    "m" (*sc->sc_fpcntl));
 	    }
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("frestore %0" : : "m" (*sc->sc_fpstate));
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "frestore %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*sc->sc_fpstate));
-	}
+	__asm__ volatile (FPU_ASM("frestore %0") : : "m" (*sc->sc_fpstate));
 	err = 0;
 
 out:
@@ -397,10 +389,8 @@ static inline int rt_restore_fpu_state(struct ucontext __user *uc)
 					    "m" (fpregs.f_fpcntl[1]),
 					    "m" (fpregs.f_fpcntl[2]));
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %0,%%fp0-%%fp7\n\t"
-					  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %0,%%fp0-%%fp7\n\t"
+						  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar")
 					  : /* no outputs */
 					  : "m" (*fpregs.f_fpregs),
 					    "m" (*fpregs.f_fpcntl));
@@ -411,14 +401,7 @@ static inline int rt_restore_fpu_state(struct ucontext __user *uc)
 			     context_size))
 		goto out;
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("frestore %0" : : "m" (*fpstate));
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "frestore %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*fpstate));
-	}
+	__asm__ volatile (FPU_ASM("frestore %0") : : "m" (*fpstate));
 	err = 0;
 
 out:
@@ -437,15 +420,8 @@ static inline void save_fpu_state(struct sigcontext *sc, struct pt_regs *regs)
 		return;
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("fsave %0"
-				  : : "m" (*sc->sc_fpstate) : "memory");
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fsave %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*sc->sc_fpstate) : "memory");
-	}
+	__asm__ volatile (FPU_ASM("fsave %0")
+			  : : "m" (*sc->sc_fpstate) : "memory");
 
 	if (CPU_IS_060 ? sc->sc_fpstate[2] : sc->sc_fpstate[0]) {
 		fpu_version = sc->sc_fpstate[0];
@@ -469,10 +445,8 @@ static inline void save_fpu_state(struct sigcontext *sc, struct pt_regs *regs)
 					  : /* no inputs */
 					  : "memory");
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %%fp0-%%fp1,%0\n\t"
-					  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %%fp0-%%fp1,%0\n\t"
+						  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1")
 					  : "=m" (*sc->sc_fpregs),
 					    "=m" (*sc->sc_fpcntl)
 					  : /* no inputs */
@@ -497,14 +471,7 @@ static inline int rt_save_fpu_state(struct ucontext __user *uc, struct pt_regs *
 		return err;
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("fsave %0" : : "m" (*fpstate) : "memory");
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fsave %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*fpstate) : "memory");
-	}
+	__asm__ volatile (FPU_ASM("fsave %0") : : "m" (*fpstate) : "memory");
 
 	err |= __put_user(*(long *)fpstate, (long __user *)&uc->uc_fpstate);
 	if (CPU_IS_060 ? fpstate[2] : fpstate[0]) {
@@ -531,10 +498,8 @@ static inline int rt_save_fpu_state(struct ucontext __user *uc, struct pt_regs *
 					  : /* no inputs */
 					  : "memory");
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %%fp0-%%fp7,%0\n\t"
-					  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %%fp0-%%fp7,%0\n\t"
+						  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1")
 					  : "=m" (*fpregs.f_fpregs),
 					    "=m" (*fpregs.f_fpcntl)
 					  : /* no inputs */
-- 
2.55.0

