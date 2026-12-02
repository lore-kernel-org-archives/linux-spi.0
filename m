Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244055;
	b=P97v70G323EZmcZGWEgWnB4bFB2X/SEA80W93DhushhbWyvowftbvb8R77ftMDRtAlVr
	 b/HLml4qikSkmvdiaaDZ6gdlmaJ51NPXtB+oXxc2C2q/VL37VeInOvySbntVDmzefhtNQ
	 4mE5+Zo9rXqpPpCZHiz/X14QKvETUdQAILSwlXgbTMEq8vuyTimy1ZPyMGXe0YAsnzgE3
	 Q31KU09Kn1YRisPEEY6YHn87T0iPnLQUJrZEV8JhYLiPzy6gJ9Fi6ZHUOB2vKD8xhWvhi
	 eUWxcF+WFL515rlb0eq+1d+Hp0cb07WbLOp4lOsyeJMqlxfDlT5sBXu0WRhUiDSxFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
	b=xmqiKenJKNXxzETArk44IAMMcpVCuRbm0LiMTh9r/sgGzZmyEPHj/1fRVivw6G4E8nit
	 HDAuPnMKbZMro5aFWkgP/fttvxA8cwP0W+3JY37ZEVVdHQDUKiG6OumbAIksrmSXzbpFN
	 B8XARDU0XZBVL/W7ALMli7k4W4a0xBnr5vYTIqdheDGzB7ygUar4/auFGtVtDJpbd0SI7
	 2WwplLK+0xJq0YvsPWtHRS3h0vdgAa/kaGRJIhSUtNAbGcTKVwwASbr9LCWjLTVUaB02D
	 HwgbzsjRoUg7fnuPIlS5YhhuY0jA+HdWj+yUnq9b+4BVgFzqw5H5YlaFBpSAlEgWrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzLKWCMS;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAA8606A686
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAA8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzLKWCMS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so95380925e9.0
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244053; x=1796848853; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=OzLKWCMSvVzeiBJBca9KH/s6BPq2iqbLQbVeINkSLlGEdD+pxsKkp1+K/LBBtn+RC6
         pRQ1Ap7qTCqMMkD902JET0kOxIE3+lKtLoCl+BgwqAlStzVRiIBkdyvOUh7GthGb5nhX
         If13ictgWlK82pcgZ8CrJw5K6CpzAoFR0oMlyrwfRLaqUJyBg4aPJOxJGJtjgn+084CZ
         Nvr49AC/9uDkmFPga1AhPx7YcjaWjLJpfOgrrm4o5LaV0VkXCijwzvrpVg2QIyz8s2HM
         Gz41ox4bQoS2Bvxd9RQKDxCFXH3PBhctk9LfdDzdbCdQ60lM/HRZ42IBrw7r+qR1KZwG
         F+IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244053; x=1796848853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=SnCmekVWp/9M7HtlKWYQtLJPYh5b7YlkcVXucMWdeVWVFxyT2It42Xh0UzXIHUYugV
         MQqdzwdKHldU0tBSuU75JBlaJyzXfcRasBA2SsmxL0cghq9LsOhjJWC5UhKy8blf49il
         aNZg9SwsClGij8JEIdEIe16qpk8or2WFGO6r+l7rd/DHXi3tPDoRpw0f9H4QTbjjFCV1
         4XZQjm4lZb2ZRhaTh16G2a+NqYOTC6+3GB0209FvRipEUTN8FRZh5LpeaHmYICIfYnKT
         o9t0x/NJ7nMYmrMRFF17KjHl71CnXQppXHGV9/GbeuLwI+jEkpZH7EObngJ7tvHlvQ9A
         lfCw==
X-Forwarded-Encrypted: i=1; AL+hErF6Sw45xy016PxJk56uxrKSED6PQYm7VXOmM4PEZBdPHICXkDrv4hhHJend6Et/jodHvt0Som6CT1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yYsAxlI4JvT6R3MwCV48LUfS+HwrlByxywuutoogliGUPxfZ/
	EU9k92VwurU09JYHs8/hV92qE567/ewCiuSSSxo+5HTz3HJLBPLHv9mp
X-Gm-Gg: AZFdTZen8rIECor7UnRlbqKFyiuJbNIgwe+C7xvyHWEdhYzZNAF924cNWh8+wI/WH5Y
	BYMWEKM39lkW73axLi3ucUFj2c689T+V9swcmTHdNJGn4DQi11khb6rtUzdWqDajw1/CbDZnzag
	wINzvtd1RhjswJYLJpom83/qmYKopJCgtSRH1iKx4Y5aVg+viKNy7vBhy5L0VbRCqPPqMSWZre5
	E2EObsi2o11fjDMvof0wsaX0WDGnoBatrmVxsOEZefithnaPdrS+diyc21DAfHYe5yRZ1uVF9Wt
	vcFcCndycSQMLGiUujLodk3aNbWq/9l5AVFyt1GxRmSuyXSpWy15FmCBuO+PrM2Wnm8mT6lXNYy
	/YwsvwGMlASepSLa04Bh+O9lzI4DPtt4LxyY+2q5GZItpThTGGZ5LVlryJ2wpOJRAoxolCSqTjn
	DmacbIkcdwBeE4monK3RQ4+u3BgPLj17nOHkyqw8BvnZtAdvIixCBMlyA290GyL+VfQjOnLXpBN
	NEQRfkqHWdOQOaM9SIozcsjEGZiAinCL8TwKcoR/kn/vyS+Z4KpKCvNgiLVw+I5a6yT2MMybw9T
	7maehinidhnqvcthUffNlibGyA52Z4tQl+JpC4tD5bRuTc4DtFdeWMMYfLo=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr904124265e9.7.1796244053473;
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:37 +0100
Subject: [PATCH v2 2/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_read() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-2-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The common function from the 'qpic_common' module provides the same
functionality as the locally implemented counterpart.

Use the common function and remove the local one in order to reduce
code duplication.

No functional changes intended.

Note: in comparison to the local version, the generic function runs
additional code when the 'nandc->props->qpic_version2' flag is not
set, but that does not affect the behaviour of the current driver,
because the respective flag is set since commit 52efc89ccf66 ("spi:
spi-qpic-snand: set 'qpic_version2' flag").

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- rework to avoid depedency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2'
---
 drivers/spi/spi-qpic-snand.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 1f5d67c9be36d..23bf86396445f 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -518,17 +518,6 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 						   read_size, is_last_read_loc);
 }
 
-static void qcom_spi_config_page_read(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_clr,
-			   NAND_ERASED_CW_DETECT_CFG, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_set,
-			   NAND_ERASED_CW_DETECT_CFG, 1,
-			   NAND_ERASED_CW_SET | NAND_BAM_NEXT_SGL);
-}
-
 static void
 qcom_spi_config_cw_read(struct qcom_nand_controller *snandc, bool use_ecc, int cw)
 {
@@ -591,7 +580,7 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	__le32 *reg = &snandc->regs->read_location0;
 	int num_cw = snandc->qspi->num_cw;
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	if (cw == (num_cw - 1)) {
 		reg = &snandc->regs->read_location_last0;
@@ -769,7 +758,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_spi_set_read_loc(snandc, raw_cw, 0, 0, ecc_cfg->cw_size, 1);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	data_size1 = mtd->writesize - ecc_cfg->cw_size * (num_cw - 1);
 	oob_size1 = ecc_cfg->bbm_size;
@@ -874,7 +863,7 @@ static int qcom_spi_read_page_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_clear_bam_transaction(snandc);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -955,7 +944,7 @@ static int qcom_spi_read_page_oob(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;

-- 
2.56.1

