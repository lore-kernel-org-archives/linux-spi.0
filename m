Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032069;
	b=ekF+m43M77xlKYdWjO+nTmvFwCUMAp3PnayRtE3Eh0E/US90Ajl43/hLEOJ4LMYOOtJy
	 bbTgMNBqtFJrwC8c3T80WfA/wdwCdDJOez9yWJxPHy1+cTYt0fLJPqrv5SWluyAtQpPoQ
	 BcM9PzPD06KERfJy5KJqucGno5czH1U3grZIV4PI/Krko6mSGf6nQn/u/S8KC3JFLQ67p
	 T9FADZxME2SfzjbYfeyhEcCEa+jE2UrWadni/vtmJf+3sYa2HuMOZRusSeb8XelcCT9Y7
	 Xy9/PyW7IDuB0XC11TOz91ItoNQEdUVx7O8B2OUZHFhwQDkbTsUr227+pHziXO1kGqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032069;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=;
	b=D+rfvuFZ609QGgI0+qfhEWAJmhRUVzAAKvzdasyxaRRPR9QFzLld90pURfUBjkGGz6m7
	 2Hz1CHpHEq600YVu6YsZyRAEBvHP/MU8qszQuTdKZrUw0p8F7y6yiGBNvTYZxo2p0SNZO
	 Deen5Q2Tdu7JfKaUr3kW5/NzJ34jtujFvFeXfw1cs2LbesBkjLIAbhgJKol37kh25VbOx
	 rdPrSHesrrMLc9e7MFCXgXeRwNcW/4KCgzeOUgR0KYajiMBP7nKSv/zEIrklzP7M0k+7N
	 UDtxkNDCa0GzQU6LtZSLdn6WOfrwBeJRmGR9K2VNlgHX/1lkviPnCrqdCTLDMg1Qieg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=vH8inuF9;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=X8TRzFwU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7CF606A327
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=vH8inuF9;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=X8TRzFwU
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032068;
	 b=bEXSwABkprebJGSP6tvhnZU7HlJd4uK5iXgCp5gD1l6Aow1b8sCKZpEjAKLa0YsGCdhvh0HEwt
	  w2G8nNg3KgxcyWypqM9/50CS3ogYCk+hzkmHb0oEhEJNoge7AhD8Ir+RDGmMRrEx9zfUVOwtX4
	  bEQ7wJuUSfG5RaK4/WcRf79gsDWKSnQxMkseWkyEHl62g+DwEuypDrWdHQhNGB8F+zb8HFD7f+
	  aE29M47xX/WxC2VSBYF/Uyfdi1TKSofjUsnDfwmS9Gr/m+RsWcuz+XH+5MRTCyJaa1Jd/ndVZm
	  XguR4yKGFLWpStkX7ymuy/TrDAHUX2f5d8caeUYty+kqvg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032068;
	bh=+4rQ4/Zwq4C8NUsz4bq3ZmI6OV53fwM4dw+ER7fXkRs=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=gCmSI7sYskv+o1UNHRO3WbMT3plscqtz803wrM+qoH07E67iS/KaGvyGTTH32d2ykOBkkoZ7W4
	  WI6uObQ7n6MjT3wOi9/9ZN5Hn1QDt9kiog1LtpyHmaXiXYJBtYdmthXbwq65wj5KP3FjXtPaEh
	  4dVISFHKjvuEsPnsIr/QCpIJ/gJ9317ookopG4oIPQ2YuJvbi5/kY0mJDhbk5m+ImoDvlcaeSu
	  0cyfhmavW0i9aFpUYJKMbP+hgMCwB2qpBryrMs32i35phvNfxJMhlquNMfn2GY+pzgAIG3/OSx
	  CAIOREQ9rAZPLL87hrSEx4+MxiRSqeV18/OyFxV2pPiq1Q==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=; b=vH8inuF9dTa7DGoYvKRYS9dN66
	QdiGX6pKb38DpEwixfsboiw7S2sknosvphmqc2MBwBc+GENGJOgFtJjgFycDcYF1E0x1LD7OROYNA
	AMSGeB4GFHQxLBziQxei/CTVmRhRDbnP7lk6IzGPNq33K02yBPNyYSp64yjaljBmKhM8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8A-00000008A9b-3TtS
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=; b=X8TRzFwUU9TTSP4PJ1x1dx9xS6
	U/jyZRQw8ROGAkIMq9bcz0geTOLdov69IGnZphAeOxjh6hZFHKctJNOQxDsDqPeTX9ju3Q0bGh7GN
	/m8f3W4EIY4KlJjRkeQI2cablPk7KgNUSqLWDy6R0ysQIHKzflx4s/V4XOKM7ehe7yIU=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA86-000000001nt-2mva;
	Fri, 11 Dec 2026 23:34:22 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:01 +0100
Subject: [PATCH v2 3/9] spi: virtio: cleanup includes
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-3-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303; i=francesco@valla.it;
 h=from:subject:message-id; bh=+4rQ4/Zwq4C8NUsz4bq3ZmI6OV53fwM4dw+ER7fXkRs=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVW1qYePXFzqE7it9txUBtcckZz7q+5EmATpNihbN
 ui3yDV0lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABNZ4sfI8P7q8RbrTY3CqubL
 YkPPKcgfeDvR4JzOjK7z9j93ps2Pb2FkOOz8NePxP53vJ5/OWrnm5/PaPdZGHY8P2yW+rGZljHZ
 2YAEA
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
X-SGantispam-id: 0f4cb8112ebd9aa21e9e7652de865cf0
X-AntiAbuse: ID - 0f4cb8112ebd9aa21e9e7652de865cf0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8A-00000008A9b-3TtS-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Remove unused headers and add the ones that were previously included
indirectly.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 00862ba3b447..360ec67a5c55 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -5,17 +5,28 @@
  * Copyright (C) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
+#include <linux/device-id/virtio.h>
+#include <linux/device.h>
 #include <linux/dma-mapping.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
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

