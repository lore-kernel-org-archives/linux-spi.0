Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244056;
	b=jC+G7XnOy0Vgua4iSVHRCHfBnWcFuyL0XN9ghLxEw3NWRWz6XZxvW8avtMHWDKOGfrmg
	 q0fNibZzhHn6vx9lzq/dN11IQ9oFk5THEqIbOwqfnKNEI80u6OeLMX+OWm+RxoKxswUpp
	 cHm+DtZTXxo5sSTFGbWuge8ON4FnMQs+dMozofzGMERc9vtFvRUAtxmB0o1GB1uQ22et3
	 DkVn1/SWrvUV2k2rNfvTKmPqDQRtaLz189GMJg1JYtcKy0KW4lSGtd8FjMEEyZIhjSicw
	 Gcikhdqj58qVYOuaCShyUgBL0CoxIBUdpLdAy9AXymwgk0SFkInF4NRpLEVl4ge5jNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
	b=g5GDeyqCgNLgsmso/anTuoN8Dgt3ZFgrKI/Umq4cLoK7zoXSkzMA7N4awZB8bHm7k0JS
	 0/OhdC5+fhrxeF9mnYF+a7tnf63DWMhNcmmfQt0baLbmKZqmqpUib6wkDvK1EvsjVenfd
	 4EmAYOpIGlgTTcsUgu1akJxPcMGRZCKHfe6Gs7pL+TFDLV5iuDNk2kQ+vATtpDe/z/KtY
	 mMHl6cvmeplqdmpOvt5fmDcwpbLLhmGRO6rbcBH3bde0YcFyjJs8+ba+j7HoaC6P5haCC
	 AmyS8mxakCdrFLGXM3ybRfx4belXOPKwJk6g1w8wVqTITIMm2npcVdq0hq54+QHmITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0i4tr2US;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669F1606A685
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669F1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0i4tr2US
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so112007025e9.1
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244055; x=1796848855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=0i4tr2USftX2jTR46P3Dj22cKLKsrppKcdL6Ig4km/pEDsZRh9sP9sEkX6BbPLMXAs
         MRAcm3TQNEXuMRiv1HuB95WLG7eLimdjgQQmgY7uX9fkkXFCZ09K+TNmnwkUGX9vRKcB
         z6TD6by+GSVop1h838nPhHD8OCMYdzL8+DZPlXF6gvlEwzybqlHghPz6vveBUWIdPqbX
         Ld/2r4mtahRs3v2433LOq+FGvBr4+j7Uu4NgS55VFZps3I29ODdwd5rAfS98Z2Cx8Fqw
         ssJNhMHmd3YN3YI13d50FzROoSiveUrf5S22oVyEAIivgdLhaJ3UmFaPvPG6gpJaYanT
         p4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244055; x=1796848855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=kh1WJkH8ElnQA9/L2Q1Lug1BugfXfeaWUdkGf4IC8iwjkOvbd5kaT9tY+vGR5V/+el
         AnE/fwhZIxTwm2weEfbx7QUKm1C7GqE999RkI+yP4lzBQAYEtMQB3mERqxvvGoQdg039
         EcUs7i5FavbVTylJ+H8PbjiK0+bxMpkjSCAEncdgspbBLpVRki4Rqb7UxU2BVCkYk97q
         T9TuMuWECgFrOkiNz9WWfa/iKdDytsZVW2TASVKD9a7SQ6rg/GlvBjilKDL7uLhkF6Tr
         sDY8SNoVGJ+aJPI26LuyOna6eLVthv4nGUXuWrG6A0scoZr3jLH5EWUbwOJnJOPm/hlz
         VEoQ==
X-Forwarded-Encrypted: i=1; AL+hErEpBcv39zHMIOBLgeu6jvE4SY5syadcuE/79/+zQbLGXu1tYXCwppoHT3M1IZodjo0t01/usz9igbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZM80oK3ILpYl4nwZvzuHQtwlkxujpmHCry6qAKpJB4vbMTXtk
	Xlq3qyzY7Oa5GQ+SR+L3z6XyAE+RiUZisWkybZTiPJgdKt5b1YJlbCdm
X-Gm-Gg: AZFdTZe/nRS3VTnDFmx7ND/ihoT+ssjCCAfYKDu6WotwA8nipaICGtd7G4ZODu8h3Am
	+wubJ3kIFk9j1xv8xwKQzTX7hKk+jXqdNuKXymJ5F9ZMBxA6zTVhxs7GfiLJxjHWZBBuDXnZGk/
	TmbNx69z57Hxmb18qUq2KevwnJd9E2ZXVUnXYisXFvUtUR89D94chQufXT/04J49JcQKP6+4m7b
	4NHPsFRqI1pQ74MVu0CLy4BjA1EayHMdB5gYQT/a8HiIqBUOgVIlZoNzFuz+0gObWhW8w5+PEdr
	C9Utla5tnP0pYWUhISpoadenxDmE4h6GVirBCqt/6NM7bDlS2Z8sn3YAwmF7gtZMLCoTBZzIFNo
	nkS8pYQvSG1aa3IzOAdbauNrH43SmYh+u/eAht0TJBd9iIZ/on7ag9RLxFSsCr24YORB0Y+Qbsg
	z+9hVW00rHFWXP38xBBxJ+csvs4lSrNTHk/G0aVlYspkHowgk4KfANWUjPSuvE22rMC1KUPGXjU
	ODR2Wov6x1Z8fEWi7ZugMxnmIamQ0mXxmZrEGi6mCshNyXX3ZlrSDNCorDERKUZ9qxocGWVxi8F
	T6gD5o7AriUUyuwTX4UsZKUOpOylQoICCM5v8/UfR+vIReGBqexgG8WmeOJB
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr874597615e9.12.1796244054725;
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:38 +0100
Subject: [PATCH v2 3/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_write() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-3-5dab26aeb815@gmail.com>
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
- No change.
---
 drivers/spi/spi-qpic-snand.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 23bf86396445f..a3c921f4ff146 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,12 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_page_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-}
-
 static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
 {
 	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
@@ -1124,7 +1118,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size1, data_size2, oob_size1, oob_size2;
@@ -1205,7 +1199,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -1286,7 +1280,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 	/* override new oob content to last codeword */
 	mtd_ooblayout_get_databytes(snandc->qspi->mtd, snandc->data_buffer + data_size,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
 	qcom_spi_config_cw_write(snandc);
 

-- 
2.56.1

