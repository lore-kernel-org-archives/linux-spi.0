Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507884;
	b=kY2MsIUogeecB9b4AXMLH+YJMnVoex5FRfOMMLC/xhNUkQ29A45rAtpUrLFJVPxevnuK
	 h4ZgM7kJYFH1qbY1EU434CdJC2zoKXeRgMevGl89mCwh7ljz56fHECASjFa0Tn5l4a3oW
	 LRJiA+NEPRDWM3FXJT+Iuob49hox7eZLPXRlMGPSE19Ss7JLrP1v/VyOUGdPFmbKHgPDu
	 scuzqax8Qd1cyebsjv9RZsDG/alnFOamhFdbtIiF8hFdkVX2NGiHMyu4Qye09XfFLSQ7Y
	 MJYPee06QmtXX9Lx+XhXCRVqSCi5HZfm5kGzhuuEXa/PJuF56VB26EiIFcruljlGDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507884;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=5SwREPVQoTHSXC8WBiAzQcltk768a0tnEolTLgG7+lE=;
	b=UPNH4PQPp7/0ooAKuF0ZrrZ/UCL09b7U4kD+V/ous7fV/fQeuhx+0ShA7KdwVD27x1LX
	 wxJK/T69s7hqLxtGP7JxR3S5AJM4Qesqtr+8O+KrNTvo32ssfUIO9hFe1GJrLnRkBc5VF
	 BQydEg4InKGYNL2ekxvAN0v2GDr6NcOCxchAgaZppmXDt19GE/r1LDfb1TzFqQ+PbBtv6
	 bQUXldk7DQOKNE4PxHfAGfxhBmMvq3IVyooEOxhDl+FtbYJXYgld+ru+2bXycrvhPUYE4
	 0Nb8uhlN57ixW8u5MlZA5uAbkf+vbwbCmRHQsvCkSJL4VIZp49SdhWCTjEH0SkrH76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lEx6j8yA;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36557606A31D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 11:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36557606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lEx6j8yA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA4BC1A1A9D;
	Thu, 17 Dec 2026 11:44:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99FFD604ED;
	Thu, 17 Dec 2026 11:44:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22680103C1165;
	Thu, 17 Dec 2026 12:44:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507877; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=5SwREPVQoTHSXC8WBiAzQcltk768a0tnEolTLgG7+lE=;
	b=lEx6j8yA030ClYAQeC3Nz2xFT6fVXB8COZ6Uz7KzyaKkhrEUTAhoE3/CtE0cE8Sd2bfrU8
	9ctBNPFY5TbMbxRxmBhTycH/o2hAgIYJRfPy4s5MGuc3k6psSX6pL88FpX33xOGwT9Fgus
	aCbpnUIfK7tKhKGh0yGVcKg8LpdZaT5YvLxXY/sR+F/zt0msK7sTv43p7eOtp+FUR+DH3W
	30qnLhVGkMe+2yjWZrvqWBJZN4Ofop3ahEy/6aQeNRORTsvDsOqkn38TYWv+Eh1bvxeJPR
	BO8PbsV0Aj9phpRUnxrBk3vpIM4qrctS+Q5CJkrQ6HuXe4LetoHI+pX6kJYzPw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
Date: Thu, 17 Dec 2026 12:44:29 +0100
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/52NQQ6CMBBFr0K6dgwtoRBX3sOwKO0Ak0gH24oaw
 t2tHMHlez/5bxMRA2EUl2ITAVeKxD6DOhXCTsaPCOQyC1UqLaVs4UW+Z+/gucQU0MzkR5hNVTs
 Jj7gQWPYJ8uBgoDcoNG3VoDXYaJE/l4BZH71bl3mimDh8jvwqf/bf0iqhBKxLrY1TOGB17ZnTn
 fzZ8iy6fd+/BD84n+wAAAA=
X-Change-ID: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The controller is arbitrarily limiting the size of the SPI
accesses. Patch 1 drops that limitation, which makes it suitable for
flash continuous reads.

Patch 2 is a general improvement follow-up.

Patch 3 is a proposal to step up as co-maintainer of the MA35D1 SPI
controller driver, because I do care about it at the moment and
constantly seeing it break is a bit annoying.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v2:
- Collect tags.
- Add a second yielding point upon 4kiB transfers through the regular
  SPI API.
- Link to v1: https://lore.kernel.org/r/20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com

---
Miquel Raynal (3):
      spi: ma35d1-qspi: Drop a pure software limitation
      spi: ma35d1-qspi: Reschedule during long PIO transfers
      MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer

 MAINTAINERS                   |  7 +++++++
 drivers/spi/spi-ma35d1-qspi.c | 23 +++++++++--------------
 2 files changed, 16 insertions(+), 14 deletions(-)
---
base-commit: 69dbffe2d549f5dc52058d8182623ba9721dc06a
change-id: 20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-2ea837ecae76

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

