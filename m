Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961624;
	b=dcnd+mgBwg1IGfjZbiNPKG/NLrZHMRYQiDwVF9i/HqwTbOHyWNyRGE1YmAxlsmvaSPaI
	 Jca6Oo1aycmdaaOHeztOETC/2QmRGk/rY1pc7pqwLZy+vJnj8/IQt5BIt2xHyVEGCuRGc
	 Q0iu8RYvZ5ryGOrVHeywqnZAz8+DJG1cAiVxzG2jVFQY7h3p8aViz4m4I1V7lQHuKzKQh
	 dPsyBEkbIreNeM1/XCapMdQWZXxKSkzARD1ljPumJjU4YCBb+StYc4aoMryuBOWTmOFRC
	 O/Si7OW9/BZjtU+5Vy7CgzW/A1P4HWw/gjxVrYHRBkCIswceWi7tk2dBF9+1u6xU9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961624;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=KA586x/Yw77iUp4hA8zozrn8u04++JcnN13mApo8Uyc=;
	b=5cb19k/Xvqz2YSQ6iZbV7uAHEFciU4PvUy4cSKSASfg+dSLCltRGfDn0/QMWEOp76+09
	 yPucEnV4i/RuewLMWXRHSFIxgCAlOo4s8n+p6yQvFnPCpUlbYaw0tLYHp096uB0MTaCXE
	 Wg77Zub/oIErxc/tEEqvb/OwWL50XkH5rMtB87hpcn6j9KacX3hPCu4dd1yoHOSIXMPXD
	 OQmYQBLADcHZbvJ8UNofNCqjeHFJiQkw5MAfoM5h8Krdk/JXBcGv5Bj08Pj2s91ZbZOab
	 F6T1uPKl63X4XWU0xBuK4AinAqGNbt19LCO+a9KIKrVF2KjtI70d4C6PqzfQ1DccBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eNHs0CTT;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17260606A31C;
	Sun, 29 Nov 2026 14:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17260606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eNHs0CTT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961618; bh=KA586x/Yw77iUp4hA8zozrn8u04++JcnN13mApo8Uyc=;
	h=From:Date:Subject:To:Cc;
	b=eNHs0CTTpRB7MErYERdzK4ItzqrgfFotk/+lGbla10rtVCskHYe4B/drDflHicdCa
	 eE2Pm8MFLemLiYAszBqLGL9KLZQPMH44lYcdtTAejxNyTEkWj98dA7F6R9PoCTNJ/b
	 yWngtuw7ejVbVlfTIOrFdDjrzXBBvX3B0txUwHS8=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961556twknkza2x
Message-ID: <tencent_0DA73C40B35F904A82FAD3A21DC836DD4407@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GJrUXGnzabS8Pd2F5rUL/xdPADRXiZKIaNrBYUAQP0Ni32vH5Gb
	 ZDLxwTCa7B9D+I2x3/ZgGwBAtCo24dFuhS/8JRTPeHEbFjXxoMhgk/LJfk3Y4C+obzTDqfgjgi9d
	 UVyH/jmplAl67Z1/jbD0ZZqYrKr4uxXDpN5Ro9tZwA8zDfsly+dskTXlcboS7CsAmpuV/3GKcaVN
	 hROERCpPOCufzTXBhycfF+wOGIJNvXX7/DMIAO5n3tMod1opyj2mQRVG6CMXPoTUnTXOuaXxaiVc
	 hsO6tmyoMD2ld1AFW6qENQBapMlAj5M4Xq0F+VryOJsn97vCM03EdD6K1Xoh7v++1aUQUn/7Zycg
	 ui9aq/lXywZ48QggOLO7OLiLY+C2vIhr5CYuUHNXx+vERGfnUQ/TAMeeUFhoWQs9VMjCp5LJdO0F
	 s0rE9pcoGBag7LiYjDc7toLJx4OcTTj4H+igstshQbbiaH+7xIS0pHCg5Nf67KYMLeb5M4/E5wGJ
	 I+cUNOZnmQZaN1ZDWr3SYwM3E1Nwbe58PF9VYNCUJh9+xWmX8dtra4L26Hp2bK6JvoYLbJr1UEb8
	 0PuRcJezXrpjTA1mqe1lT6f8fdw8L21Z2dJA4m/i0WNoybud3MKssDl2lihgvwWVf7oUMznWfO73
	 FKnYmVR8nUsWoVOu+6tdcMF7k2yuxucAskrTlk5PredNcIzula0pTZpUjVm4PzpDZ95LLcVuTDEI
	 hk1HMKPnOIh83sQreu3qf+jA6XC6HzHs75cCkUgFp1YeeC2bSOJAWoDkzWOKXuT/SThcgEgXYEGi
	 6+rg7wQeYFTzWaZOLSbDJ7Wg+PK7prfAV+7ARqygsq/VigZwTocOGSXCyVHAIkc4cKStN1gqnj6i
	 MqahMUerMyn+fJ9HwHp4KMpO/aKtPkN7UkL7JSJ5mVc2S+JMzsDcJMHUeo6fRXN2e3Jk4iIBovq+
	 woIWfRp/9m1UGMVbsa0GZ2FceF62/J/b0TdPZhJs6yMtsFaBlcXokTrHxKBBJwsSqezxZLCR+bPL
	 r3OPXChOHMoKSbKd9uDprmqTVIi28J90UR9eZL6A==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:25:56 +0400
Subject: [PATCH] spi: dw-mmio: handle clock enable failures during resume
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <64260b6b48359e3a1abb.1.20261129141236245154@1298662399.qq.com>

dw_spi_mmio_resume() ignores failures from re-enabling the controller and
register-interface clocks after system suspend. It can then deassert reset
and access controller registers without the required clocks, and report a
successful resume even though the hardware is unusable.

Propagate the controller-clock error directly. If the interface clock
fails, release the controller clock before returning so the partially
restored state is unwound.

Fixes: a8b6e3738c87 ("spi: dw-mmio: support suspend/resume")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/spi/spi-dw-mmio.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-dw-mmio.c b/drivers/spi/spi-dw-mmio.c
index dd703c1e56c51..66a48089f21d0 100644
--- a/drivers/spi/spi-dw-mmio.c
+++ b/drivers/spi/spi-dw-mmio.c
@@ -472,8 +472,15 @@ static int dw_spi_mmio_resume(struct device *dev)
 	struct dw_spi_mmio *dwsmmio = dev_get_drvdata(dev);
 	int ret;
 
-	clk_prepare_enable(dwsmmio->clk);
-	clk_prepare_enable(dwsmmio->pclk);
+	ret = clk_prepare_enable(dwsmmio->clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(dwsmmio->pclk);
+	if (ret) {
+		clk_disable_unprepare(dwsmmio->clk);
+		return ret;
+	}
 
 	reset_control_deassert(dwsmmio->rstc);
 
-- 
2.34.1

