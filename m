Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=iUAhOHQTP9h3NnqeViTcnktZWMgGvcPiChGecMGA8hFn1mDVrT2qMHyRB5HBl8h8zl9P
	 BZYJ5e28WC2+x4/CpJtH3gXj/HBTXjTm8Saqe0t5RzWaw3SDPKM+3RNIAZSdrNGtHn6cB
	 eA4F1iLAbkzeU0xZKgRYbv8yVJAA9CXG7CbBDM/Gme9h4ImSlke7jjD/VTWJrH/IaDXju
	 zdYCcxXtU4UEGc90sRnNwISFJ8cFRnnSu4l9PlpsCjjvhbS9ujVOEfXca74KCDOMmGRqL
	 s2GtXzsv+9wPK9Zc58G7/VyBiGMFW4uCBwhn98CjDzxahA4jlzSzGRq2rQILvsQggMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=;
	b=W6sznVU02FzXLByaA7WESUDWf6OZzXQ6+nJ0GO4dsiRK9jvXmpv+D64xJgC/8/07gY/P
	 CqpqTej7B550SOgEfsIkVC/7P7wpvgpEtn28Ze6l5VEiksS4Tmaolhkk36kO2qODasM1D
	 TMWkSDjNUchHGZJj2AYMBEkECNt1T/tRYFJf1eTP5RlMbevNDVhbRjJ5VqZbQ5CwMOKix
	 /oL1K6kzQJpCRkR7KETixLpLeKxIew9EAQfeq0/gaNOgIpSudcUJcc+Zk7gnTuP01Tnq3
	 fAyXNt1t8ZnV2khLGJXmO7qDawpqle8KWqMRMbGbNnWYpWj2glBvh1JFWRbtzNNVTYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="KcFy/mYE";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UzU1a5CM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E2B606A687
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E2B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=KcFy/mYE;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UzU1a5CM
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=Q3j7tyUEf13v+yLFxz/t1WtiKUOJUXvvHdsHAuzZGFTqfvKaEC/ivHB2I5Eczgj2W8Pr4EQ97i
	  u78q3Zo9W+zbxCPMp8aIWCfeZjcUjErb50G6igls5jFMbl+KslDWDU/gGfVWRTSNewNTTEWkgM
	  pO25gaKS6E8nfRLCACq3/PiJvuL69isELtdaBH4n43BV0UtNRyMsUccWcrzgjmN2Y1Vy1ngNnQ
	  UNbNfLTtX1PvUF9hGmEvzZQCCClotVcG3MwahlCgyaVK9Zs4TAvjhdc8Q79W+mMyUGJ7XFVMdD
	  B57xAYz53KGqDKiDXK/U038p2UnnHgAeH4qxfQpnJt1TAQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=b4MMRoXVDSZxQ40OIrZuBg8bqe2qX6eRMGcdMV6FbDo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=ntYIRvxfIKigKm186pk5QIEkXZm4R7psPYIMBRNgaS5Awg6DPvkN7yXh0Bl04a71AaEVagUl1T
	  OeIxhPa9l2bHF/urmyL8zCcQaE+TlM9qqpftslox9Ysj7rfJ12tFrZJho+fbUSlT7jOLOqi5y6
	  rk0V1aiXVNO+GhOqx+5Nu5AfPhm8SuDwgufkLopgy4gpDBYAwQfbF3zDQHvZ2z1GJLBrBwhsHv
	  ZWP/I9htuBB06vx6ej9qB0i3VdD+ALLtUSbdeJg4r+of6yRT6qI8HiyXKJPFaOHLyQVoAO8ZUM
	  O8ISt5ehj0MwWHXOKpGeEHrZVvh/LtpYYchq1YtoZVYmlw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=; b=KcFy/mYEIkQKC0l+EeOM8koi5+
	stOeTlDWJIjN2d9yoDJkvJX6pMZhYBC6acNJWQFcQnIhmwdTiupCoKbE3JHG3mA8uOv+aImjjjGtj
	MoFXaUAPj0Nd5hYVWKhnnn6Dtyeq18dEniwpgddnWgcL6LmsAuEjO4CgVsErqSxAO+mE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82O-00000006j2n-3wPY
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=N58h0fL73J3dRw3RKmttzKVkltw3FKkQewG6N/YWhd0=; b=UzU1a5CMBJLXsH6+X/ZK2TAK7e
	ynQ++EU4a9C+HXXZuAIDi9KV5o+TykILuygYGsywhIA17uhj5lVQQeUsurupEY6T4/T0zqg0v5d47
	8CnqJj3gpPgqh+A6SfZmBa4ThaMEbK7xVpku0St/YonvSPpKg7r6fgzH7n+4zElxn8Gg=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-2BV4;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:01 +0100
Subject: [PATCH 6/9] spi: virtio: simplify transfer_one return path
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-6-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675; i=francesco@valla.it;
 h=from:subject:message-id; bh=b4MMRoXVDSZxQ40OIrZuBg8bqe2qX6eRMGcdMV6FbDo=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbznzt/SYOM5uknO67Xm++2rvzmttt5+4JiH08+l7
 hvPa4erd5SyMIhxMciKKbKErLtxb89c829pGxgfwcxhZQIZwsDFKQATOejC8E8jcSPHLpE8jqWn
 vO5cZVzUEfXi6WVP91uBe+Xmcb1J9F3EyLDj9PHUi8+zuhvSk5Iag6NqOqatiL/lvVy2OSpgCt8
 Pb04A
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
X-SGantispam-id: 22f6bff310122600d3a40593ca209c4d
X-AntiAbuse: ID - 22f6bff310122600d3a40593ca209c4d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82O-00000006j2n-3wPY-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The SPI framework already sets ctrl->cur_msg->status to the return error
code when the transfer of a single message fails as part of
spi_transfer_one_message(); remove the same assignment in the driver and
drop the corresponding goto label.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 18c01f51cf43..de27f62c9027 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -209,7 +209,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 
 	ret = virtio_spi_set_delays(th, spi, xfer);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
@@ -238,7 +238,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	ret = virtqueue_add_sgs(priv->vq, sgs, outcnt, incnt, spi_req,
 				GFP_KERNEL);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Simple implementation: There can be only one transfer in flight */
 	virtqueue_kick(priv->vq);
@@ -250,21 +250,13 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	case VIRTIO_SPI_TRANS_OK:
 		break;
 	case VIRTIO_SPI_PARAM_ERR:
-		ret = -EINVAL;
-		break;
+		return -EINVAL;
 	case VIRTIO_SPI_TRANS_ERR:
-		ret = -EIO;
-		break;
 	default:
-		ret = -EIO;
-		break;
+		return -EIO;
 	}
 
-msg_done:
-	if (ret)
-		ctrl->cur_msg->status = ret;
-
-	return ret;
+	return 0;
 }
 
 static void virtio_spi_read_config(struct virtio_device *vdev)

-- 
2.56.1

