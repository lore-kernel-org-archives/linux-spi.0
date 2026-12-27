Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332599;
	b=qMVJ6uZPPKICLPibj6dNGuJW9SkccoMwQZLhmsjup8ev5pwqlEqbO1M8Jl8GIiIEgrUj
	 HlpSVqN9SfLTRYAWs2YOc/jUb9kMe9SJ7GUhYsMbBwmMGczCF6e14dpAaMoXese6VLbLB
	 Em9SyXmAQJWxPO5QHj8BoJVsOidldgj6tsu8haeThyXIxpvu0RPn5UOb5tocHjMKkULSD
	 cvkLh3rZHa3izqK7Hm9hu8jgHcRa0Lk4O34yrC/TDm+nCRjY6zC2iSw3SZ9YsIQwRK6fJ
	 NwiYcL7ZwaxgyNqDrFKt8vIfwoPFv7cMLxeMm73hnSgAMPuxZnYmTox7WQvFFmjvueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pbBFXUjJSLVOhWAq56YEBbiQ4Wwfvl6KEDvDHYpxkYg=;
	b=m0Krlc7THrHXB9tRVVPS1ZKgB89Ul7M9VHlNEnNkK5DUihfIoMpnLOiPu9N50J2ETQk/
	 A/FGShRHA4L7a9W+z0VNWWhvolmI63EH+WxjMtdSHAkEUM9o1Dgqgjb7RSwXOCnEGcny/
	 lZgyD04T6vwsx/pnNoawD1BM0F2BLEWiGVJmmCbwR+/jP6l4CMnIayBRwaWeZxM2gpHBg
	 DvwyEuoV/wB9IKwoC+K4r0/RnmBnWb+VNWbm+48NGxRokhXsIthuUEvtJYrVRXldOFqkZ
	 fF51xutBwHRKxVo8KpNnj94GIdXNKZU05jio/S3W68acH/S1EKFynOTXGTLwoAP7qBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO6qT8cm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F62E606A31A
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO6qT8cm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73F2F1F000DA;
	Sun, 27 Dec 2026 00:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332598;
	bh=pbBFXUjJSLVOhWAq56YEBbiQ4Wwfvl6KEDvDHYpxkYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hO6qT8cmYqmmnguTVZ8IsqRJCuGFhHqsSfa6igNI/ry7zedNo4FC21rezSHsVAR02
	 Ses1QFqH4eS/mCiYGEO0hU4f26QmIzdrsrvyqo9j2VzCesVAqqxQmnXLsUSjnPegFA
	 u9lffqyllVivjurAzRHKnuY7jHLofe4Nzl8eLTD5iYwjsH66VDchfGWB2GdnVrd/SI
	 IcoXQisw75/LQUaD7IjDNVf6mXeYdYitbFWlBHIZi0PmZLrHAfOG3JWl+lka12oQc2
	 CwqfZos5to0Ine/ogczTqiAq+QVHXgOOSiSAejLQeJbcWEV9wQFaSNBIlX4pYz5e7S
	 TDZk3t9p77WRQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 6/7] spi: topcliff-pch: fail the message when its DMA setup fails
Date: Sat, 26 Dec 2026 19:49:52 -0500
Message-ID: <20261227004954.3107355-7-sashal@kernel.org>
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

pch_spi_handle_dma() returns without telling the worker when it cannot
allocate a scatterlist or prepare a descriptor. The worker starts the
transfer anyway, with lists and descriptors that are NULL or left over
from an earlier transfer, and crashes or completes the message with a
wrong status.

Return the error and end the current message with it. Let a DMA timeout
take the same path. A timeout already ended the message with -EIO, but
it could leave rx_buf and len of a transfer of more than 4 KiB changed
in the client's message and did not schedule the messages waiting behind
it.

Clear the transmit buffer before it is filled instead of after the
transfer, which a failed setup does not reach.

Found while reviewing a fix for a report from slockdep, a static
lock-order checker.

Fixes: c37f3c2749b5 ("spi/topcliff_pch: DMA support")
Fixes: 7d05b3e868ee ("spi-topcliff-pch: Fix issue for transmitting over 4KByte")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 43 ++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 500e932caa1c7..a6a381e49f620 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -772,7 +772,6 @@ static int pch_spi_start_transfer(struct pch_spi_data *data)
 
 	dma_sync_sg_for_cpu(&data->host->dev, dma->sg_tx_p, dma->nent,
 			    DMA_FROM_DEVICE);
