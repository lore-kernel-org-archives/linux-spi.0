Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980413;
	b=EKdlyhAqjh639dVrqv5fhfys6B06pHXl7XJfvGCRIEX4+k50Lv34VYk4xWr3U2pmyAkU
	 02hZqBAHOYIrNUNsDuIfeZbi0E+5nXltxF3Oiyi0f3Yis4JSf984HhblC/2bHlK5V3gAj
	 aoDxRTrEKQrPDbWtprRl4yRSIT0fZ7V5H41khxLhBiu54aakEB3heizb9JFDvZl4D1P7k
	 aEaaMS4ZLlNzrFUrkxMtxBte93We8Pxi/4JKPLkFET/B6U92hq+5/HGYkckVEep0CjfUd
	 HzYtcxLyz2TqlT4Osa+banA4Q0jA8EGDbyrNKVE9pCgIyHbA7R+n8Srp4e2VXZqElZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HfRLqwple20fY0SfoUvL4cAc3S7uDVrKNFCduzF528I=;
	b=wYxkL+0lY363ILbKUkQInLxv0Qom8PHEbNQRg+1P7rDFRC7oPuu3YNNkMji1Ci0pMy8J
	 I4DJhMeZ5ogTru1vzanElg3JCct2uOTCCdNdyA9TFuZoYY/vGdcdI7P3OFVQz+DIvvS/g
	 OLPaPQmvHaRaRNNgDT2cS2qNoaVOsrpe3ilZeCYJbbM9vhV5VMS4sO7Rnk8+HMymJBBeU
	 KXcp19DmJ1Wh2W1/pXdw5D7QInHcf0W1STZHx1ekSd+pA/PjZKjJ16A21d2+UM6b6Cxmh
	 SOM0lxcr+glXdL3Rsmz7Y+WOiSYcp3Vn3agovRiNr4LQlA8g+NO6aBavgSLCD8+bQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhY2gBex;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77489606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77489606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhY2gBex
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so9087720e87.0
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 11:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980412; x=1796585212; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HfRLqwple20fY0SfoUvL4cAc3S7uDVrKNFCduzF528I=;
        b=ZhY2gBexUdsteACMSv8F4tDZ4Mi7zoT/VVhwadfrIQ+5xJcbThNTIliDhaUuNs0kLR
         wJ714B+/3VIKRhwKJRcoHRrCf/40//Vpx6+aWKBLG8HeepYW+Eu/ijo2hPOyL3hf7w2h
         Npkfk8pRDMflkN47z/95gebthZjNTrDWrGVCViVM89xglnXImEQxRZ3UNC7G3eCEbD3a
         PYgPE2ixnfKTNusOMUJAs0TtIwLcqe457hD2DOd/1A5ki14tHBFstRux0Sn/Qcm5sFx4
         lwfR8HwBp7YzA70RtQ0JNmsZJ1n1a3rxhtatnuAWQ5gnnIrPeD5r8rlLIrl2lrEe8PSy
         W1PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980412; x=1796585212;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HfRLqwple20fY0SfoUvL4cAc3S7uDVrKNFCduzF528I=;
        b=zbbHYO6UpwZYJSVqLkUxUWN6jfC17+XgnTeHnOdqH9ZK2U3ZD6uNUoDbdregFXScPs
         t36lmNvhFO3dvjUFev0N3hiafVhtAvwRyJMDRDuwXXEikvFkuwMm8BH+sPCgW/6xkEjn
         TabCzJONq7u4laRNHz8PPS88El6QHliOc5O6IjiHtX3Kx6huGCyHth11zuP8Bb5QKxBf
         EzPD7Ygw1FObNMVTwT4mthyJXcn+Zuh6B10/GXt4GRcuC/l/n8ypN4OjTyLY6mbOoz8F
         o6xqawPwYHjYcCk7McK8PJFawvO0WpGhJ8kEPqWMBFgyKPldRCqT8ZhClW8pZ684dzbG
         00rQ==
X-Gm-Message-State: APuU4Z/5GuQCkDcSlJl+U5DDVzcjFRLkXvCE87am5p2wLln++3dgkXMs
	80FZXXkGrymh+oH8k9/yT3QSmEhTqs5eEd/1wtvfo8XIRkTvzhPh4HkFsqPKHQ==
