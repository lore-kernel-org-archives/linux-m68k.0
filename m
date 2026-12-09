Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809740;
	b=Bk+KIQ9AmU1FVvmx4HMKNydTya2os/QCDBwK5GMIThX1AxwJGs80qGESCmnmHIWF0s+c
	 xosoC3p3QpvaV+c0oAkA8aibcuJKb5Z5oAR2l+3XkQUaklwqS9Ht1BHMDmvxXVeUI8g65
	 8BzM7qW7uUl2ttdoS0bqINjn1HgCWnEWKR+vr2ZePo8WZJ5O2KGxf4FLqS8oTXBrz9oui
	 CnyAGMQLmCFxz2ObPfGs4BLTW4HCKgIfTafyQXHsHls9ZsiBdJHFNtTicqpgIGUPeL+hv
	 fuYRlOKxUd9LyqISJ1BT3rvciDFN/t73yV2d2h46/2Op+QzzrPj3b1Qess+pIitTxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
	b=CGRfmySuT5gOjNSXlJbX134FRdOmAzgND8fv7h4cJDtmwFGsJtpB2Ra5Upy4+RbQ38+N
	 7CAymgVIB4zY1TYWusBdG+d/NkGMksjiSgHIojGhjiOGXF+p1zhP5LY3PldwBYNBw4vT+
	 oht4X7QWCwD4akA40UCOiOC2JBToa3FrSEAwv9rjPsDuABAXDVbMdjkEgam2BVw1kX2vy
	 yNKXdNhfPgCsQ19m2bTl7Y1AUufXXpWQYCQe6NgHSd8xiRdDxXkUPayalJ0SLSmfWu/ep
	 C2qbaiV2XhzIY/IBMcWUhDoXJE7oZMtCfoT1iHSqL4FlDpCdNp70PKZX0ch/KbOhrxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=b3BvPwjy;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BE4606A33F
	for <linux-m68k@lists.linux-m68k.org>; Wed,  9 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BE4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=b3BvPwjy
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05bc71e01so3813095ad.0
        for <linux-m68k@lists.linux-m68k.org>; Wed, 09 Dec 2026 01:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796809739; x=1797414539; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
        b=b3BvPwjyTEmRKmPGxgsQolhFf24Y0HiZloWdiXkoYeRhEea9QQnK+U/LvuRXHl8f5m
         Jec1uMs2+f2Bb8j77KIC3K0tSyOEn8XUV6GelZtTuacveihQMbIkkzdOGBHkQvcsm2ge
         1YNXumxBFKH7QPdOhK4a4ZHbCLW5C/oShuMig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809739; x=1797414539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dft81epUkoqPtz0JMc0Nukl3psvftosSWVDNSEUdj/g=;
        b=Yqn7sqO1JxERGQLfyo3GPnMohGfL7v4JqyvT1i5BKfDyWVxalLvjVi7le3cvYvvU/T
         ZdqGjZdoDx6K60tZx4wLsycRsJ/r9QWd5mmVU2AYdrliLfIdkpOBuIG/p1cH1SmB+8FV
         8mjzR9hVMo3ytWUjuW3k9CFrv7nDxF6J8K03Co1KcEroRkZMcJdUqFeMOYXZo4vADZ32
         nCEalklizIVK7INlgBAKgSWzRd4VxUtAzepB/MLQe7yG2riFai6RPn3CCX8Z63E2gaSm
         ytzFXxHzacf2EE+gnxU57NernnR8ZxMuz2FXww8seVU+8L3ITaG6cOMuV0zx6eqXSqBZ
         q6sw==
X-Forwarded-Encrypted: i=1; AL+hErFTaJEUFKqHa6GmR6cG8zbiIpsrJqOBza22V0Hor7YUzyxNLwZ6CJADVc1rZxppHpRbZmxR+X6zvFfs@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uH7PFiPUgwaMu+bWqtdjCOopbNzglOqDIJcjSXJMKH2rNxXj22I
	8+OVZBAWToNCniH95GVbuNVuhymsYv7WmGsvHBxyVOc9TMvJQ2GqNmcbcEZcFXlftxc=
