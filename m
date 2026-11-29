Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.56.87.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795983793;
	b=ccqImRw8btEvqDAz+9FEy02xNYCEH59iPp/C3EGOiUBxObO0ltmtGjqYjuS3RQqCkzOb
	 p2ZMmLanqYhl/aoXkuUqcpvC3hPiMDIm3SG28tn2k5Nf4N/VPpBS1te7M3Czlf6Z1jGRM
	 KOe5/IQBnHuqp+yCu6dOu9I5c7ES9UAUHT0QmtyDECyQ7CwdmSiwqPtlGXcHASyFVRTfi
	 2CTiyQVWhCi3Gy/uS26PlVxt8kmqYioT4PXrTcx/fRoRzsMTrJ1LOqkjtdGl9lnJyPbRL
	 1F+rdKjevC7+4M2Q7tU+ALEnT9Imn4P2yW7E45gXNGWMS2TyqNf86zbCmcTLP2lgr4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983793;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=;
	b=Dtm5juYIQDWxPeBrMvkldspcly8Had+m2ReBfGaq1NxjDDdP3ngpfXgl1sL49mATQJS4
	 9l5xSlscNfwNxuicgbbr3z4pIFtLD7lCzeSOWUqXW93uuCW8Z78bC579Jp1smNW8QYryW
	 ld/6xDGMSrfT/QZ8DH7RlNkYogN1GTCR9qCbjaz5DupJqGzzGrlzQqPj7KHrt1bbi/QJW
	 YrT4x3ybNKMo5DIp/nPWcqJLjAbtZHZHN4bC69ewwpg0jEg834PzjEW5mOr1yZl3PCwLz
	 UQonFkSQgt57Fm5sby3miXYDYHwGRcnHGV/f2XGqH3PM4whQGO783RiQgCh+KA3M0wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=OZy753iG;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=uOdqfw+h;
	arc=fail smtp.remote-ip=185.56.87.12
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857B606A31C;
	Sun, 29 Nov 2026 20:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9857B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=OZy753iG;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=uOdqfw+h
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795983792;
	 b=ojwo+YmKoLk6pZORr6msG1XJsu66VgtrVe3pUIRkKxJDAEpUePQv/XJFzS4yKqdzb0pk4jM+vy
	  JjspWpOQx4EK87y3DwQf+V0TLdtOMWVYd3gddB4BgmcL5xnq+FWsz/cv+bRsBxSnV0LCQxORZE
	  uPneen9L/3jdlRDYyEYLbeHNaOruuOwPfaUEX7vrN0xF2ESrqRK2foRaNEhmtnN2y3PYEMBXbL
	  RLBI3as2LObk+kbwRJiw4vOmirJfa1XAetB8koayFwF6ZhUj2vKzH0tWo3aA8WAOl2FTUddxr6
	  Qpy6zEiBplD67hvzb0jINVgU5nzgQ0JF0EozXY6iZ1KH8A==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795983792;
	bh=TNWyxD/D05PkMYtiZdauOOeufi278+mbQoiDrwSSHA4=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=NZP1xoZEqwG2tctUiCsIT81RFJiYS2TWSQeGE6+3yqWYvWawNxYHY+IorBW92WooCHUgvAtKJD
	  LsnvXpz+TXOeQgW/4ZhUEIThjqxOwy7ZPiLn25P0A+HuMSB8aaBGO327rQyMKYjej2YILJnhfD
	  u4WpBCkmQ32yTHIlCh2FGXVyVIArQRHin3jMKV0+G1bCrpfHEt2L1M2ewJ+HU0bfCpeO3JfxWC
	  EzimEP1v046en4xo316e681ZjJ8YtGhovvojarRZQ+b4PXiwQQKzDv4WdbsmjBKgf6RfVcP1pu
	  Qf6WeNlDHte6inrV3WgEU8LRTe3jhcJA08plarUSorzGgQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=; b=OZy753iGCsg/Ke4iVPGrOYa+UV
	Xv9zgwRAZx8PUsX+H+roYe+FUyri6K3HOMBc69zse2I/l46xElW1/kKrwGskY82gLkGjd4paL4TaA
	VazSDfZPLKSjf70jKxeGE4urlkkxiJjuOIheBJUJvZEbQ108DXdZvvn6yQENViNRMPew=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlQO-0000000FiSR-3MB9;
	Sun, 29 Nov 2026 20:23:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=; b=uOdqfw+hD/cll1gMilqe2081Tf
	rfW4XFjSnbLs9M4ndxCAsTxG9l347Tozb1uBzkT09raqQv/GA4FblP5nBLR2skzto4TdYCYHvaxK7
	GZb1QgK9H/6+nf3qhyHVEBzYFbPzG21C661bskpeDw+8YaZRoq8K4GFw09If4HJ/QgSo=;
