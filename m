Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244060;
	b=0q+iFqYXjbNP2wOu4ww9HbUwJFgxDT6HkQZEUIyXBT6m+V88bdDewoFx21Gz+p+Y0EnR
	 YEMEPU77QFiDIh+k4fDjtspq76eEKXsxqZvPJIlYlAxTmrDdS+l3uTXwDPxmuVCp9vr/u
	 if2TGcKkdGAIgGTBtuhD3d+6DQh975ew4Wai5u2YaP/LgCtvdd/UMrLZwBTdeuaF7HeBs
	 alpbRJAVNPliPch653vHdSfScDoTMyOr4jQXhh5bY7kUZ2yI9Sim6Bq+dh5n8xMhtza/S
	 jHNO4UiVmNukzwcWKyPBBgP+4FzrUi692c/WFLJmmt2Fj2N+9Du64px48aa6qAYlnZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
	b=W5zSJfEBz65DNLxDG0D1/2tm3Ino+cTYOw/Cu6/r9y7mP47L+EtVOEKtZsUls6DCOFwy
	 XSF+0jnmFguhSKsuGNBl50WQMQoulV/5mquXBMFPSRIA++f9TqaV3HLEAQMUZlV8pJNjl
	 AoPMN4emovWXN21S2Y/HmlZAhZrP/yckD3GQXiZqkmG/jUcvXre3QMMC2hRWFqFR5FxY1
	 cw/n7Pv88cXeO55/GlFe6EEIFyQ8WiiUX716YhvFKXezwcDKpvm5QSCwiqAvBbQP/NCmD
	 N3WnGFk2qgqX2swOhLitSDiIojf7DZy5D665ecgfLkxww++JK1bAHkhu6WLl4qcoFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxImhg3o;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB3606A68F
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BB3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxImhg3o
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so85605905e9.1
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244059; x=1796848859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=IxImhg3oJfZ0sTXYy5zDdLPxaLYvyi/xb8iM0AnhaIlHRLML0k0a5cambEHKHoFcWh
         9z8A4JajIQ/Uqn61I19o54w+3PISc8BonwruaPMJJVXkgu5JgGD91VqUZGsvbupoiYKF
         4PGmg4srPac74OhXRhClpQ6uzkXpyvIlNzpYeN5l+MH4HN7sw4ln2F9hmXt7DeQQZ9Fw
         0COLl9p4iJ2RiHsOEepjbE/9xyA37L9AONHVwpe+Cf99YMoPuaayEVLcVSGNEoHlQePp
         My80Ena2DcP9g/Jq32yOh6Nw1pbIU3m8xS40PQdWolEdqEp6Ge1eSQW6PM86FOrCp3U0
         Bxqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244059; x=1796848859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=OGzRJfq80Aryumz36zmNSqyrKzyrXLXLDC85XouwbPNBSdU0TVO1CTySI5CcM0MJsz
         n6gK+CWSp5UdnPhppsJiwx5jqxwQA8e775pceKsGFmRs9vLT9rZoKVXFZM8YRtEjg/uC
         ceDEI6hSFzem0fdmVuHn8TXbj/2m+hrGzXUxW0z5REyM0YbY52SwO6rwx8Q+sUKRZaGr
         4QPqIqAkLpk9tw2d6D9IracPnnPDm4qMqY7uBUUl6T+G7JuNBnEtUveBFi5NiJ6+e6Ug
         sRsbx2JawPqrid/7PGs/uiKZDKjN7ZoATDlFROZVYpnO/kMMsbqTndvKfLMksRxPZaBu
         EpGQ==
X-Forwarded-Encrypted: i=1; AL+hErGC3vpFS2pWcf4uDnhO7xWa/8MwGRJbT07X/Xro/jU0hFI9wGK/xIpFh66Ave4U8A48Whb06SPqSNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z5cPaU+3ff39enPdWCYykLthDXlG7/UCjEbKGluBT1xOPO8Zr
	3Izu4UrCC0XcfUYNPlLZn6ntJk39DOWJ9Aq4qY2dVd8gRU37Gx9IULsE
X-Gm-Gg: AZFdTZdRQy7d6MyC6QgXkIRLmjG1EpycW1JSY50UvdLAbDhmE7cbcPsl5ESXdy2n7wg
	OpDd5mTDFftrlS6rzU0fYxzdERfwNhlng9PfqW7BI7lervmyh8Z2xRro+R28bLEpVoubG5emqFx
	0MZ7Kd2VV0pKEvluk4qS9iEq+qqjd13kx0Z5uTaVCmy8NyGrAoc7d5b/0R7fDxVvWeI/vq6CuqY
	kn9Yhvxa/73lVWQbpd9WaxNKPfniJKo64AkJFYDpBJVjd3GMJz6p4NoFDQt6V5L0DIf/1iUQSaW
	kEsb7iVj3vaVmXH9A3r/M8meFzUjpRx6CTclh1iok2Q2b12F3JgwbrudysEOlcnxIikO2+e4bra
	qKRP+CFFfeE6AosxA28n4JbMYtbf3GSROLPbVygEI+JXlBUe19eHMXaTbo+VOIXYeygb3EBPkEB
	xk9Jsr5LuTyE9thrPLMyltz/QArevOx3BkRxK06CebH3Dz0RZLRSHK3HL/60pG+9ua+nWKckUY6
	NdS2TLfraWNmBse6mlZsvlqgbhqtNwwYTurV9oC81QcMuEaeQX9dg3HHAdG1BQV1Be9HObIMX3y
	3b6zilXxyOmmeYBDdRmysk5qtMzKJuGom9vDwj4O/FWNRXv+Q1idTW5qWxA=
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr942740305e9.31.1796244058926;
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:40 +0100
Subject: [PATCH v2 5/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_first() function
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
Message-Id: <20261202-qpic-snand-use-common-functions-v2-5-5dab26aeb815@gmail.com>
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

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 27 ++++-----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index e9c1acc328eff..67e8062107a51 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_first(struct qcom_nand_controller *snandc,
-					int reg, int cw_offset, int read_size,
-					int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_0)
-		snandc->regs->read_location0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_1)
-		snandc->regs->read_location1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_2)
-		snandc->regs->read_location2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_3)
-		snandc->regs->read_location3 = locreg_val;
-}
-
 static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
 				       int reg, int cw_offset, int read_size,
 				       int is_last_read_loc)
@@ -514,8 +493,10 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
 						  read_size, is_last_read_loc);
 	else
-		return qcom_spi_set_read_loc_first(snandc, reg_base, cw_offset,
-						   read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_first(snandc, reg_base,
+						     cw_offset,
+						     read_size,
+						     is_last_read_loc);
 }
 
 static void

-- 
2.56.1

