Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981288;
	b=S9MG7K1gkvk4b8yo2OiRFvdzEMgquvG/P/Bg0BdNX8wMPiKgEqLItU0i/PTUWL7h6iTI
	 YSuVwpHBz+XyMFGTnF1zsrjUU5JiOkpY0QyiJqhDniJIrl4HAjQRVzFFJZwi3f1dNqJod
	 Ct+4jz9vn6hN7m/qVRGqVpr5LTlmAx6lZz/Q8YyaktsGCyD5Y1En55x+GD7n16U20MnZw
	 K5BmKaMsdAVrFhytMBG7Z35p+08rtYCRMBAnvocv7t/uOGPoPeqzOKH79zPkICQToMVLO
	 JuhCHPHwO1iWzikm9VT0tox/yy2Nj3TUfhoeB34Ff+oXRpZyoQKpbntbqS9z/P0vFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+BSRxuaI8HNrZElC6sbD0NialgGA+rMcHaZOv14BUOk=;
	b=SOs5L7CWSmC8htjiFeOaqlPABkDpFUcbJa07s8RQ4Ezyleg2nVDDA4FtAxlOY0+lsyt/
	 oBk/ID6g1YHVyrY33/WNccvewfKcK52uv4CbT4g8L2IQuLKHttdMmswaanoa9Anwxu3wx
	 wnwYkA/Lvtz5VdVr4Li+Qp8B6flDWCr0GGS2VL0bCN8sT3jC4lihl/nxjr+2C4zx/IbNh
	 BGIqgMoiIexdrWh9ts4CQtbAkEt4d0qNHJZ0vsziWsVsgsl46CT6aoO1B0ec+itmv9vM0
	 ou9oITuxI+GHjn4WRyq024IJNI/RSb01qKyDpalp/VJqfZz/wQ0K0sjqVO7kAu1GkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hseoIrQA;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE58606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 19:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE58606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hseoIrQA
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso8884787e87.3
        for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 11:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981287; x=1796586087; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+BSRxuaI8HNrZElC6sbD0NialgGA+rMcHaZOv14BUOk=;
        b=hseoIrQAefqvTKYT8LS66o3Nse+II/XJ486a4X9vk1K5ovIVVa5433aPwueshcxiCS
         YDGJuxSvYhGMMNqXCMdCzTjt8tI8oj7iZKe/O8ZRp+rQDSdeqRLlZE+wTB6SdiB/wcFA
         N62cdgrMBV1cFeBQOwun6gRIpCCNM8Lnn7S8I6fKmn4ItebRBxYQXG2giNo5NIKqmbgo
         ZM9Bfof03HXc9RcVIO4oUXhUCfque9Hra5TyqNzuObaQ5SCfdZGKQtskgI/7N8WQs9cc
         0uSk4TU/cx0AohFVqKmxjl7k67lB9jFbDz+vJ9udwUiQAIT5q4Kz9F0IyKI5nZnkSzkm
         mrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981287; x=1796586087;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+BSRxuaI8HNrZElC6sbD0NialgGA+rMcHaZOv14BUOk=;
        b=LQlVyNfjdZ2Else8yzQ//irFBXd+Amh2Fj0RUgVDOf4ALeVBgpKDGEUmyNVgbVuxJA
         H3wdE0Sblhn7aCgV5LEfOrv6uHOMfjj2YMbF2VvXxRq+079eo8e1c7MwWdPfm5cTvXYL
         ed1kYYlxVNnzgIf5gLbkB7E42FseMR9ks+95qncynP1qIjz0mQSOqQRjtcNVGtU9gp98
         cXMZQSqjr6hb5VJLlfHIgTAPxythAasScCb6/O6QvdnsaZ2IGIlQ8fI65gSI8bF9/tvM
         tCy0Xrsk2TExO6QyqKkQJ8MXhu6uH5x0KCJUhxzU2NJ+/IyW51SSklgZ9Yb0KTc7Qlu7
         Rj3g==
