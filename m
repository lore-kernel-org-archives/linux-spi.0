Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842493;
	b=A/RHqQ7YPc84TENIj5ke+8EC1Dtmm7STIZ1nFpdDPlOwxDrXq8yT5iLXIH+FG+2YQdBY
	 U+CMnQKQVpOwy47x4zeGpGjxBgVcR8etvt5OoZnf1Yg6e3jyLpYW4RMq4BfOUUACt08G6
	 5h7iuM2CtgKHy2LPQ+MWv5EG3ifbB6WhGlnoV4bTEF8Mo06Z1xXbfbvI0qGK/Pzu122Sv
	 OkUyEJptnM/f6qVEw9WqxY9E9jpcuE1EkCB3kX4uR9C2ACyOUgg8sLizI/ieO4DYElDWf
	 0GulPQxko2y2sdCvss7/SSpG/wWUfypHw5mOZg26yhVtI5wVA+LG2nWKeemssf0g0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842493;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=ItA3Db3IubViXWO5epuKGR8uCpQ4Y1Txc7Pawnaamq4=;
	b=n9IBr/oKQi57+YvQFUJ682kviEMdtKSvUhfK4Xzz6JGNyEivLeepWWoIRN+1dVau/hZx
	 KCo5EWWnNaIA1pp9wxLOlwtfWDjKTdtXJNrjo79c2xtlS5DEjnHe1mGLWnBCRFHOTUJ24
	 dUG8mo4/Zz92L5i3wPOJYqA1L5qGScDumOeI1GBSK7mv/s8B9tY5LVGqxrNMu7L0aXnUR
	 5WV0Vrk5dpwQny9W1+xx/AZLoMFbl5pLoNPBqL23RWYDSBSiz2XLyF2rgZx0ZfwP1B+ps
	 0UAUvfoF35YXFpI8+oge4tZeGvPBy5zjnkMvKnXsmf4/DrriBxsGkhwKw0JTX5wcb0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=mfeGGrCI;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A878606A31F;
	Fri,  1 Jan 2027 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A878606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=mfeGGrCI
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E29F44C442F958;
	Fri, 01 Jan 2027 23:27:55 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Mark Brown <broonie@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] spi: mtk-nor: Lower level of error about missing interrupt to debug
Date: Fri,  1 Jan 2027 23:27:49 +0100
Message-ID: <20270101222750.160532-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798842476; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=ItA3Db3IubViXWO5epuKGR8uCpQ4Y1Txc7Pawnaamq4=; 
	b=mfeGGrCIi2xVf1OperI0MxU49fCnvOQCUbk7CBbHWYlycugnUouAanQ9pmns2qLqHPi+lfKAsE4X
	C2RivmrUg1sAM9G2lTF5Ph0Ok10Dl7qAR0yWSri3l+PJeQ9UK1gGW43Y2TIsCYZJuKvZpt+/ZpOqvm
	0PyOYUERTdwL5jyfNGmUxt0CoQ2mQUfGBEKI+mrvTVT/fEJ2P0up1kbalt7Y/OCv5tNsCpyCFR0g+X
	YyXJ1/pdS1FkPr1zBJexy6lSseqtW51rXLyWQZpynwy0eFLvIE/nKn7c+AkxU0yx0fbt6PKvFOIvmf
	Hi/uSmUUdMCEZLqNsUhxtNWitUJLN/yg==

On the Acer Chromebook R13 (mt8173-elm), the driver warns on each boot:

    mtk-spi-nor 1100d000.spi: IRQ not available.

The binding does not require the interrupt, and the device trees of MT2701,
MT7622, MT7623, MT7629 and MT8173 do not have one. The driver then polls
for the end of the DMA transfer, so nothing is wrong, and the user cannot
do anything about it. Errors other than a missing interrupt still fail the
probe.

Print the message only for debugging, say what the driver does instead, and
add the missing newline.

Tested on the Acer Chromebook R13: The warning is gone, and the flash can
be read:

    # dd if=/dev/mtd0ro bs=64k count=4 2>/dev/null | wc -c
    26214

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/spi/spi-mtk-nor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mtk-nor.c b/drivers/spi/spi-mtk-nor.c
index 0d5752ed085e2..423698aef6f0b 100644
--- a/drivers/spi/spi-mtk-nor.c
+++ b/drivers/spi/spi-mtk-nor.c
@@ -902,7 +902,7 @@ static int mtk_nor_probe(struct platform_device *pdev)
 			ret = irq;
 			goto err_disable_clk;
 		}
-		dev_warn(sp->dev, "IRQ not available.");
+		dev_dbg(sp->dev, "no interrupt, polling for DMA completion\n");
 	} else {
 		ret = devm_request_irq(sp->dev, irq, mtk_nor_irq_handler, 0,
 				       pdev->name, sp);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1

