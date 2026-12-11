Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=JLAJtTZXTCBw7tocwu6ZvcYWPZhtm9zFMyTe/4dNmIaEbKL8nKdVlGFNq9vuyMizkuTD
	 88NYgCql6GNB8pTYrvGbnZ/pYAgpoBNqxumjTyPHvE2com6h+6c45sHACTCM5Z6NC5X+G
	 WPw7f/QTG6DwREwm5XKrNoia5Nbc+32mz0KdgWtH4gepwB6rSqOufyLGphOPDo+HUNRKc
	 /B/K+LS37grRInWhamWKXW2+Asx79IuvVN3Iwh9Cnn6T0Q4lrnqlaQZEXUk8Z3156IiGM
	 Oj6fcHJk+8cNloUi4fr24aN4epy4dU5AoeK8VRaeU13YsZrmbvKKDdts9bpK5FxG3AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=;
	b=lzHKzl/Me0IAGXtAKRd3PVdsorbhHIAYnQUM5rc9E9isPF/X44l15uygbvbpN0x9dWV4
	 LhLbCKWpM1x6dlE43RwZZJlt9AG9Jm61LIqgqz7bCrotYGF039DOZVPcPS1CAXQFTONnL
	 ghfp70nJzedGuqeSr3zUdhdOO0GPBBsBj0VmPYE5XX02c+1LSJpLoddMJR7iWV2vRuS8d
	 Zqb8R8M4T4RBtaFUoSyeC7s8J+8rgeqs97PGXTG0o79DvlBPZ5HgFxneQRbdxx7xGx7pG
	 l5J3Tj7rRA/4jST48DZBacp0JucwJa6nSanhJtvwwi4FzzP/en8DfT4Raxyk3qrvTEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=cE3QLZkj;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=ozFZpOqk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CF1606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=cE3QLZkj;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=ozFZpOqk
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=tvRve71gabYs+/iFEQ91V3rfdj9Wtd76Ono2xExi/bZ/mEpHdTStSe0oiY4ZV8ITMzl8OE41bC
	  VSiYa7o/4SSA2IBDpkZVK8NUvBKKWHw68YGfEmXXZXDPAqvzaNu2/85pEV6wuZa/coGK7+HXd4
	  xvtB25w+5Y/hyiqlo1GMh+/LpKYR1K10/QNCmpvuhnPf+pGKMv0ZxdidqjkTp4y8g24JMxSi4o
	  Qt2MTEYiA34d1XWLA9uTT5T+fGBVugmZnN3Ek5Gq1VQAZw2GyX3aXITa6d4wHgJcDLT6aemgMa
	  4lkaCDL/P3gtwWZIztV78ZNG602l4Y5l6HCfH3SGSylNbw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=WYtPj/xvTFCI8QRyeykTht4QDeSEeJinyXrfOENsDe4=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=vqWYGOpc4dJo1DM2rTOmwQRHl4aGfM60Q1VjUOFRa0rGfY+ZEwJRS+BkLfDLuQMf5qccLnEpv5
	  Yv6RCiicrTYz/Q3mtdBbKVTGdHbyPwdlMDiVPA1jU5ySj5TkYwl3j3si7qDZa/PoP9mwU82CKZ
	  eRWJzq/DOa3k8oGfCFucYm548Vit/H1iUxP9va68vXf2PscXUOBUhFondVabSn91aZCQNJ8l9l
	  QpkxVlzG/XBe8ciyBUYlYFp0NuLYidxPXEbYOMMCLHf/iocXMrUitnLyKzFBleklyWVjl94pVm
	  on/2jcnnqATCZqhXeIuti4W1Z5n0unBDROZXYS7OfSLNPQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=; b=cE3QLZkjY5HHbnbJr5nYWlQmzp
	gx8swL92pIHHVe7zuSk5eW2NN/IN9b3bWXXhVshhUv0Vev9cL+yqnonJ2mv0XB0W3JKQvbGcHbMhP
	vfYChxvF0SYbi3+Wq4VI8tBAxwvxr2RR/Uwoe6AMlDKRzrfBYuVX2KIDan6ALq56BbMA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-0000000553x-3EKX
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 21:20:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=; b=ozFZpOqkjT+3ENrRXZDi0Tc3Cw
	tXJpTUiAAPpELPzGJVbawoggtcZjEVrQ7fCuvp/B1ddKjM89NXNsoiVlyfunC/kxpa52xJU/yTLVG
	Xnx+WWpST9YrzOHtUozYd0kO4SqrwXjd4kk0cnsas1ByCsIrz7y39gBY8qwpcfX2jtC4=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82L-00000000AG6-2FiB;
	Fri, 11 Dec 2026 21:20:17 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:04 +0100
