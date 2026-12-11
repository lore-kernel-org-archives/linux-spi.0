Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991846;
	b=S2RHDEcxb9WJMcJpNPy3bULGkjlMHpUoy2tD2/2R1iaT0bpSnGucbrANlv2q1LSe/LjA
	 Lw/hZ7iLZAEm0XYgS1n64viJoJc+buhu3xowoYVjHTLleU2gOI0NPntTeiDNPCdBNnnpx
	 BWVC5dwGmPWslLxJQFiDSGzFWVjFV0JfXl3oDvR1SxbTk+OxwWjKasHEMwp5GfxMS9mD1
	 jpZt8QTskZIqnn4esrE8YkfN0mm3vJzmeWq+7mLFVZw8jHNTvm/lzl6Ef7ADEKVwtmC1F
	 Gh6ES6AVGlO4SCgsLE6OmeKUWAw7Mn0LcMBHGh90/QpyyJ4UHA8y8y3/+sEUmgMp7Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991846;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=;
	b=uR9KpL0YhLgcx3JyQsIehel6l3kx9vs/FhEjliX1T3loeRKx9eSveCKpejCAIkb44Mzw
	 MlsKyb8VVMzn+IE+UHNp+5PUnNKQjdWDdUN+Q64JUrSO24tRGaT6+W0YjJYfRmCzUQN+a
	 2wqC27UcirVzDhCNq3noohbBXbIzWAKnTCtA5VlOesTMs1/lysdmsHdwu2vijuuQUM8V/
	 WnfTkj2akvKS6opgl9rM+fpx0sJlUd1k28ep9RR7e/tc72nNZukN2gNvMhRbiQI+/ZQBE
	 VTToUeaQ3DJ8OphOxX1Rshw2QcpbLkLhaazDf1tv9yJwVYAl4G7RICN7pL0TmdFsvVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=2o9HeMOb;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=eT+o5cIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7B2606A335
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=2o9HeMOb;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=eT+o5cIN
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1796991845;
	 b=nyT5Yl8AJYQh3EY/4hki/WwOJkCTMzn506Xrg4hrnKgM00rjUTOb5mme0uwKaboRjG87Ec0Qwl
	  H/mavRo+pu7xVWxuhxnfDde702DrpI4j8L3/7LR4tQ1Kf5wSiTdlaaTh68MMJzG+xnnJhWA9Z/
	  Shg6oJWMawm9I1MsjC4aYPrHYwFYkFqSLlmq7Ya3dXeHbra39nyu5bjNnd2vgM03/x6ena+b4b
	  m/ni0dI5Cvg3BJTx/2n1sbu9IPPMLn+GTN8AauNvYWRKs3ep3tichkuXmRTkLpjXWk8udcu/6x
	  0OgsqNMHkCTve3k+wl1+KWKikxVANcqqq7Z73O8SsqNahg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1796991845;
	bh=wmlHwmqshPFJf4JETBxAk3jEnjIqz3ItUFDq0MJeE5c=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=VkR2uzpMUmgWVjikyHdTyD1kCbzVHjSGit2qJ1dFUNhNBQj3YHZjoQINCNW+17phVBH6oTbQtw
	  3EcYYAj+QxBnY0XnuYpsFELN6i66Giad9+15Ef5HBKCq7jRmH9V477QfSxnrH8ViofoR6gl3su
	  Ob4zp5qEPAF+19nIdwigB9ROIS/xD26o+goBwDxcvdjtWFQvKv5IWHsvkoeYsZhawYBXSwSD42
	  EQqoKGAm8QUshp8QFZQIbPqvH5TrH+CauDcReqHFsShR8PRwODk4uZaKfWhl7LZN9ov+e/s4Y4
	  iSso+pjibMIBRrOyQOE4r8VArQIiCat7hYFE+Cyve1dRWw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=; b=2o9HeMObcSQlH4gqhfCLeic90p
	22LlLIjSqFy9L48XlErJ0LH28f4V61PiMMb9BLY8jhK2z5J2j8Cq6K3/BVIxIVrlaNIjuJf5G1nfb
	Yh6LHHi45sFUsU5oCf8U6MgR6OfbYtEoE7FCi1dXCwskWfRleYwqbVXwbLLrTIAgVt5g=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xbzfJ-0000000FdAO-1qMr
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 12:23:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=; b=eT+o5cINIZn8cOKVnrxNJig+5A
	WJc4Go4cYi74ni80jmZNtBt0t2G5xjNcOVRtjCczITm/lii9R7zMpMaVBbzxPmSVu1s/KfCwSw7S/
	YfbeWLMv+/OgdoMJbP+6AIipiAj2Y6yOTK2wYxmLndTWwmNuPg1Gp5lJQW5XbZ554jG4=;
Received: from [79.28.115.6] (port=61044 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xbzfF-00000000BUr-1c8Q;
	Fri, 11 Dec 2026 12:23:53 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 13:23:37 +0100
Subject: [PATCH] spi: virtio: fix DMA alignment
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
Message-Id: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuEvzZgUlCYq5QuBifWv6jKTBFBv
 Huh7wDvQovKaEhyocbBxm1FEusE05LXdygLksB7H8zNtO3Ug/XLTcsn68xTLRcfpkeOsXd0gr3
 GzPOfPl/3/QO7wL5pZAAAAA==
X-Change-ID: 20261211-spi-virtio-dma-fix-1ad26c3ae702
To: Mark Brown <broonie@kernel.org>, Haixu Cui <quic_haixcui@quicinc.com>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1608; i=francesco@valla.it;
 h=from:subject:message-id; bh=wmlHwmqshPFJf4JETBxAk3jEnjIqz3ItUFDq0MJeE5c=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNnSr4M83y4UeToxv8CU168/5ou6yssXztfvLMr6xfyaL
 frMO4kdHaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBEEs0ZGTofFAea+Rqt+HNw
 zd0PQhkBd7q+Z6/nWxbQyReSY776SRojw0ZR18z3Ug4K333fii7eevDr1zVyeVZSulN/3DbUZTj
 2hR8A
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
X-SGantispam-id: 07caedcec2ca07b7a0d33db2e0b60464
X-AntiAbuse: ID - 07caedcec2ca07b7a0d33db2e0b60464
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xbzfJ-0000000FdAO-1qMr-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The 'result' field is used for DMA_FROM_DEVICE operations but can share
a cacheline with its neighbors, which are instead written by the CPU.
On non-cache-coherent platforms where ARCH_DMA_MINALIGN is larger than
L1_CACHE_BYTES (e.g.: arm64, where they respectively are 128 and 64),
this can lead to data corruption on 'completion'.

Ensure 'result' is placed in his own cacheline. The ____cacheline_aligned
marker on 'transfer_head', which is only used for DMA_TO_DEVICE
operations, can now safely be dropped.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index af2038a1498a..f6be97f62eff 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/completion.h>
+#include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -22,8 +23,11 @@ struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
 	u8 *rx_buf;
-	struct spi_transfer_head transfer_head	____cacheline_aligned;
+	struct spi_transfer_head transfer_head;
+
+	__dma_from_device_group_begin();
 	struct spi_transfer_result result;
+	__dma_from_device_group_end();
 };
 
 struct virtio_spi_priv {

---
base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
change-id: 20261211-spi-virtio-dma-fix-1ad26c3ae702

Best regards,
-- 
Francesco Valla <francesco@valla.it>

