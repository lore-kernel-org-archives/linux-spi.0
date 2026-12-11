Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024028;
	b=cl76QcO9HuoszMyoCiCL6KAUrv+jl8cEDvBAd/zcZSqJZ9SLAbVSOjQHlDiSp8whA5ST
	 VPeMcPGC49jGVFtXl79q5sFs75xPWvQH/4NfAQNYHvBReJxjaZ6V0QHa+tnsovdS9pHrC
	 SXKw4tEFFpRNLjnIHcPNAFXzxIkx97mt8zDcIhgt1x07FlH3zafZI+VRR/c0ov2WqeqYX
	 yrizP5sH6y0gE/v+LCyAob2lcuTsjhEUIuNKKqOG1tuUrqHkm3t4bcX2g2hctz6Zbn83J
	 1Io7C3W/r1otgpo7VM3NrMMsptMz38Lh///ZAlfxJ15Ck2zY0Gd4w0P2WPlFIk8YJag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024028;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=;
	b=hbs2zk7PfSrk9SYj07QMq6xwso3PJE+xObRsWTNxLCPRDf0VfBG2l14tVaJDf34o8/jy
	 vg6JMKUiF7J7f0yUfQRhwQmHjTrsT8j92NYuOsOntq5vRmYaE6GaAAoKoUrf1RIlleA5Q
	 7MCf8O2dhu2jrrxCsANnCWC+/NQ0INmInjkGC6R1WyF4ehr0XzNiyvgVYJKKjiYQqfkkP
	 UozcUfbIx5ZZa9ME2YRqzhkG54BGnX7HfsEp69jwMPeSqyVFvXzbFWJZPXgLL5kexb5Lf
	 7wrV9QVCxsCrRoq3WIdNKpKRylcoDH/lIbSIJN8/uS9GUin7M0qs3mjbopmbatazayw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=wyIWITks;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=VFoC7TAX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CD8606A32E
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CD8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=wyIWITks;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=VFoC7TAX
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=fHVzjdXxQNIts24eTxnr9hjff3XYJ1J4uuREn+4CNYzJoS76efyvI2frEaHAN+w/SPSIWq+ePq
	  /BNdUhUt9p4iUtIC3fb+i0+1ozPUSlAn0tF9ddBYuNmrc7okI203mkLDtri6F4S3WWXJJF0UX8
	  vMdpBXlamueBbRQDV5V4KevBdPETl4ySEGdl22QBb2F7tTQKhbkEfQ7d2Bfqaz7OQG6YoZaqlR
	  YvfGyqfKirqrpKenqzWTGDvTM/VSYzMfkGBEIeo6abYwJ05kJfoGhYPIXbNBIOpQYiLFjNnItI
	  6/pEaKWG9jS9jy9MbQfdytYHOAiXIoqFSGHdZNVshLt2Aw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=KwgxAgXGr6zeuNVYw3W6SuQHMFjtI0LOX+i9W5FNh/A=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=gIpKlcCIKNRHOYbpU/XsWXo24yCidJrEV/vtIVAQtITjjRaIocQC5UN0fd4DisXHDrC9ffLCzw
	  cvdvlp2c0YZfsLdBZ4hmZIZipu04eud1H0vRYc6i2oGSQdCXwkljhMrJp7mEoTuNr9VMSbrCMq
	  pP56B1bGxx4rPP9AJ4ozM8lUAYHE+MF91eF/n4y8WDhudP8S6qrxrKc9OAmcYG9YwlNfoUsFg0
	  /ehj0JN1iFPE7/PldzswUXsS35vT+vkUEUimTaoPzfXfxq4wse4Xfg6Lz2ffpZ3tIaJynEKDv+
	  L3QdItygLOMRqHkZIvBLfUjlloj2d7Kl6zdZQ+dHJUfWUg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=; b=wyIWITksYua7EO8ji7TWIkEeDO
	xxQvq41gwQKahO9O1WF3a2XlAQVyaBsI1/DBancfDi/LTnA5w0vOWldmdMdOv3mIM2n146xo0BghV
	wvQ2eT4LvcdpDZ6lx7y4kWh77iJGVRU/OjlDimnjHpJrKTmh1rGRoZwpLYoLp03se+aY=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82N-00000005539-1WHm
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=; b=VFoC7TAX8FzMZSahmQPrlEvKrS
	Wt2ERyXJvQl4G27WfLwC7GeAgKUHq8z/260utU5VhOrE2ApamIn1Gpyb8H1JwpEYf/o1Ng+uVJaqS
	IRrff3mFlUvWKMgY64uKB4BlqgccpT30kBnCABazUnTv8gRgFOYm3wmp25SwHEt5UyqQ=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82J-00000000AG6-1f2P;
	Fri, 11 Dec 2026 21:20:15 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:58 +0100
Subject: [PATCH 3/9] spi: virtio: cleanup includes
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-3-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1298; i=francesco@valla.it;
 h=from:subject:message-id; bh=KwgxAgXGr6zeuNVYw3W6SuQHMFjtI0LOX+i9W5FNh/A=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTzlMxxF7Znq5nLZSx9+17fjOSuL7FODKtM5Fs4HX
 BkiPDQ7SlkYxLgYZMUUWULW3bi3Z675t7QNjI9g5rAygQxh4OIUgIncKGNkWLVahG+ZMOPDit3u
 /rxPBf7Uy3PK8LP/iMxL2bD9axnLd0aGSzeDsm61/fVflL31hfz8/vszVa/skSq5fl1vQvqhHQ5
 xjAA=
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
X-SGantispam-id: a8c630b1c179705d52d6b2c42cca09ab
X-AntiAbuse: ID - a8c630b1c179705d52d6b2c42cca09ab
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82N-00000005539-1WHm-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Remove unused headers and add the ones that were previously included
indirectly.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 84cca2ef6e73..2f0ff750ea65 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -5,16 +5,28 @@
  * Copyright (C) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/cache.h>
+#include <linux/cleanup.h>
 #include <linux/completion.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
+#include <linux/device-id/virtio.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/pm.h>
+#include <linux/scatterlist.h>
+#include <linux/slab.h>
 #include <linux/spi/spi.h>
 #include <linux/stddef.h>
+#include <linux/types.h>
 #include <linux/virtio.h>
-#include <linux/virtio_ring.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ids.h>
 #include <linux/virtio_spi.h>
 
+#include <asm/byteorder.h>
+
 struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;

-- 
2.56.1

