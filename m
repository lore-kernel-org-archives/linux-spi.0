Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244064;
	b=jFNnNr72o3QawHW4Eux3gBo4zY9tp6Aikv+oigTPnVcjen6kA6nKP4cAHsiWLBG9hfVh
	 P9NEVUOer3kIskzi/ypUXomSrPmHMXz7kCmOAGhoWNWR4aICf9aM2n8sF25czwlXlqTA7
	 /YR5kx30cl0VZB9zpzvwa8l7EUbmpuj82bg5rrnKX+f70VJ43m8zqefGEOkP7oxd/KeKZ
	 YvfaifAavNUEkbpsEpurNRVwn1njYn8HvJI9vCciKuHa01dZjx53MZRhrKG+1oZDvwK0J
	 cbPc0RvupSH7zeeselo+TMTRX635bj9ACjFpy9ZFr6tnmLG1LFyNxu4m5HEmhjq1ZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
	b=RQ1opLhuN8OpsFrKqKU0wS4LuDLlv0Od5I18PMSWNyumOiv8jwiPRpvFR8Gi46YB0Rz2
	 xDXcJ5+7zVgu7wkmep9c2bfP8pkYz4vULMVQXEDyUcIuJmh4BhqNUr0yRSSvYFkSC3QY1
	 jhy+Dft2N8tfWfeD4Jvvz2wVUvn3QVK0rMO4jnFERUVuNkJ7zddAP2tSV49WK93OsBBEl
	 H/vjRmAV83Gq/TOIFPpik0i3HjbLN67iY3WFjlk1i+5q+zjkS4axFrPxxl9aNlBOhtpFZ
	 DOcWZju1hXw/GpzIDfu5oU6WG/kdh/8j1tJ0s7LNt5ffwIJe/BBouts2AslsHK3+JUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpwO2xI;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C7A606A687
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C7A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLpwO2xI
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so113072565e9.0
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244061; x=1796848861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=yLpwO2xIt+CnyTS+igbzGOREnMVjziZ8fVqep+AxDNk6lfCQt4QBQRBeh5jgpwi691
         5/XSuTCvgrfzUdWP7CLyUIsbdXuyb1jT33aK3xTOSu/Nm/DX3LLmFAZA2D2ihJb8zypp
         TDDv93uE0JfLJBB21KgsF1buoVAEhwSi6arJyPL62e/kK6okMh7/MjWPNxj881TfNHLs
         GraLrZT9iRg3n5extSbNMBW3EOQGYMR9NJtiXloaY/u6S52uURxek3kTzwBAQ0eFGvOt
         v5pQCvz2kshJVipqPzpgzPab23yQHyHLPJjjW5mpesFr4siYUrxN1kDpjfpnV+Jzt9qY
         FOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244061; x=1796848861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY8BmLVqyTagEjC/Ox5c/+62NgTWaN+7n1iEb8wHR/M=;
        b=YQeVYpPxo/ciWrEoY137Yk40eIS9UJ/kfc1WcDHprFSpjSGLL2KsOYe1DewYv63n6s
         /A2vQ+zkDGUyxV/g40qJqXmOFlEz2mWFCOAXiJp5tyK22A+3MClOEJONgvSTMLl6UpBc
         X6kQP9TsxrUb8uu/uchocnEvXrqAFeSrfPP0YIFXsAM2oMHkjdC1RnTlnQbMJApz8yOM
         ahIjyK4zq4oB5Hkc6TKbDnhjk/6y5xS54ABcCa1R8oErBeDFWiLlMA37ACO0d6sUYpMr
         TzlaV/fxXNpgfGvRC1ECtRINMh+IBhAqE2xbdzPTggIMOrm4q2YFnOOWS2PnYfaUXyOd
         gb/g==
X-Forwarded-Encrypted: i=1; AL+hErHtqP6cKpDh+xrqWpYGnPgtzobI8g9NEUBfZ5kUuPG+Dtqid0wXvI67/o5LM4Ndqb/K3KpO2wdmcqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jdygba2ccIzoEnzeOSj9kukkmxCmeg34+CI23q+JESqvp9QwA
	u8JmNHH6HWCj1NY0CpqCi2GSMNOTUKvIERk0yJx0ofUivlsEv9u3qzZp
