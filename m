Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032073;
	b=rvkUlLAy/LAVbi2uNTj9jChS5gtcbVPLQ3zmIZybgFb9AHqoM06Fa/1qeup4BHc92QVS
	 pqeK3iGS3Lfwghus5SgHdfXLBZjAYTT9+NGS1u53KWSJvE4Gp6mMrsDMAOZtbJyjVVbbI
	 hx6rNs/wxrliVeCfbUXn4nNcNL5rCW5OLQZWvFGPSSnOWGDKofBLjKHZ0cMEGOizy6mqs
	 lM2qFEN/4XltXuCL0NZjLY0k2vU+Bi1KRdZ28iZ/upAwSrl/goRThe2cbgNYRLhr7JeOD
	 6W798308DsoTPjSpqMhVldJ6Vpuf5tUsltVnrx3ofDBGzayppfcH0LxgZtNV5bueh1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032073;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=dqkijKsqzbTP00oPCrluE58X0iZd8FYkD3D4oIFMIK0=;
	b=UNmCf4VtDetYZSPTQqqHMvGjnQuPJMuVUCI4ONsut4tfK74sbPqLmCAXinDJksgI+/3l
	 4dLYdLmSi/WiaE3p1MmU2Ys9AYo+ILsiv+0NHMpJp6SWaaQnW/eg/yV91tSd2aVIvqXPS
	 8CEKMWcEvNXwYAt1Tycdew6X9xbbd0OxqnWtuQmHnVvio3Yhc6BopEsJBNpqYE1l6WbI7
	 XGBadUZEYgtyvk30c6UYSJrL6aHdkMMLpTB9/DOaCggNsWTVw8zIm4sS93GHguAw5VCKP
	 BzPMQTMIBO30F9yvW+Uuv8cGZWcF5UaEJS76YOPa4vIwdU4ZZ7PlvTgQn7AGgcjH7/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=tiPhwdQi;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=MKZcphZp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.12
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA8A606A339
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA8A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=tiPhwdQi;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=MKZcphZp
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032072;
	 b=d+MCiedjRbFoKAHoa+34A0UYrXft/5VhmPWXhx9RLZUHuOCXPh84g0N/EwGC+7QMHli9FABFfF
	  cbmWec7nYZ+vvFKNweVL8qnJokVDL8mP0y3E/kLVMmpe0CQB98uq/ZhQZbFfrL1TjdfkWHzhCA
	  7BnfvuQ36OygvtK8McZhrJ1JcKSb1UtG0xU7ft7JW7jbE29TOiH82zTmyW7GOj5xByyo3AIw48
	  LLJfGlBzBebCFquCniCBU+P2lK3eWMg3LBMRb0bPiNmxj0Ta1wapXUg1TB1uQWuwfIwlDkkhah
	  upMiVcQzee7GGEwPKiWojwLldOeaLisHadSgsuTX11AIpg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032072;
	bh=FGMmunHEZ5dctOh6Loqsvsw0FYmGJEnJ1r8W0gtz7M8=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=IiLo6Y25aKZhOrf/Pu/ogR8mufEzZqCmdayG7gSfMydmwRfMmvg6tw+gg599ikHcKulPUstdS/
	  1gZTFpNndXKP4/mFGW3O/+aIE4Dynl8izNYYSgWYRHBvGj8pAzKviyxqb77kjtKoJBjazBXjpy
	  F0fwnIB7lWHE0m5GRSKk5o1StlmUSWj4OszPPUaRKit51aB90qKgefGPSruU5H3LG8edXPHZTc
	  fV9dJITBw6oIWpWSor6vZQDuE+svTGHXPHZTxgKZh56UFe0cSGN2N9bEILE5ATOVD2aHwFodQH
	  Q5ReQKyVEYiC0zPCtYN8FM+RAWf3fUxWKQxFv9sai/eBqQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=dqkijKsqzbTP00oPCrluE58X0iZd8FYkD3D4oIFMIK0=; b=tiPhwdQiQlVLs3ihjfjxHXnmex
	v3ZQmvJrwp+XsDwLt8EGbhikKAL/lBRCkhDkQOUWoNML39ublKFcOgwcgOM85KcQ85XzX3CC6XiX7
	TeV73d5hsDb3aMqOdQTPKUhU2zxeSHVRkx4rV1hTnLmp7885aWcIuCe3nFVfvjYzoAHY=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8E-00000008ABT-0lQU
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=dqkijKsqzbTP00oPCrluE58X0iZd8FYkD3D4oIFMIK0=; b=MKZcphZpKpqSTFIAfZfMyBZkYN
	B7rNb81rsXLxqkOYFo4kbgsdeTmIlBZcL66B3Ukq6Ou4QqI9g/+Xd0NC8Suxq0YZpg9cWHI5M1Qs+
	9Gw0uhzGOBF6TcvhDOSeDtibKzaRu0twb/d4qwW1ytNZPIu6rcpqaAYTYH+V7wFjdNN4=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8A-000000001nt-0EGK;
	Fri, 11 Dec 2026 23:34:26 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:07 +0100
Subject: [PATCH v2 9/9] spi: virtio: rework private data management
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-9-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3303; i=francesco@valla.it;
 h=from:subject:message-id; bh=FGMmunHEZ5dctOh6Loqsvsw0FYmGJEnJ1r8W0gtz7M8=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHdUHTsSpqQnvLWavLfv8eVron5+RxS9X/HOIOrDv8
 KH208fqOkpZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJHORkZHie7tt8Qelh+PGT
 lT/jpQpd3hat7PLvDT6j3eLlJhtyvY/hn9X+pUG7Js9mdTx08evvlBfL7zPzyiz9e4ZHys1owab
 9F3kB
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
X-SGantispam-id: 15b0269ed4826e50388a97eb86c2c5fb
X-AntiAbuse: ID - 15b0269ed4826e50388a97eb86c2c5fb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8E-00000008ABT-0lQU-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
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
index f5c3ad802b0c..76d73d4a696e 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -36,8 +36,6 @@ struct virtio_spi_req {
 };
 
 struct virtio_spi_priv {
-	/* The virtio device we're associated with */
-	struct virtio_device *vdev;
 	/* Pointer to the virtqueue */
 	struct virtqueue *vq;
 };
@@ -313,18 +311,12 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
@@ -342,8 +334,6 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 		return -ENOMEM;
 
 	priv = spi_controller_get_devdata(ctrl);
-	priv->vdev = vdev;
-	vdev->priv = priv;
 
 	dev_set_drvdata(&vdev->dev, ctrl);
 
@@ -351,9 +341,10 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 
 	ctrl->transfer_one = virtio_spi_transfer_one;
 
-	ret = virtio_spi_find_vqs(priv);
-	if (ret)
-		return dev_err_probe(&vdev->dev, ret, "Cannot setup virtqueues\n");
+	priv->vq = virtio_spi_find_vq(vdev);
+	if (IS_ERR(priv->vq))
+		return dev_err_probe(&vdev->dev, PTR_ERR(priv->vq),
+				     "Cannot setup virtqueue\n");
 
 	virtio_device_ready(vdev);
 
@@ -394,12 +385,13 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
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

