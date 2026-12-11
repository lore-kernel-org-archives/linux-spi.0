Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032071;
	b=2Vypo+Sxhalo3Gd9iI+th4PKqF7re2c3UnE7Js2S2MQmjxRsQf/S/7+CGhKbG/TL/vud
	 dqGOOBu+I7be4tFDXSgF2IVOI3VAAtohSL8Xc7nNYmzBMI9Z8rZLaTORvXZg91y3ib8kx
	 jsjDI7skq3RHkqgymv5mPtaKoOu+lDwYWRPyQGZloeuANRm3B25YxP/CjGhA71APZs6xX
	 CzrUfFtA9UzMYV0kNfZO1kyrMGZYMajRCTV24shpoyULBJ2DvUILAePVvVH6hIdI7ZpC1
	 hHBp4c8Jp7sS0eo7G61FfzamJme3rqARuOGWS4eSKh2s71WJy0eBZTj9shRP9CqbKLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032071;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=;
	b=OA2RdDkkrRVCAnKf4SakkCHWIoRstmSw3PMyo+W/iPnpEFI87hxAtpWL3OwKtg5uEQc/
	 g91zAJs3qtxdeWOA/NuslVVmQgon/vfEl2niiLy9TT87EICacCJHoOMq82CLQHJQ6Z/kp
	 DE/kgr1gJCdRUjgB89YOoj0eBfBl1buYnRwKynSRTTkSWFEG63xA93dCd6Rr/hKycB5UW
	 YrydEXrBXSLDXkbYmjEMgt6D8WZ19xiSeu8dK3czxJ0bniZ8LmeAUdaOJDmxtaLXh345O
	 e1hirTXUrO1UxomCdLELomfZnbE8Ix8yxqAbH5xl8x2QQJ65vDDJkbl9xSC7mZzsq7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Ekl7Efzt;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HmjNZdDz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9351606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9351606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Ekl7Efzt;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HmjNZdDz
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	 b=le48VywVGY5q2FEcISNolK77Fj6+/oY2/wbL62oAIDsihoXJd/drut5Pz+2suByZickaBoXw7V
	  UOlk2OA5kwgDdbv79KFIc5zrPjohRLAwsTapsvMNaSNYtKl9mm/VBeMDI6+Iekjk9WhoYNYSXn
	  7nyg46gf2JfldZ/qwb/34PEWTB4Yg10mYLvRAuM5wWxo4/gb0lf9pzWWzujzE20oZB0+xdRgy7
	  7DFoPZNOyUPFItPdEJkCtllzJK8ZOOjKyUriUCGw+gCNXY0EvLRFAiuQjXIUbTUTs6e7HeMf74
	  YTLtAUCBEFQLNU1OaWrTzxWSaN30+dvLYQc3qk1/xqNnsw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	bh=SpR52EXmBJgbwZSDXYdPLSDt9KlGrILmrRI5dW4IAGw=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=KFpVzwinGmHVNpoIy5cxzWXlScjhS0/1c7jCfTVjmQRSqyY/Q6Mt91ZK+0fpREwuGdiigcVO5p
	  XtKXP6yhJGXmhP2P90qcSrq5gOCGwC7Ic0EgHroWcWGT8XbXJzgdLU2srmH5aNhhScGBgIPFNh
	  VZvwCKTQIr68jEV6PJBujT38/isqTmSEatN1vbPEcMKu6rgyQQojFZBjbiUQEm8D+3MwXsQLlt
	  i585WmjzH1HpRL/55QSwTFWGo2k5syxJCPT60BZKEBkBP0Rx0Is5Fn8M4IWXM30dj7V6oG6U5W
	  V7HH92EiZT1MMcTPOIZBmdURtIhQoHgA7VkEC5KkpNxJTQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=; b=Ekl7EfztXxTUaosNN5VA+TBQth
	EKsd/6ILFWRdPumjgGOBycly8PAG4w2941sNJKLaRjjmw42sVSGiEZ5YcXiCoEHYBhAPS0oIkJ+Vl
	RnpN6oYCjlqx/sdw/Xxt9di+hCV6j4QUadqoLQs14XSDq6QXgjp4vec3MH+A2tT8+EVw=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8C-00000008AAi-39wP
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=XoArW1UnHVXVJso8Vo3uracjyTOlw3hwUNoJnqxfR0w=; b=HmjNZdDzKneUXkTf4U7ee/MSQ2
	1Oci6JoGQD0I9O4rqaCU7wgA88Siezls1BRfA9Kp8Wtv85AlOq/l4Dy8RhTmfcVm/c+yp+XNLEEsi
	fr/JQeQOuCeoi6CiaH9RmEHMlRlwmx6yPtC/IQxscISTO3+PIJrZKn0z0xYdxyJbp/CM=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-000000001nt-36Jb;
	Fri, 11 Dec 2026 23:34:24 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:04 +0100
Subject: [PATCH v2 6/9] spi: virtio: simplify transfer_one return path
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-6-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675; i=francesco@valla.it;
 h=from:subject:message-id; bh=SpR52EXmBJgbwZSDXYdPLSDt9KlGrILmrRI5dW4IAGw=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVWrnx9pkP8bNbHARvq4snpd+BRN/evpl7fLRM1cy
 PdfJDq+o5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZgIFx8jwz+RC89vNDxfNGuf
 vZp6h++fu8efJf1azf3XSnvBqux/Xx8zMvR2Xfoo3rnt4/ZvzVJHU49nzoh/lmBqKXDAc43TlaX
 mj5gB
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
X-SGantispam-id: 203a518226f37a4b1b8cf221fea34ef0
X-AntiAbuse: ID - 203a518226f37a4b1b8cf221fea34ef0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8C-00000008AAi-39wP-feedback@antispam.mailspamprotection.com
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
index 8a2e5192b3ca..a41ba66cdd4a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -212,7 +212,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 
 	ret = virtio_spi_set_delays(th, spi, xfer);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
@@ -241,7 +241,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	ret = virtqueue_add_sgs(priv->vq, sgs, outcnt, incnt, spi_req,
 				GFP_KERNEL);
 	if (ret)
-		goto msg_done;
+		return ret;
 
 	/* Simple implementation: There can be only one transfer in flight */
 	virtqueue_kick(priv->vq);
@@ -253,21 +253,13 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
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