-	memset(data->dma.tx_buf_virt, 0, PAGE_SIZE);
 
 	async_tx_ack(dma->desc_rx);
 	async_tx_ack(dma->desc_tx);
@@ -894,7 +893,7 @@ static void pch_spi_release_dma(struct pch_spi_data *data)
 	pci_dev_put(dma->dma_dev);
 }
 
-static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
+static int pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 {
 	const u8 *tx_buf;
 	const u16 *tx_sbuf;
@@ -908,6 +907,7 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 	int size;
 	int rem;
 	int head;
+	int ret;
 	unsigned long flags;
 	struct pch_spi_dma_ctrl *dma;
 
@@ -942,6 +942,8 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 		data->cur_trans->len -= data->bpw_len * (*bpw / 8);
 	}
 
+	memset(dma->tx_buf_virt, 0, PCH_BUF_SIZE);
+
 	/* copy Tx Data */
 	if (data->cur_trans->tx_buf != NULL) {
 		if (*bpw == 8) {
@@ -989,7 +991,7 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 	/* RX */
 	dma->sg_rx_p = kmalloc_objs(*dma->sg_rx_p, num, GFP_ATOMIC);
 	if (!dma->sg_rx_p)
-		return;
+		return -ENOMEM;
 
 	sg_init_table(dma->sg_rx_p, num); /* Initialize SG table */
 	/* offset, length setting */
@@ -1023,7 +1025,8 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 	if (!desc_rx) {
 		dev_err(&data->host->dev,
 			"%s:dmaengine_prep_slave_sg Failed\n", __func__);
-		return;
+		ret = -EIO;
+		goto err_free_rx;
 	}
 	dma_sync_sg_for_device(&data->host->dev, sg, num, DMA_FROM_DEVICE);
 	dmaengine_desc_set_callback(desc_rx, pch_dma_rx_complete, NULL, data);
@@ -1050,8 +1053,10 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 	}
 
 	dma->sg_tx_p = kmalloc_objs(*dma->sg_tx_p, num, GFP_ATOMIC);
-	if (!dma->sg_tx_p)
-		return;
+	if (!dma->sg_tx_p) {
+		ret = -ENOMEM;
+		goto err_free_rx;
+	}
 
 	sg_init_table(dma->sg_tx_p, num); /* Initialize SG table */
 	/* offset, length setting */
@@ -1084,7 +1089,8 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 	if (!desc_tx) {
 		dev_err(&data->host->dev,
 			"%s:dmaengine_prep_slave_sg Failed\n", __func__);
-		return;
+		ret = -EIO;
+		goto err_free_tx;
 	}
 	dma_sync_sg_for_device(&data->host->dev, sg, num, DMA_TO_DEVICE);
 	dmaengine_desc_set_callback(desc_tx, NULL, NULL, data);
@@ -1101,6 +1107,14 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 
 	/* reset transfer complete flag */
 	data->transfer_complete = false;
+
+	return 0;
+
+err_free_tx:
+	kfree(dma->sg_tx_p);
+err_free_rx:
+	kfree(dma->sg_rx_p);
+	return ret;
 }
 
 static void pch_spi_process_messages(struct work_struct *pwork)
@@ -1180,17 +1194,12 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 			const void *save_tx_buf = data->cur_trans->tx_buf;
 
 			for (i = 0; i < cnt; i++) {
-				pch_spi_handle_dma(data, &bpw);
+				ret = pch_spi_handle_dma(data, &bpw);
+				if (ret)
+					break;
 				if (!pch_spi_start_transfer(data)) {
-					data->cur_trans->tx_buf = save_tx_buf;
-					data->transfer_complete = true;
-					data->current_msg->status = -EIO;
-					data->current_msg->complete
-						   (data->current_msg->context);
-					data->bcurrent_msg_processing = false;
-					data->current_msg = NULL;
-					data->cur_trans = NULL;
-					goto out;
+					ret = -EIO;
+					break;
 				}
 				pch_spi_copy_rx_data_for_dma(data, bpw);
 			}
-- 
2.53.0