Subject: [PATCH 9/9] spi: virtio: rework private data management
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-9-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3303; i=francesco@valla.it;
 h=from:subject:message-id; bh=WYtPj/xvTFCI8QRyeykTht4QDeSEeJinyXrfOENsDe4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbwClf/lzk04ebXAanfxV97kA/Mdz/9x/x7L/krLJ
 6en9SZXRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRCcoM/2tveRrEPoxgnp3b
 d0J/q+67sPiaY/LBv7fnX8158VHijwsjw9YWQQnfM0lzbMzfrnA5+EzW97dYu+e+LJ0j/+7e+Gm
 gygkA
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
X-SGantispam-id: 738afd76789ed6ef952a04a3708adac3
X-AntiAbuse: ID - 738afd76789ed6ef952a04a3708adac3
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-0000000553x-3EKX-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The private data for the driver (i.e., struct virtio_spi_priv) is
allocated along with the SPI controller, but then it's accessed both
through spi_controller_get_devdata() and vdev->priv. Moreover, it
contains a vdev pointer that has a single user.

Restrict the access path to priv to spi_controller_get_devdata() and
remove its vdev member. The only user of the latter is
virtio_spi_find_vqs(), which is called only in contexts where vdev is
directly accessible.

While at it, rename virtio_spi_find_vqs() to virtio_spi_find_vq(), since
it searches for a single queue and already has a virtio_spi_del_vq()
counterpart.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 32 ++++++++++++--------------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index cfcbea8373d2..6e9a0e857889 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -33,8 +33,6 @@ struct virtio_spi_req {
 };
 
 struct virtio_spi_priv {
-	/* The virtio device we're associated with */
-	struct virtio_device *vdev;
 	/* Pointer to the virtqueue */
 	struct virtqueue *vq;
 };
@@ -310,18 +308,12 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 			&ctrl->max_speed_hz);
 }
 
-static int virtio_spi_find_vqs(struct virtio_spi_priv *priv)
+static struct virtqueue *virtio_spi_find_vq(struct virtio_device *vdev)
 {
-	struct virtqueue *vq;
-
-	vq = virtio_find_single_vq(priv->vdev, virtio_spi_msg_done, "spi-rq");
-	if (IS_ERR(vq))
-		return PTR_ERR(vq);
-	priv->vq = vq;
-	return 0;
+	return virtio_find_single_vq(vdev, virtio_spi_msg_done, "spi-rq");
 }
 
-/* Function must not be called before virtio_spi_find_vqs() has been run */
+/* Function must not be called before virtio_spi_find_vq() has been run */
 static void virtio_spi_del_vq(struct virtio_device *vdev)
 {
 	virtio_reset_device(vdev);
@@ -339,8 +331,6 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 		return -ENOMEM;
 
 	priv = spi_controller_get_devdata(ctrl);
-	priv->vdev = vdev;
-	vdev->priv = priv;
 
 	dev_set_drvdata(&vdev->dev, ctrl);
 
@@ -348,9 +338,10 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 
 	ctrl->transfer_one = virtio_spi_transfer_one;
 
-	ret = virtio_spi_find_vqs(priv);
-	if (ret)
-		return dev_err_probe(&vdev->dev, ret, "Cannot setup virtqueues\n");
+	priv->vq = virtio_spi_find_vq(vdev);
+	if (IS_ERR(priv->vq))
+		return dev_err_probe(&vdev->dev, PTR_ERR(priv->vq),
+				     "Cannot setup virtqueue\n");
 
 	virtio_device_ready(vdev);
 
@@ -391,12 +382,13 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
 static int virtio_spi_restore(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
+	struct virtio_spi_priv *priv = spi_controller_get_devdata(ctrl);
 	int ret;
 
-	ret = virtio_spi_find_vqs(vdev->priv);
-	if (ret) {
-		dev_err(&vdev->dev, "Cannot setup virtqueues: %pe\n", ERR_PTR(ret));
-		return ret;
+	priv->vq = virtio_spi_find_vq(vdev);
+	if (IS_ERR(priv->vq)) {
+		dev_err(&vdev->dev, "Cannot setup virtqueue: %pe\n", priv->vq);
+		return PTR_ERR(priv->vq);
 	}
 
 	virtio_device_ready(vdev);

-- 
2.56.1

