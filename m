Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=XBPg1LVS/pv8+wHjSKAbMDMuYb9bokKyI98MwjRd4LYlVoHmsCNWNfIy4QUw1XhZeXzv
	 Fanw4CmSQ+nU2vmeK1vpvcwuxkVpF3fN+aputLwOrCl4ahK32+E6aKtpfkZy4en35ELnt
	 NIkKasJwZDeq77OE5EfMvctDdsBxnzEKvfgZHrbBHyiuntjspO9PcXFXbcp664nl8J47G
	 LwlhjNypmvey7A7lq8A68in19dzmSkczVglIkzYroVd4fIUGsqy7JlzwNhlO0aeBugsPV
	 aTs52vO0NWUoxsdI3Fr+j/PiOzH+iwYK1TqBOgCbuDbXPUIecFWdHX7VwiKsDO2hsqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=;
	b=Rfdc6GxI/6HTt5qX2r7IRtlrXaI0RVkWrJ4tv+zpm4PSscaRUJ7qJkz+4lB+5ZXS3/zA
	 UQsck8TSIXO6rgkrxY3Bz5L6kSSmB51ibyoWLTrpPABGCOFCf5ta52pvSUjY8pQtgS/RZ
	 79SdFl19iPzsac7aYix9c+RQs/tENY0df1THsv/Kh5VGcsu+Lvr7rRisBAqNXINMPjUAl
	 GDM7aRoth4OVS0F4UnfYVtRTyiLPI1D2CCdYEl2tUUbsiP3Wvg4IeGbPQgDn895fxRabP
	 RzyfzOi1c+bna+dGPG20ygNDXdnjtqYoszlxSMITxZQPRgcfGHhUXHAWzVYVCi6O5mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ZYAK9SPF;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cAS8r5oV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.9
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7CF606A31A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ZYAK9SPF;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cAS8r5oV
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=BF/r2HBxADNogWivwNDptRNADY7X4jrvqNe0/LRSW0aOfjfCtUPXkj8l9kE6HPFP2unlv7RTvp
	  FEl99MfRjTlhLSPIDFpLEH/4VLM2EYQ7zpTreQpN45n2QCnos5IqAPsvPQG0k4bvTQJIVe+Rz1
	  bDlux4HX85giH3mkjo7EQUZydQrlqtxNLGNg+ciBuhqcBroyV9yKGs40ErfzKRK2Dg7n6ALBvU
	  i2ugwNPRcdw4ydZn5A6fPDezoPy5I60Z1ZzckunNVN90F7LhiGEEF+DXpI0HxmvB/BiPPLF+K3
	  g79sBFssPZbRmZg+ftplEGZ4wy9zQpSSYB4PelVZQrZj9g==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=zgBlGruIm786oa53dSflaaBjEvqtOQrb7FJWObm8aqY=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=Diqk66oF7IjwLRYylMbv3owQtpnKQDwLIBUOb2kwYcs9pj2qnzZATRkiK3bVlp4b6Mc/MuevJ2
	  4Nlq9dPa+Y3fYrL94H2RWyW4JA/eN3C/LCBGPU47qboZPa+QmsYveR26P42U1duKPycLhyfwT+
	  ptrscnB11apx7bkWUMfq2ZiqFVUrZ5KqosdwCupfdRoZOvhitu6BKsngog9PmqJR/Aw0bTu+vY
	  9wj24KsTvLuPy2agFeWY3AcLTQCNiCGxOUZE8llTXL0xHlSn4Bg2KVJ74A9hAEdhBo+iI3nJ8m
	  v9mDT/gmlT6wHQ0bn89AZuI4lw23aAQB6H7CrC9vbftR8w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=; b=ZYAK9SPFevOSxXsQ2fDDvsPvXA
	ZdZ9/E7OhyKmQHZVjhhUIr3wLwskgRQPd+2F8+l4TkffwYpB2iNe2vy917rLt9Me7cnZ+6kDpaLKk
	rnU48FFHrIV60kUDGwoUsmo4gqDbh6a0lDC+I2TDz66wKGyoU60a7+zi+4AodOHO+Cxk=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-0000000553i-0ZLq
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=; b=cAS8r5oVEhEu4030P3bfAavZai
	ZPF6LtBW5BQc2iCGbnMDqt9FeXeZZR55Vy7SHKHOmXQZ7Tudjy6dVKJ6sYJ6eXypFUAgeShHWqhIT
	lmuFDt32mTRyy8NVi+Ron2dn3QGgiEkq5ywXnNSKHXQE794cbkn/swYHFt6JfpeF2PYg=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-3d7N;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:02 +0100
Subject: [PATCH 7/9] spi: virtio: use variable instead of type for sizeof()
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-7-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=francesco@valla.it;
 h=from:subject:message-id; bh=zgBlGruIm786oa53dSflaaBjEvqtOQrb7FJWObm8aqY=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbz2H9/G3eFLPlqy7ononkpxM3tWxuk3rpt3+4dM4
 4zoTtzUUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAEzkbADD/4grItLiJ37N5pqg
 t7XN2utOgihHV84CrdyP56u0nsQ9C2BkaHb7XJB31uWMyTw79z3LsxbZL1XsXR9ht++oR5P9rKu
 lnAA=
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: ddae19c3c9e0bb4657372c32cbff9753
X-AntiAbuse: ID - ddae19c3c9e0bb4657372c32cbff9753
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-0000000553i-0ZLq-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Use the variable itself instead of its type as argument of sizeof(),
just like it's done for the only other sg_init_one() invocation that
uses a sizeof() as argument.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index de27f62c9027..b5b8ac3fa6bd 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -230,8 +230,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 		incnt++;
 	}
 
-	sg_init_one(&sg_in_result, &spi_req->result,
-		    sizeof(struct spi_transfer_result));
+	sg_init_one(&sg_in_result, &spi_req->result, sizeof(spi_req->result));
 	sgs[outcnt + incnt] = &sg_in_result;
 	incnt++;
 

-- 
2.56.1

