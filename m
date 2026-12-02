Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200351;
	b=RgQcB+p7Y0jcbpP47cUQSQQiKsYw5mUfHUoCxCviJ8170kxb+R/B8AA7MqMYqRweNJKz
	 PhPD2SOtrgPb74P8zTeS+D924+B7qNLQ0BJ4MW0+ixvhHnZIz1GIKMDzJgPe4HV8qLZhu
	 x3EJsr452IIXwNwxkBnXd2EV5bWNTvUMR+FtkKZ1VyIr+Qc8u3vmCWYh194wHgDdZ7mGF
	 XPoFCpKMwFyGdiyeXfHdi7GBqjGfAdATmLd2V4ipAI9vsqgV640ONjN2DpQHxqDXbvoaQ
	 RqhCHFhC97EykRksoYZrehpFzYP0Uxnb1s61FcitLilLoTWDlwNVuz0lEV7MdYdztGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200351;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WU578K+dMqTEtlph6MSVzEMkqpgJ4ta3hjWeuSnE7wk=;
	b=jF085YAoyF2NHaYlJWxSRQPheCTeZ4KM6MEkITR43WFb7Nrq775pFTIs8Xt6bWkzh1Ev
	 OgO0vZQd53b+Y4zhtEvUOQNyu6vA6GE9RUCECgjosYtrHLpE8oOe/4enLePg4EWk53Aiy
	 sRb59tR4npUxundj8/1In7AfknRg6FsUpk0EDXoBDxSirmJGh+7+FQ6UCJq8mmgsaWe5P
	 CTMYUZB4iIg8iBHG4fnT8dJdWMTS76mERXfaDiCJJ5yeELy9eLK52EAJe6kztbWgDqBgE
	 jW9G2EWYvTIZsj9Auq311GuPDLEqmrPV79D7rFJmmOsGMn16neI/biWJIuiHSWuMaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oCWbB+7S;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767C0606A31A;
	Wed,  2 Dec 2026 08:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oCWbB+7S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WU
	578K+dMqTEtlph6MSVzEMkqpgJ4ta3hjWeuSnE7wk=; b=oCWbB+7SBCri+cJlNU
	lqoYYtEMR1W7uMIIgp0GZ5NdGSyN84Xnv+liCHB4/USuddRZ2mjVShdWS2NgvAGu
	GBGencULk3f7nE4CVkfwDvyusGWpikZf0zwiZISYEn1GdLOHXLBmWADMkjh3OUjg
	B7NNQKDO5uJzMcHFhza59toyc=
Received: from ubuntu.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXUYh71w9rlXOiJQ--.34623S4;
	Wed, 02 Dec 2026 16:32:00 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: broonie@kernel.org,
	sbinding@opensource.cirrus.com,
	hansg@kernel.org
Cc: linux-spi@vger.kernel.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [RESEND PATCH] spi: Fix controller reference leak in acpi_spi_device_alloc()
Date: Wed,  2 Dec 2026 16:31:52 +0800
Message-ID: <20261202083152.1807102-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDXUYh71w9rlXOiJQ--.34623S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1UurWDXF4rGFW3tF1fWFg_yoW5KrykpF
	WftFW3AFyvgF4rGF1Fqw45GFy3CF40vw43Gws3Jw43uw4S9348XFy5Cr1Yqr15AFZ7ta1D
	ZFW2qF18CF95Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE1vVZUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC0wC0v2sP14DWSgAA33

When acpi_spi_device_alloc() is called with a NULL ctlr, it lets
acpi_spi_add_resource() look the controller up with
acpi_spi_find_controller_by_adev(). That one uses class_find_device(),
 so the controller comes back with a reference held and is stored in
 lookup.ctlr.

None of the four return paths of acpi_spi_device_alloc() drops it. The
three error paths return an ERR_PTR directly and the success path
returns the spi_device.

spi_alloc_device() does not consume that reference either. It takes
its own through spi_controller_get(), which spidev_release() puts back
when the spi_device is freed. The reference obtained by the lookup
therefore has no owner.

The controller must not be put when it was supplied by the caller, so
track whether the lookup was ours.

acpi_spi_notify() in the same file shows both halves of this. It looks
the controller up with the same helper and puts the reference itself
after handing the controller to acpi_register_spi_device(), which
calls acpi_spi_device_alloc() with that controller. The
caller-supplied case, where the function must not put.

This is reachable from serial_multi_instantiate_probe(), which calls
acpi_spi_device_alloc() with ctlr == NULL once per resource in a loop.

Found by code review.

Fixes: 87e59b36e5e2 ("spi: Support selection of the index of the ACPI Spi Resource before alloc")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 drivers/spi/spi.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index f57f8d5c0434..94c230d748bf 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -3193,11 +3193,13 @@ struct spi_device *acpi_spi_device_alloc(struct spi_controller *ctlr,
 	struct acpi_spi_lookup lookup = {};
 	struct spi_device *spi;
 	int irq = -1;
+	bool put_ctlr;
 	int ret;
 
 	if (!ctlr && index == -1)
 		return ERR_PTR(-EINVAL);
 
+	put_ctlr		= !ctlr;
 	lookup.ctlr		= ctlr;
 	lookup.device_handle	= acpi_device_handle(adev);
 	lookup.index		= index;
@@ -3206,9 +3208,11 @@ struct spi_device *acpi_spi_device_alloc(struct spi_controller *ctlr,
 	INIT_LIST_HEAD(&resource_list);
 	ret = acpi_dev_get_resources(adev, &resource_list,
 				     acpi_spi_add_resource, &lookup);
-	if (ret < 0)
+	if (ret < 0) {
 		/* Found SPI in _CRS but it points to another controller */
-		return ERR_PTR(ret);
+		spi = ERR_PTR(ret);
+		goto out_put_ctlr;
+	}
 
 	acpi_dev_free_resource_list(&resource_list);
 
@@ -3219,8 +3223,10 @@ struct spi_device *acpi_spi_device_alloc(struct spi_controller *ctlr,
 		acpi_spi_parse_apple_properties(adev, &lookup);
 	}
 
-	if (!lookup.max_speed_hz)
-		return ERR_PTR(-ENODEV);
+	if (!lookup.max_speed_hz) {
+		spi = ERR_PTR(-ENODEV);
+		goto out_put_ctlr;
+	}
 
 	/*
 	 * Only look up the IRQ once we know this is an SPI device for us.
@@ -3239,7 +3245,8 @@ struct spi_device *acpi_spi_device_alloc(struct spi_controller *ctlr,
 	if (!spi) {
 		dev_err(&lookup.ctlr->dev, "failed to allocate SPI device for %s\n",
 			dev_name(&adev->dev));
-		return ERR_PTR(-ENOMEM);
+		spi = ERR_PTR(-ENOMEM);
+		goto out_put_ctlr;
 	}
 
 	spi_set_chipselect(spi, 0, lookup.chip_select);
@@ -3255,6 +3262,10 @@ struct spi_device *acpi_spi_device_alloc(struct spi_controller *ctlr,
 	 */
 	spi->cs_index_mask	= BIT(0);
 
+out_put_ctlr:
+	if (put_ctlr && lookup.ctlr)
+		put_device(&lookup.ctlr->dev);
+
 	return spi;
 }
 EXPORT_SYMBOL_GPL(acpi_spi_device_alloc);
-- 
2.43.0

