Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=1nQLc4zB1PLA0n3zawvkTYjaboOBQidAg5d2EfDTxaAbYHJ0Gh/dS8ciB8b1tNMtsLdw
	 INRRW4nKPVdqgzUFEN7sWKDb/ExPznGGweM9p1HUwQm8OBzrLZyW1VJ2hRiH9zIqv90st
	 M9ZdEdxkeRshkORzfWFax4dRgm6ASiBz6EfVyyA7awB16cGXSmBm2Cdzfp40/WNjaQxbV
	 ndeI6O3N1PXugWjpzWaoMZl7893JITatS6F3S71baCtfA9ElI9NpRucstalkna7fuwV0u
	 jbV7NVVONxVzZUNgdE63dhhrP+nwvbKJv0ClwXQGFfHSkyFAp9ACMu/sYhsD6Sn7o6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=;
	b=1/Kgx/XetjIS1EiHqCZsS52J1sQBAa9zFTbekVNeA8vK8HhodGs89gk5BCbmDTXozYdx
	 vLwtTdxm+Rrr7AAzNBGkdpUZKc4nQHeHdFcPbGgroxZ/kjkOaoo6IEjBNYHs7D4YsC1S1
	 9G03InanSLj+pyP/Rfwbyw7JUZlgp2uA6Jf7ReuhEPuA+iktXEzB7QreyUqk/YDsn+X2/
	 DsEjLFiQNVOZ7cYVUmhxVpqE0WkPRG330r2aYUFPDsIxUbLYMngNoXDKq7iD9Ah1UYL18
	 vgP+WVvccLyikNBZnMT0vEBN52zTe2u0r/+wgBEuRpUsJh4+21XByOI6bR/NsIwwucA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=FxiRmRC8;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=m8CLOjAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB83606A33B
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB83606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=FxiRmRC8;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=m8CLOjAR
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=sKf1gcK0lgjRf2lNbrieTwmEhLH5gCU+YmrZd8dnAnS6opOZAXQEB5p4uhyuenF+buFd4CyWFz
	  5v3eJapeLIG1dkDdQZ3I7taCTPerwVQLdwpuqf5XEZUG/avMLFy0UxI1PsTf0esEAHsu2sBU8i
	  5m59wa4BnhPmTnVWEjj1GKzaf5glKLOeL6me9wdnlEBgfoh0Fl/8QtZNZS8qKaRIU8nFXfL4mB
	  KsTDub98OCDRlBchx9le3gIOW9CTjpcFpRL2OdNDZn4DCYg2pDY8uoIyUcFA+LUlhF8o1TDViS
	  kdo90Hp7XkF32/4gqpfq0+kIwEqsExaMWfF7dkc0spqtwg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=PyrQCSys8wqQIob3VOGu8OM2xHQrnor0G2TGLYdlJUI=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=rp7r57zp8csgsyQYVIpye/jw3cW6RI4Pn2P3f4qjx2WGCRhPQaTR1dBW5l8DDv1S21z/FmAJG/
	  JDWGSQ6vBGAjhxxIACEf+3sD/p/u+oCayazCxBAS4X/hpdm1nEaRn0xrjzMigbNfrUikcfFoUZ
	  BhZmzrymSxqYLmPbvNa2iiNTfq9EJIdlO51/4vxv0NZTVWcrjqT1inymiEgvox9641BYgn1ymB
	  ZFAoD8FkVCeLZ4EA0YGJOFXXDM5Ad1izM1KzjzKHZhX4wNfRKdqQLMtN7u76NEGWikrPhP/evv
	  mhO0VCcoMBuDKr0wj/QmKdcepjqn+FrR+6spFO4TPu9mJQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=; b=FxiRmRC8LugPWLGq3wIZJ6WcAd
	1mO3DmwKuXVmHxoMY8LeSFfaKfWxisRVXNDQar1sxGV8vj4R7KVQUCIiueoCmd4sBeqlqeieZD6T/
	Ce+r4l3dzVEHVZtVgTagof88DHg7EQV9YKGRpRG3MmXa8A2bJr29OOa/c0+hXb01vexA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-0000000Du1R-1E7S
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=; b=m8CLOjAR9/atrAmbfvX9+oNyWp
	2EfT8MA1trACIttZg95HqazzR7zYwsu1pELcSPCosXxikUQY84VaBPSpDjw1tyA929rD1aaQawou+
	tfiMKurJqWPOz9QMuTQr2Kfr96QFMw1PGc1p/yY0oON0z62Ykbfz74a82jazwk29Ootk=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82L-00000000AG6-0p8R;
	Fri, 11 Dec 2026 21:20:17 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:03 +0100
Subject: [PATCH 8/9] spi: virtio: harmonize freeze/restore error messages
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-8-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=francesco@valla.it;
 h=from:subject:message-id; bh=PyrQCSys8wqQIob3VOGu8OM2xHQrnor0G2TGLYdlJUI=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbyGD1b8f3Y3zcM+Kfpd5u6Nr/ceNT+1rq9M4SYLO
 +cb/c5THaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBE8twZGaYYeNlPnqyWavRy
 vkq6pdu04/KSPvu+H9zvfvCTuvB/p22MDHPWH7urt7FrjsIz3bhmS56IA23WEhwx/nZ8e+bXrgz
 RYgAA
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
X-SGantispam-id: 43083655369cfcf785a71fc3181c08de
X-AntiAbuse: ID - 43083655369cfcf785a71fc3181c08de
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-0000000Du1R-1E7S-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The error messages in the freeze() and restore() callbacks are different
from the other ones in style and capitalization, harmonize them to the
rest.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index b5b8ac3fa6bd..cfcbea8373d2 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -379,7 +379,7 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
 
 	ret = spi_controller_suspend(ctrl);
 	if (ret) {
-		dev_warn(&vdev->dev, "cannot suspend controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot suspend controller: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -395,7 +395,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = virtio_spi_find_vqs(vdev->priv);
 	if (ret) {
-		dev_err(&vdev->dev, "problem starting vqueue (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot setup virtqueues: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -403,7 +403,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = spi_controller_resume(ctrl);
 	if (ret)
-		dev_err(&vdev->dev, "problem resuming controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot resume controller: %pe\n", ERR_PTR(ret));
 
 	return ret;
 }

-- 
2.56.1

