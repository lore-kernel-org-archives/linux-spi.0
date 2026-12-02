Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244053;
	b=HHwC8mMCpCFsybY4QsLP8WLMT7A5PiUjzudc+3geu/HW+Nw9ejrPCO3nTBOevj512AKr
	 ebq4xHyASsrAT5e3dyC4YyCB/1JQZ7yD1buhFphRmJRcXgKB2h7/Abwzfbdx8FZXsFM+o
	 VJqaOsXtL5+Gyo2FT9GaIFCDJWDiZxd9u2WzIiMXvrS4mV0CEXkrTGsgpcaWG97GBslZS
	 f5/PRdRj7KdpgOlTC9FbIwWx9628rp1U16eC0ctM5bUI4Gmb9FiI5i7wgMW6wvUw0jWeJ
	 JBRsk3mdcNNdzG9iZxlqCRh2JI3MYQTgO4dwsI2H1RP8fJJ+UExZg/4e8YdgjsXfLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
	b=zhaJpnF0uccrdAxIyekkeJWBFc+WMfI08DJAJaV2qqFT5FHcn6iGl2AzxB/f35Re3GjY
	 alejTcjBtuVE4pJE0qJjfxUMr8sedkp1MmDjxSLgBgtM7YaHbZKImxyzA8R/x4iGC2UCu
	 aVtTams8GteIrocV+Ln/ws+zcnV6FNJZ/JkE+4UW9dASUp6H683p81b2Cy30jYSN5jdZt
	 K1IcfBiIoTbPCCHL01efMFivFMxESGLID778l2vmRB+mVeI9qE7ZBhK2QFbFnDwBsN8Y2
	 PbLd9tlULQGJjFhkDNtt+BMsZidXySc+ZBc5t+mbtzEK7WRdkSoNyloHLiNVVjHCH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z+a5E0/v";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED49606A337
	for <linux-spi@vger.kernel.org>; Wed,  2 Dec 2026 20:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED49606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a5E0/v
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso2004965e9.0
        for <linux-spi@vger.kernel.org>; Wed, 02 Dec 2026 12:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244051; x=1796848851; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=Z+a5E0/v0azjVTKEj2gzng8Q31oHDWC1gnGiQE3QhsZCePaHqLdCyCM6cr20twjvD8
         YPMVF/YcsmjNZ20ninAmBrqDNyNxgSep42Gqpk1Xi391uBqwwmByTFj5IWta2S+C+Tu2
         a25ttfDb7nEJrOBliaUSFV9dF6V0DB0ZDWsO3EZe6BlhFh3D3DuiVxhyktM0yo4qPMVG
         /3oV7SoG1D5OQx2sSTHG3haZifxtnFtRz3kCXsODLmd9Y9MRG8J3gQHR67Q3lfg2ClFH
         0OReZqFi/j3DUpyN/Yn95KXkTPAiuqaSYM9GHFZRBBshwaBBfjULeni6knJ0HITB3+Ce
         NMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244051; x=1796848851;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=01jj0FZG/btjJj7gHDT4izVWPfhOgRvDnodbMgxPeHE=;
        b=BEG1CXXLn6dnWUtJYU/df/Sgqah21fu67OcLXWZu0zH04ObDRO6uW4HPEOy4DbDSQX
         FmXy1bnB4uG/xuy1ZYplqWKBpx0ZFRmthCRBfqCIssJkY4lTJ6nYTfGXdQy1A/uf9UPU
         rWmC/KFvGcM0VD6D5sYetJcJZMBplQtX7V8O3UtxsfJy7dKgoFvOwoiagaTP6wO+ZGzl
         1EE8bKOdvWPGVrz5KaCQovLhwizJFerkoN782JKT8vJy6cDLwlXLnHQ8lFrxKhU6nAK3
         FbYiS1XArSE7KGbvouykC+aCyt886IoOhgSe7ko75z4BmFdeN2oRj0bzJrlHhhYT/Q0b
         /ZWg==