X-Gm-Message-State: APuU4Z+lZY+BPQnwa0Fv+lVKfyqYc9+xWB8rG2bO6uDB2zaUWxwjn1JW
	EMVSoHmLu9a4bIbXlRzGPlqFYPH5PlhkoX3lL78iqkULbxNH5a2iZtVXI/kIlnv5
X-Gm-Gg: AZFdTZcJMmQ+DvDBWGkKQZwsrd2vv72AjB1NG6eZA9d10/yKhT7dsGJb/DYfCTnp1/L
	RtcmPu4YoOIUZRsxnRL8XjZLZmPgaevMIsAVzwrZDU9m3RYu3aAwKQZdfIZalAjRedAEmW/k9BM
	QPgiwt3rRaTzkZk3WkQpRqtDUGyBGF+x+rqu+bBybgVFpRgOlpCrx3Nj7AYGvvdcuUfRT6utZsw
	Xy9qKp4kdJqYHKa6j91zfqwVCggMDSOnrt68wUjcNtkRMOXKTo4n1aZKZjamrDZI/kUpDGyTBWU
	+rCnjsBzjzeUHQws9V/lWbwtHCTeygAVXGkEKqM5ZkZVoKPIyG5jB3NNU0MQ1Qd8Al1mwrPR0og
	CGmGWFDouRAUqlbdnxVggsUkDNokaz1xHC0FRNXQBK25rtqZ1HQKNU8FFtGchAh4Kx6TjyQGZc9
	KwkxkLjMgZuRCtH66tvUp+umw6N/wzIlvR2NMyCiJiyxtMuT0xxmIzoxzneNHWZ9+ZvhfGl78NC
	8VpfMjIQa/7OIQYvPp3lqW7/bMnNreURxEPtiu+coJ3cTb+JDkdMnKzx0Ix390hTUsunRxeHf+d
	VJXJXozEBMv5tBObovePXi2dkrQRUGLq2r73iWMgro7YFA1ezWg=
X-Received: by 2002:a05:6512:b06:b0:5bf:9f5e:a1f0 with SMTP id 2adb3069b0e04-5c1bc8a508dmr8810449e87.63.1795981286462;
        Sun, 29 Nov 2026 11:41:26 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:41:25 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH] spi: rzv2m-csi: Handle reset deassertion failure in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034450.2.8783713391624183041.pattern-ext-149.28@gmail.com>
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

When a board enables CSI0 or CSI4, the first shared reset deassertion
can return -ETIMEDOUT if the RZ/V2M CPG still reports the line asserted
at the end of its poll. rzv2m_csi_probe() ignores the error and can
register an SPI controller whose hardware is still in reset. Host
transfers can then time out.

Return the reset error through dev_err_probe() before issuing the CSI
software reset. Failed-probe devres cleanup releases the resources
acquired up to that point.

Verification included source
inspection, an ARM64 Renesas defconfig build of the driver object,
git diff --check, and checkpatch. Runtime and hardware reproduction
were not performed.

Fixes: da235d2fac212 ("clk: renesas: rzg2l: Check reset monitor registers")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/spi/spi-rzv2m-csi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rzv2m-csi.c b/drivers/spi/spi-rzv2m-csi.c
index 5d80939dddb5d..a255725d3669d 100644
--- a/drivers/spi/spi-rzv2m-csi.c
+++ b/drivers/spi/spi-rzv2m-csi.c
@@ -644,7 +644,9 @@ static int rzv2m_csi_probe(struct platform_device *pdev)
 	 * of Linux. Therefore, all we can do is make sure the reset is
 	 * deasserted.
 	 */
-	reset_control_deassert(rstc);
+	ret = reset_control_deassert(rstc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to deassert reset\n");
 
 	/* Make sure the IP is in SW reset state */
 	ret = rzv2m_csi_sw_reset(csi, 1);
-- 
2.34.1
