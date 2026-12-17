Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507889;
	b=jF16cP3k7RD8EBekpE0xbqDlhx1Z/w9ims7wj65nnsjrB4iFrRBIscprZQkATEtHuUeK
	 Bea+UX8qn4TfllIuIb9MJjLXTjA1vl2ailIhlG9BbDcTBUsONY2jUYwkc5LoioH+EViSK
	 M/OfoDbda3j0jxyQIuL4i1CZM0MvVpXsXD5HASEIrq8JpoNP8yV6W8IsDSMpLeujzXTHK
	 5c2xuVv/d27QStW9kiP6m7Uc33Avnzhuvpj1sUNzfWHob4dMgsjcHqBSpx8CPkvXg/rO1
	 KKXwVC91UMAahTswuAonywPTOPt9q7n7AS+wiVMVUQteiS111Xvm4TdakcegH3jW//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507889;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=U2BeG0Wc+DPNqN99TV0EHfcleVReXzUtpM3x1Y7Kn+c=;
	b=DtFFOM370TM83FJYJc+WYU72wPFVLR+y0xgfN9mij2erGzsJEFAaPdiEvhEe6LS1WT+M
	 uzScnLTTsS0ZoHs/3Mh3K25auFdGFKLahWsiJ7fzBa1gMbW8kAShwgQ7imjDeP/Sx1Kq1
	 Nmmysrh5cEPuCI4Hz1Pe7kYtSnVeOpQLffYEOWp0FQ43rA8ZXwSg4ovK8vlIuk9+ADfzM
	 MfbA7xOTM/b6F9opYomCAmZdR6YNdK7dpJN4L7BT7iYUMH/VWtuDuy3OH2SiGoeXK+LD3
	 H7UvcyMPAwmcYi0+G4qiE/g14WEibPX+py7EQAkimWuQqq6rDOM8bVLNW5AbLiZ6ZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wPfUUuvK;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC4D606A33F;
	Thu, 17 Dec 2026 11:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC4D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wPfUUuvK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0AAFC1A1AF8;
	Thu, 17 Dec 2026 11:44:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D5471604ED;
	Thu, 17 Dec 2026 11:44:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B2E7103C1172;
	Thu, 17 Dec 2026 12:44:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=U2BeG0Wc+DPNqN99TV0EHfcleVReXzUtpM3x1Y7Kn+c=;
	b=wPfUUuvK8bGG/EvUR9jszr33g1mLuG8kOQSzubWccQZK1BnQfpjVHLVP8invmHFUU5r8jT
	B7bVScGDCe1eJnt63ygw21retkv2e3hoCPGfrsAZ4/oe80Bmvdhag5r0GmKo96BU/JXAjM
	2LaV4xFGgvCULV9P0WoDvrzEVvEy1TgLBlA5kGJIt0FAwVWMQh9TENj/tJ5Fs95fBOwzvU
	yCjP9y+YeEIXzFUAa77FAWTl8dOOeQ2Jr3wfRKJ+skgktg8Ou6vOP9CLDvA6G5FJ2tLlWc
	iuGC8S17ULCMaTq0DaVtdtS4ueSoPMKl3tqnxXGMOvAzcIrx3+5wVTydNiZl4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 12:44:32 +0100
Subject: [PATCH v2 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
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
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-3-49a7b573eb40@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

I have the platform, I currently use it for my developpements and
therefore I care about the clock controller driver and the SPI
controller driver not being constantly broken. I would like to step up
to help the Nuvoton team (not visible in the diff since they created
an MA35D1 catch-all entry) in the maintaince of this driver.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..cfceb0a635dc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19982,6 +19982,13 @@ F:	drivers/nubus/
 F:	include/linux/nubus.h
 F:	include/uapi/linux/nubus.h
 
+NUVOTON MA35D1 SPI CONTROLLER DRIVER
+M:	Miquel Raynal <miquel.raynal@bootlin.com>
+L:	linux-spi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
+F:	drivers/spi/spi-ma35d1-qspi.c
+
 NUVOTON NCT6694 MFD DRIVER
 M:	Ming Yu <tmyu0@nuvoton.com>
 S:	Supported

-- 
2.56.1