X-Gm-Gg: AZFdTZfroN8Mm7Ckxvtr+yf7N3fLq0rFtBzPSed4yVHUsQADbtbFUuG73mXkAxUokdk
	lr62ixdJlZ89QfDGqHYuDO5kALeBZrP6m5QTgch0TLCGKX3ytzchBhKBn2a3yaXGe6bopY5a0K0
	2MAbYaJgn5MyYIO2y661tt+DDcSI8vVxeRd5cSBJpcehQF93Z/FiQOBP9d7sHsZzlRder+dlblT
	W8sKtzq77RILY+nyMIk28fSP0O5uhkfGLSQ+kMifq7MQQq2/QHoBjMeEAGyO4mMw4pCaBAksxCG
	ZWyEd+YVDnBDooyb+yBcP5wJF6W1Ouysd0gdMlQUd1XmM75661enNx4cBD6aSDy7WiymCPah50K
	h8IxnUJ+6mNAz89USw2UfhcNJYmts0Rl/dZesBjGsb3uQ0gzoQ/8QGrWcPIqZnJOxfQZyUPjnDH
	dclmq48oUVORpxg1shb3kSs8wr4TMxU+sav/ndttZoTkPjLYckNu7/5I8RaZ62TIRGcYuKU1HGm
	C3+yMispyG0kaO0zir2voLUDljwu5ROThqvfMPW4yQ2rGXjQ1xfim0+LNEQVerrT2AZP0a5LvvL
	xZiu8zWXLAkfqf1G9EGZ2a5dvzGO5w==
X-Received: by 2002:a05:6512:350d:b0:5c3:371f:fb38 with SMTP id 2adb3069b0e04-5c3371ffb71mr2621068e87.1.1795980411550;
        Sun, 29 Nov 2026 11:26:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:26:51 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH] spi: pci1xxxx: Abort suspend when an SPI queue fails to stop
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033436.2.1173770915388682869.pattern-ext-051.1@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The driver's per-transfer wait can finish while the SPI core still has
queued work. If the queue fails to drain, spi_controller_suspend()
returns -EBUSY. The driver ignores the error, applies a mask that can
suppress SPI completion interrupts, and reports success to PCI PM.

Stop all queues before saving configuration or applying suspend masks.
If any stop fails, resume the attempted hosts in reverse order and
return the original error to PCI PM. Include the failed host because
the SPI core marks it suspended even when its queue remains running.
The resume helper clears that flag before attempting to start the queue.

Reviewed the success and rollback
paths, passed git diff --check and checkpatch.pl, and built the x86-64
driver object with CONFIG_PM_SLEEP enabled and disabled. No runtime or
hardware reproduction was performed.

Fixes: 7ba63521a1e9 ("spi: microchip: pci1xxxx: Add suspend and resume support for PCI1XXXX SPI driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/spi/spi-pci1xxxx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed823ab..67a5ef50151a6 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -1061,7 +1061,8 @@ static int pci1xxxx_spi_suspend(struct device *dev)
 	struct pci1xxxx_spi *spi_ptr = dev_get_drvdata(dev);
 	struct pci1xxxx_spi_internal *spi_sub_ptr;
 	u32 reg1 = SPI_SUSPEND_CONFIG;
-	u8 iter;
+	int iter;
+	int ret;
 
 	for (iter = 0; iter < spi_ptr->total_hw_instances; iter++) {
 		spi_sub_ptr = spi_ptr->spi_int[iter];
@@ -1069,14 +1070,28 @@ static int pci1xxxx_spi_suspend(struct device *dev)
 		while (spi_sub_ptr->spi_xfer_in_progress)
 			msleep(20);
 
+		ret = spi_controller_suspend(spi_sub_ptr->spi_host);
+		if (ret)
+			goto resume_hosts;
+	}
+
+	for (iter = 0; iter < spi_ptr->total_hw_instances; iter++) {
+		spi_sub_ptr = spi_ptr->spi_int[iter];
+
 		/* Store existing config before suspend */
 		store_restore_config(spi_ptr, spi_sub_ptr, iter, 1);
-		spi_controller_suspend(spi_sub_ptr->spi_host);
 		writel(reg1, spi_ptr->reg_base +
 		       SPI_MST_EVENT_MASK_REG_OFFSET(iter));
 	}
 
 	return 0;
+
+resume_hosts:
+	/* Include the failed host to clear its suspended flag. */
+	for (; iter >= 0; iter--)
+		spi_controller_resume(spi_ptr->spi_int[iter]->spi_host);
+
+	return ret;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(spi_pm_ops, pci1xxxx_spi_suspend,
-- 
2.34.1
