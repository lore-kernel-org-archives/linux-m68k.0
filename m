Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376941;
	b=zdareVPz6HVdihChuQa89Wk6HlNYDywOoa51Nu7mIYXg75idANDDIuIgIDnPzNDcmBEh
	 ytulbnlxDIef1OZkRTJXvx/eGr6phUn8NYKQ6ZdkJ0bimkNwL9U/M2fwgwbKFBdYILOkP
	 S2QS9pfnEfrSee1bjJNMNFsYxt19e5uOqSp4fHUAt3JQXhfr7R2eGmu+hoXf3l7ToxJ56
	 qcAQlULEmprOQSOn2aIRtQCgggBgoKSfMppdwLBLoY//dO/fb04RLR6R+Y/F20ibyFlMC
	 jfItwFnlQ2XMCD8xnObJSDeN7s/IuTkW74TmrDj3HCbWWJQgr61nRuQc57U6bZY7sXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
	b=i1/lizwQtPPQaqCRWLrQFyql52QYu9IMHPf91imPbLuc79Y3q4lxO0HGBj2n0zYI7JBZ
	 mYPZoXGXxNQoaQjoujeQ9SODyYbraEVtV2mdNYt0rUCERnsJ+wNXfB1rUZ1k1axvKNJCJ
	 iApep0It+gwjU4T8FPUZPfjhIYz8YPXifnbr0nEANYnDNnddqO7JXDn0xSOtpexaYex4h
	 AZ5T3L35Js73sStOznd9ziDWk2iMQijXLNdbtgE53u7ao0WBlqxasdLFJp/g3K/L9OD/n
	 mZ3RcoSe1rNXtMbRdEmH1U1Wvn0Nadbz0Ef5FY+deRtUr28IimJj2cTGQCpis5TaxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=vDZWbaz7;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE839606A31F
	for <linux-m68k@lists.linux-m68k.org>; Sun, 27 Dec 2026 13:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE839606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=vDZWbaz7
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so2110029b3a.2
        for <linux-m68k@lists.linux-m68k.org>; Sun, 27 Dec 2026 05:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798376940; x=1798981740; darn=lists.linux-m68k.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=vDZWbaz7EUbyc9B+ioKSEAQTWGlGYnUk0isL8aJ3shhySetWl9wDQaX5uXZvb4JIEi
         AWh6kbF6nzV4KqED1sFzMfqxDiqJYm7e8UA7etRR+32QkpL4HvORN1UZ5d8Cq08ETide
         mBFwTSrCCJBsxn1BTVUrPTmaYBFCtps7fASAY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376940; x=1798981740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=0ygnkg2vOOBquj9eLsCEzEO4iV/LJbeuSiRpUnJ/J7Nf3vVjAjbDWfJoIxT+9IM1HZ
         sdC0dKxDn9Br95KCCWu5+aSFXll09mlhGKcsJ533bvq4wmVNDAl8wDDZDtqdxRumFBoG
         LgVn1dzzmrfT9Lofss8sozCwo7QqImskcWiwXpUANolbpWPA1HTeMFkI1Emype/NkU/q
         R2Qheo762mLQ7AnIsKwUOeQxiRoIFBMw5ZPAywOxFhtcM9lrAV7tNcAe7o9WxwaaahkF
         5a1AU2mK1HbbiBYWItenqU4Yfxbfb2lhPJPxIbYEiiXv5qi9pwoJ0e69N6T35nT+S3rh
         sq0g==
X-Forwarded-Encrypted: i=1; AL+hErHpU+aYxETjsR1SE8En4aaNR8q+i0LT+v5yx7/pDwNvV9z5+LLMNRqP2iyPE7QrwO6dTx0ZEW+f8tN5@lists.linux-m68k.org
X-Gm-Message-State: AB4q+uEW83V7l6qbGMEvnFspR2KO2ODVSb62f00HMNskF37FQheEPyAW
	mRQ4r2JYWNWASagNbEbHqIL3ImgCkjDTyqWN/20F+wvqyi22VB+newc0DV/nT4+XUxA=
X-Gm-Gg: AZFdTZet7YvJ4OH9eNzuJRNI+3w/o6+hQfy5fHe54mAp+I+LlDMi7SmNvF/mYOypWSl
	l0DNBBFfenUTSC6T61yKwipcOwtFgCe9RAak6Z6DzLfPGpGr5kMd72gDN3mr0ALM9stBWOhpixB
	A/J23u5H+vOBcHObtTQ7noa3CmWsmsH2Lxyh2SRwhAVdzFqYBcmj07csDeVVEGO0N4uVLfJQla8
	eqBS9XQxt6n9+VjreJas8AGQR15ZKfRzX5l1oNSdDGKr0UnXC8bjUyCW3UTygwFB4MSENc6fUpX
	2geIzOxG7pO7Kq/vkeezCcZIOMImqSS5qQvHqMnM4CKXOHVl2dpPqvpzgeh6NA+NFoDykSRUWdV
	DohokfDRKzER7J1ajokDYJld242gd96iwkmsCQr8ng2OHvko9VpumeOHLZ7ctrTkQO6mlfwKPVP
	t82EQ7ob6QpfsVdIPMPaM99gVE2oTOIhJfXn0NAA+yzrt1EoiZxiEfngwAA4h8x1MuKUX5joQHI
	6HkSVQjmMBN1YjEt7gIiaR9SVN4C21NO5zKAZkv2tl4OAb9SaiuJUYrI+BOT8nSLYEp0Wr8el7U
	n1RlM6qiDIfxEqLsVD1vRLed0OlK972dCXgsGrpzPLHtKxlJcSWpCA2+VOKb
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12778991a91.8.1798376939793;
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
Received: from shiro ([2400:4162:2428:2ffe:7fdb:cded:ab3:dd95])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm2838672a91.6.2026.12.27.05.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: axboe@kernel.dk
Cc: hare@suse.de,
	linux-block@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] amiflop: Fix regression with multiple drives
Date: Sun, 27 Dec 2026 22:08:44 +0900
Message-ID: <20261227130844.908512-1-daniel@0x0f.com>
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

Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
broke having multiple floppy drives connected to an Amiga.

fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
(first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
the system.

The issue in fd_alloc_disk() shows up when add_disk() is called for the second
drive as its minor numbers overlap with the first drive and add_disk() fails.

Fix the logic in fd_alloc_disk().

Fixes: 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

Spotted this error going through the dmesg on my Amiga actually looking for
something else.

 drivers/block/amiflop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/amiflop.c b/drivers/block/amiflop.c
index a477ada6b1ef..d1d8ecc02a03 100644
--- a/drivers/block/amiflop.c
+++ b/drivers/block/amiflop.c
@@ -1843,7 +1843,7 @@ static int fd_alloc_disk(int drive, int system)
 		return PTR_ERR(disk);
 
 	disk->major = FLOPPY_MAJOR;
-	disk->first_minor = drive + system;
+	disk->first_minor = drive + (system << 2);
 	disk->minors = 1;
 	disk->fops = &floppy_fops;
 	disk->flags |= GENHD_FL_NO_PART;
-- 
2.55.0