X-Gm-Gg: AZFdTZc3jJsV1z/wt5Id2MGsA8Szli6NK91PzCnLDAX4J5V7czrU1GASMNgnrn7dYzV
	gTtokvw534ZFdEHoYkEsgefk4PGp8glfCiYtMJqFPThosJ03tSmBpINply9xLke8ottJ+rWFSPi
	MoGYZJGsDhsaN+vuCT5tqM7H2+ktw+SSHokhDBO1SzzODS2TMWCXuzbkdSdr4JGcXIBYV91tieG
	7p584WfMfsNPN6A15h2h4KJmKlcTkUK+io6+EbGX7EAZvQS53IEmtLxHRZVzgt5HEUwidG17Xfb
	oN6XETabUmcK0QlSwaAVu06/BiblMx2MDjrIe0nFbhN0nZipsQq0HURvaeQ6KB73CoHqZb4UOqV
	Vtv8iuhU6pZ0znOQy2Yh9XDDc/MTS22+bn2JDFrWmq2kcou1cmBoXl98G1M7xrHgqX1qr1Aj+LU
	s/AuRPujlQAY2AM5meukm4tKUuM54q21jtm/n2DI0/Oi5NTLrNSBvWukxPgKnYGlYNLY4SJ8BqA
	Et8bAwjip9VqNn17dUEqZphzthgWqVVjcTKNwWCAeHD7b/HplrWuE5+jcL5zDLsZBWAw6cdoUun
	yp7Hn6VzHFZe1ewoTvJ0BiXrlVPf9AbdyHzWehXGh0XMjDOK9HBACLx8Xf/gPD2OFPZcZQ==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr22414045ad.35.1796809739163;
        Wed, 09 Dec 2026 01:48:59 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm12630985ad.73.2026.12.09.01.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: visitorckw@gmail.com,
	schmitzmic@gmail.com
Cc: geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in syscall_get_arguments()
Date: Wed,  9 Dec 2026 18:48:48 +0900
Message-ID: <20261209094848.3559699-1-daniel@0x0f.com>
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

syscall_get_arguments() is meant to return the six arguments of the
system call, the first in args[0].  The m68k version puts the syscall
number (orig_d0) in args[0] and the first five arguments in args[1..5],
so a seccomp filter sees every argument one slot late and never sees the
sixth: a filter checking seccomp_data.args[0] gets the syscall number.

This turned up while testing the m68k BPF JIT: a seccomp filter
matching kill()'s pid in seccomp_data.args[0] never matched, and the
pid was in args[1].  A filter that requires all six arguments to hold
known values fails without this change and passes with it on an
MVME147 (68030), an A4000 (68060) and QEMU's virt machine.

The arguments are in d1-d5 and a0, which follow each other in pt_regs,
so copy all six. syscall_set_arguments() has the same layout in
reverse; nothing calls it on m68k yet (PTRACE_SET_SYSCALL_INFO needs
HAVE_ARCH_TRACEHOOK), but fix it to match.

Fixes: 6baaade15594 ("m68k: Add kernel seccomp support")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

** The commit message and patch are 100% LLM generated **

My setup was testing Kuan-Wei's m68k BPF JIT on all of the
m68k machines it has access to and found this.

I sort of understand what its saying but then I'm not sure
how it was working up until now?

Kuan-Wei & Michael, does this make any sense to you?

Thanks!

Daniel

 arch/m68k/include/asm/syscall.h | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/arch/m68k/include/asm/syscall.h b/arch/m68k/include/asm/syscall.h
index bf84b160c2eb..ca184c76ef32 100644
--- a/arch/m68k/include/asm/syscall.h
+++ b/arch/m68k/include/asm/syscall.h
@@ -52,20 +52,15 @@ static inline void syscall_get_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	args[0] = regs->orig_d0;
-	args++;
-
-	memcpy(args, &regs->d1, 5 * sizeof(args[0]));
+	/* d1-d5 and a0, which follow each other in pt_regs */
+	memcpy(args, &regs->d1, 6 * sizeof(args[0]));
 }
 
 static inline void syscall_set_arguments(struct task_struct *task,
 					 struct pt_regs *regs,
 					 unsigned long *args)
 {
-	regs->orig_d0 = args[0];
-	args++;
-
-	memcpy(&regs->d1, args, 5 * sizeof(args[0]));
+	memcpy(&regs->d1, args, 6 * sizeof(args[0]));
 }
 
 static inline int syscall_get_arch(struct task_struct *task)
-- 
2.55.0