X-Forwarded-Encrypted: i=1; AL+hErEWq4d6OP38/msEXi1D3+SQe7cABzQFLu6A2VQ/6rnB2I0CxvRr8rbmF35WWKXCnlQiw16Zx39qLwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dlr3dMZfX+NJm7ORBP5aN6rEdih/2sM9FPKz8R17w5X/AU2DG
	arrqVtcYCKCRjrIyABoNz7xuui9b6h8dS7pMu0qt/oCMJebm4eAVoHaijizgxQ==
X-Gm-Gg: AZFdTZdXHoLAkdOixm0F3YMOPhR9R+JGdtGNr1TpHQDuclN42AzpClkLiQREhljY0H2
	BWqy/TTcHo99VLMyq/gFBYiVctZ6dy1ocD/X/wmcdfvquQj8zlL3E8JDSc60uphT37WP7otWN33
	5hoXay5FEL82mrTiPS31msuH3ExgOZ6cnEbyam8TiyOae4tCP1nvRo96C9MZK5G+IRzSqt3s095
	sS1MwHO3EMiHwcF8A6r/97wINagJVZwPtVGHxnxcIyYVKATk5UF2yN0iptuFI5Fuu5UPR0mE4zZ
	dcOYdy9+jQYLCuORFNDHwJgKjA94E6/osstXploKR9vEoiJqJFSDQ+6DHD23McELvvHjuP+/7hJ
	UPvXMvQWXMYdKPkvGQarKND/THYDwuxmR0HxRkBc0mSoXZOOD+skSdJelEJSWbw1JlofHf6Na3v
	1NFxeSN5h5ImRmMN0IdPRAyfWrFdXp8aZhNn+Tm7RRclCA2eX15fv7hICJIrQ1/E8TjxoRdLoQO
	+v4yPtiwIsX9z12G29ADrHBi7BFIpmMBpxKxrW4/a3gbCeoccLv36SzS84FeQKqQtsqWSX0NAN5
	v9xySHfg+gbLHmdcIsj0Xr62OxWlFUtLmIsLk/9ipqjHloWPuyrJHNz9kO8=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr43140275e9.14.1796244051205;
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:50 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Subject: [PATCH v2 0/7] spi: spi-qpic-snand: use generic code from the
 'qpic_common' module
Date: Wed, 02 Dec 2026 21:40:35 +0100
Message-Id: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOS27DMAxEr2JwHRUi/amcVe9RZEFJdCIglhPJN
 loEvnsUp/suh+C8eQ/IkoJkOFYPSLKGHKZYAh0qcBeOZ1HBlwykqUNNRt1vwakcOXq1ZFFuGsc
 pqmGJbi7VrJAsmsF9MkoLhXJLMoSffeH79M5J7ksZmt9HsPzHCfOxQie9FaqdloZt5532g2HHx
 C11tmfxTd3qmuDFuoQ8T+l3l19xh+2eqPt/PVdUWqGYTqOQt6b5Oo8crh/lEU7btj0BCv9ASho
 BAAA=
X-Change-ID: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit cfae2182fa7b ("mtd: rawnand: qcom: move common code to the
'qpic_common' module"), the 'qpic_common' module provides several generic
functions which can be utilized from the 'spi-qpic-snand' driver instead
of the locally implemented code.

This series converts the driver to use the common code to reduce code
duplication.

In order to make review easier, there are separate patches for each
functions and another one for reusing the 'qcom_nandc_read_stats'
structure.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- rebase on tip of spi/for-7.5
- rework patch 2/7 to remove dependency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2', so the series
  can be applied without that specific change
- Link to v1: https://lore.kernel.org/r/20261109-qpic-snand-use-common-functions-v1-0-1e8601e2db84@gmail.com

---
Gabor Juhos (7):
      spi: spi-qpic-snand: use the common qcom_nandc_check_flash_errors() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_read() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_page_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_config_cw_write() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_first() function
      spi: spi-qpic-snand: use the common qcom_nandc_set_read_loc_last() function
      spi: spi-qpic-snand: use the common 'qcom_nandc_read_stats' structure

 drivers/spi/spi-qpic-snand.c | 137 ++++++++-----------------------------------
 1 file changed, 24 insertions(+), 113 deletions(-)
---
base-commit: 1ce9be23c0e4ab6dc0df8aca2a526b9aed435032
change-id: 20261028-qpic-snand-use-common-functions-12b18fc7a1e5

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