Received: from [79.28.115.6] (port=62122 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlQK-00000000Lgi-0Oc5;
	Sun, 29 Nov 2026 20:23:00 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sun, 29 Nov 2026 21:22:06 +0100
Subject: [PATCH] spi: virtio: move freeze/restore callbacks to
 virtio_driver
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
Message-Id: <20261129-spi-virtio-restore-fix-v1-1-97e99be95d24@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0wURv0KtKF0WkdF0ZmUhHEu
 xvt8nvw/gOUhEmhzQ4Q2lg5LAkmz2CY+uVLyGMy2MK+jLEN6sq4sUQOKKQxCOGHd6zHqnbONd6
 XBaTzKpTmJ9y9/9afn2mIdw3O8wJmoDizegAAAA==
X-Change-ID: 20261129-spi-virtio-restore-fix-5d457779bb30
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3543; i=francesco@valla.it;
 h=from:subject:message-id; bh=TNWyxD/D05PkMYtiZdauOOeufi278+mbQoiDrwSSHA4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNk8nfPkuspkXR62yur/mF8/ZcoBtkdFE0038j5RY848n
 31jvtjmjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiytMZ/imnXD+fVcBUv9Al
 p/XXm4Ssa1fU7J6u2MS76L9iRLetZAsjw6vFMmtO9BtxSQe77bwmU8FkPHtNzzafWvni7VHX9PY
 cYwQA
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
X-SGantispam-id: 561fd9fd7ed7d4ee1cdae2f13780d14f
X-AntiAbuse: ID - 561fd9fd7ed7d4ee1cdae2f13780d14f
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXlQO-0000000FiSR-3MB9-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

A virtio driver needs to route its freeze and restore callbacks through
the virtio framework rather than generic pm, or the restore callbacks
from its parent (that runs before the driver's) will mark the driver
ready before it can re-create its virtqueues, leading to a dead
communication and violating the virtio specification. At driver side,
this also leads to a hang at first SPI transaction after resume.

Move the freeze/restore operations to the corresponding virtio_driver
callbacks, so that the virtio core takes care of them. This aligns
the SPI driver to what other virtio drivers are doing.

In the restore callback, call virtio_device_ready() before resuming the
SPI controller; in this way, the device is correctly notified of the
readiness before any request can arrive from the driver.

Behavior reproduced and fix tested on QEMU.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 2eeb79ff5aa2..c163cfb74910 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -365,37 +365,38 @@ static void virtio_spi_remove(struct virtio_device *vdev)
 	virtio_spi_del_vq(vdev);
 }
 
-static int virtio_spi_freeze(struct device *dev)
+static int virtio_spi_freeze(struct virtio_device *vdev)
 {
-	struct spi_controller *ctrl = dev_get_drvdata(dev);
-	struct virtio_device *vdev = dev_to_virtio(dev);
+	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
 	int ret;
 
 	ret = spi_controller_suspend(ctrl);
 	if (ret) {
-		dev_warn(dev, "cannot suspend controller (%d)\n", ret);
+		dev_warn(&vdev->dev, "cannot suspend controller (%d)\n", ret);
 		return ret;
 	}
 
 	virtio_spi_del_vq(vdev);
+
 	return 0;
 }
 
-static int virtio_spi_restore(struct device *dev)
+static int virtio_spi_restore(struct virtio_device *vdev)
 {
-	struct spi_controller *ctrl = dev_get_drvdata(dev);
-	struct virtio_device *vdev = dev_to_virtio(dev);
+	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
 	int ret;
 
 	ret = virtio_spi_find_vqs(vdev->priv);
 	if (ret) {
-		dev_err(dev, "problem starting vqueue (%d)\n", ret);
+		dev_err(&vdev->dev, "problem starting vqueue (%d)\n", ret);
 		return ret;
 	}
 
+	virtio_device_ready(vdev);
+
 	ret = spi_controller_resume(ctrl);
 	if (ret)
-		dev_err(dev, "problem resuming controller (%d)\n", ret);
+		dev_err(&vdev->dev, "problem resuming controller (%d)\n", ret);
 
 	return ret;
 }
@@ -406,19 +407,15 @@ static struct virtio_device_id virtio_spi_id_table[] = {
 };
 MODULE_DEVICE_TABLE(virtio, virtio_spi_id_table);
 
-static const struct dev_pm_ops virtio_spi_pm_ops = {
-	.freeze = pm_sleep_ptr(virtio_spi_freeze),
-	.restore = pm_sleep_ptr(virtio_spi_restore),
-};
-
 static struct virtio_driver virtio_spi_driver = {
 	.driver = {
 		.name = KBUILD_MODNAME,
-		.pm = &virtio_spi_pm_ops,
 	},
 	.id_table = virtio_spi_id_table,
 	.probe = virtio_spi_probe,
 	.remove = virtio_spi_remove,
+	.freeze = pm_sleep_ptr(virtio_spi_freeze),
+	.restore = pm_sleep_ptr(virtio_spi_restore),
 };
 module_virtio_driver(virtio_spi_driver);
 

---
base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
change-id: 20261129-spi-virtio-restore-fix-5d457779bb30

Best regards,
--  
Francesco Valla <francesco@valla.it>

