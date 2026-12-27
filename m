Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332599;
	b=ZCZ0PcKfZE6U2h6tzbD/vIXiBB7Szf4znYoVzQoqykc62lB1oiQ/pIruKEDavz9+xiLS
	 Of+cm26sdJ+RzDY6dz4lskx5hAh4VTpj2Wvp53p7dhQpBrASc5QMug9LvLj7U3ovvbGxh
	 9Yy3VXgS2xytbDNDky9Tos1+iyP2WE5EacP22jkrTsDeZ+c9bHiADL2qPZ1A2z+z9lFDf
	 4VPKFGwUbk3SB6nI/UPKYk6h4Hiy72TYyGl//5dZUSeeYqTVM8Z7fGnx2ieqITn/ewIOR
	 Q7KtIWo7wzPOO3O2hCBjmDPM0DOw9+FbVxAx3e/Zf789PDRLawQhuCVOnK4wGGM+1rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9fE1YzeHqANaRb4N6gtdnKHzurtTHQqdhrKUHSiyBdw=;
	b=xoz/r3QYKO78xD3YVUlIcKzVofTSjljSVRUXC+AMxcfHWmyuC+ps0l8O1DoPKFQgtEKb
	 EMU+psjQUaOLkbMMecSz0QgYipOdO5BAoVm/dVSpiH/XE579kS8+9u97OBleX38eWpQGB
	 CR8mw1X3tVNRjaLRd9Lg1M1dGhFxC0BTriOCw07/wdFzH3UDbyiYMHrU/b4Wc6iOY2JLf
	 utCSFYBIbIYP0KhkdVjZMrHKPnVjKYteOVl77w3H2iSsUgchs6pTh0sA5zqKfswcRnyh9
	 V5g1Y5XDBv/6FVDd4GpR2+dKpB3ZpyH8xGD7VCfdOH9oaYXlAnJH36xIJyatHSPEntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jInj8CqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85887606A321
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jInj8CqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1F41F000D9;
	Sun, 27 Dec 2026 00:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332599;
	bh=9fE1YzeHqANaRb4N6gtdnKHzurtTHQqdhrKUHSiyBdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jInj8CqUrlOlO18bW8jN/J8vkIt5BVGTXTN8s20i078MS7h9do3cYU2hL8r0ssUxG
	 C4p4M5EI0Zs9OAZKEnS94ankcyv3ygdgWDLi/r9Hu4QV0nBw6dYjJG4h4ixvvPU26A
	 4ErJ9fp8XBTQrRMCMXDEPyIaBI8Jl/WvbYax7ATo7Dd/z/tLbXj06D7GWRp5zpOdPR
	 Xh9hR/aDUSnEqNrC7L3JEZeP1qi/VWHPmQJZntTN7zlTUAUFQ4k2/xN/OwFLo7NiTp
	 RcKDBqDCwDcDE7JBN3DFbS3eLAR/a3aF6HlwCeLzmqU3HJIgdtXNiNOGFtOeIDzXZE
	 SUsw7UkWlCs8Q==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 7/7] spi: topcliff-pch: complete messages with a zero length transfer
Date: Sat, 26 Dec 2026 19:49:53 -0500
Message-ID: <20261227004954.3107355-8-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227004954.3107355-1-sashal@kernel.org>
References: <20261227004954.3107355-1-sashal@kernel.org>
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

The worker returns when it meets a transfer with len 0, but it has
already taken the message off the queue and never completes it.
spi_sync() then hangs, and the next message starts from the transfer
list of the lost one. The SPI core accepts such transfers, spidev passes
them on, and max1241 uses one to hold the chip select while the ADC
converts. This driver refused them with -EINVAL before the commit below.

Handle such a transfer like any other, without the data: pull the chip
select low, run the delay and go on with the message.

Found while reviewing a fix for a report from slockdep, a static
lock-order checker.

Fixes: 26f30e3ee1bf ("spi: topcliff-pch: Use core message validation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index a6a381e49f620..4d17cfe6eca4b 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -1184,9 +1184,12 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 		}
 		spin_unlock_irq(&data->lock);
 
-		if (!data->cur_trans->len)
-			goto out;
-		cnt = (data->cur_trans->len - 1) / PCH_BUF_SIZE + 1;
+		if (data->cur_trans->len) {
+			cnt = (data->cur_trans->len - 1) / PCH_BUF_SIZE + 1;
+		} else {
+			pch_spi_writereg(data->host, PCH_SSNXCR, SSN_LOW);
+			cnt = 0;
+		}
 		data->save_total_len = data->cur_trans->len;
 		if (data->use_dma) {
 			int i;
@@ -1205,7 +1208,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 			}
 			data->cur_trans->rx_buf = save_rx_buf;
 			data->cur_trans->tx_buf = save_tx_buf;
-		} else {
+		} else if (cnt) {
 			ret = pch_spi_set_tx(data, &bpw);
 			if (!ret) {
 				pch_spi_set_ir(data);
@@ -1246,7 +1249,6 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 
 	} while (data->cur_trans != NULL);
 
-out:
 	pch_spi_writereg(data->host, PCH_SSNXCR, SSN_HIGH);
 	if (data->use_dma)
 		pch_spi_release_dma(data);
-- 
2.53.0