X-Gm-Gg: AZFdTZfJtmshvfnGutKuhRuti+OwBSLkP2uXK0UbVD1m7EVe6lEqW8e7qxUG5Uyvjpu
	d9Sgo3V2HHx9kr0Q/t0ETWbNpvhYBoJ6zHZlWsIrFv/gHGOzAIp4MWi3hLYetm/XyJI5s7i1We9
	NPNvGKqOmERN9glLZ28UuV5ag4CSO6ak89Lt09RoQ0wPUmOk+3EapSWvJ4mMx9g18UceLJUeQli
	/dRhx/DWlP9NieyongXHs0ZjcZpVup4aJj1qqWV2h6WrsdXA0BAO6Z00K7fd8e2JXWF6kwQ1Hfw
	O5UpsNEDToTRMXl2Xn2Nook1Z+g6ge7G8/2zDA4UlsBN2pNwMrTweUdYGXZTpTU/iSfvimr8NtR
	8O37emDg6nChAtfixizWrt11RUA6/4kzsLOl6fIxvJm8f+zscPhysz7df5Gbg0MyDcV9hjTD4Zf
	IJst70UGUHUYpAhKnj78h88c7IbNQAlQitiLlJ2GicuDpskr8wJqb1z949euCTZ+KWabMxGO+qO
	oXEpnsdxRmgOdRuJHurV3x1TG0GR7bAxON+BDtm5bQrJNXkh6QR6lwDek35ACLL7fTjw9P4RnI5
	E+Eo+HKTKrSoZ+QPTYQ4KGt2X01UC3crK8Nv8XTshZAgPBpYOPBTsEjWREo+
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr456714625e9.26.1796244061491;
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:41:01 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:42 +0100
Subject: [PATCH v2 7/7] spi: spi-qpic-snand: use the common
 'qcom_nandc_read_stats' structure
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-7-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The 'qcom_nandc_read_stats' structure defined in the 'nand-qpic-common.h'
header and the locally defined 'snandc_read_status' structure are
identical type wise and both are serving the same purpose.

Drop the local structure and use the global one instead to reduce
duplication.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 12a0f0bdcfdf6..36bbcf30313c7 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -64,12 +64,6 @@
 #define BAD_BLOCK_MARKER_SIZE		0x2
 #define OOB_BUF_SIZE			128
 
-struct snandc_read_status {
-	__le32 snandc_flash;
-	__le32 snandc_buffer;
-	__le32 snandc_erased_cw;
-};
-
 /*
  * ECC state struct
  * @corrected:		ECC corrected
@@ -621,7 +615,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 
 static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 {
-	struct snandc_read_status *buf;
+	struct qcom_nandc_read_stats *buf;
 	struct qpic_ecc *ecc_cfg = snandc->qspi->ecc;
 	int i, num_cw = snandc->qspi->num_cw;
 	bool flash_op_err = false, erased;
@@ -632,14 +626,14 @@ static int qcom_spi_check_error(struct qcom_nand_controller *snandc)
 	snandc->qspi->ecc_stats.corrected = 0;
 
 	qcom_nandc_dev_to_mem(snandc, true);
-	buf = (struct snandc_read_status *)snandc->reg_read_buf;
+	buf = (struct qcom_nandc_read_stats *)snandc->reg_read_buf;
 
 	for (i = 0; i < num_cw; i++, buf++) {
 		u32 flash, buffer, erased_cw;
 
-		flash = le32_to_cpu(buf->snandc_flash);
-		buffer = le32_to_cpu(buf->snandc_buffer);
-		erased_cw = le32_to_cpu(buf->snandc_erased_cw);
+		flash = le32_to_cpu(buf->flash);
+		buffer = le32_to_cpu(buf->buffer);
+		erased_cw = le32_to_cpu(buf->erased_cw);
 
 		if ((flash & FS_OP_ERR) && (buffer & BS_UNCORRECTABLE_BIT)) {
 			if (ecc_cfg->bch_enabled)

-- 
2.56.1

