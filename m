Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332598;
	b=deuaQouscw9tBJoFeFihPS8+X462Jgt/f9Baxer0jsYM/za1YmC+kdbGjbVCsgCBOeUg
	 WjiTgcDu9gtcRtoErnrumNd2pI59s+sUqgBzPaKiVEDwJsnbauDozHW2QJtuv/hyR+pb9
	 JUIzczl0QX34YgooFzLyKAhyskmLzzfMXTMzD1llIgsvcEpiF4PLkOhhvtE9+s8odmH4P
	 MaI/9ndNE2mFymr+1CXMWrdEcm0kkLux1MDKj6YpnB5lpfN0Q3f2rgW6/lPrKfZN6GCFj
	 rRNxQ5+uk+nfD3IWpk1hyBrva2Mib5S1bxsj7en85DmGqYZdYcb7SJPt4ZJKjztti/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hEGjDoT5pmusJjvUOYgVsI7OktbU6T8Qi1KJmbUpXfw=;
	b=ovIvAt5FNshpdxEXJ1GzWt6j6nouVYcyVOuri2aP4JMEXYykLr/tCdtRbtIuThlRVgqQ
	 a39j/5MV5o6i4lXKFvb6lVbApE9Tqt6zcQZn8n9ySZdxCSIEg2VccIqVjTZUACqBhpmY7
	 ow2qLSQCOCcsyCrvyShU4P/PBXKw42gXmMiTJE+D2UcGqpfJr4dg4f1C5WpRUcL6B7qQm
	 b+GBEH6sSoxqlf8tEdZAMGzgVNtgXb+iXmzg1f/hMBd7iKZPIMV4rG1fR6jjvfLnR/au3
	 nIJGlLajHliLveuRWGhgiAEl5URaYBlkp8kt2wLS+fmT4IPbyXi+lN0vLCXWi/x4lLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvtJ3aLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563CF606A31F
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvtJ3aLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD73F1F000DD;
	Sun, 27 Dec 2026 00:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332598;
	bh=hEGjDoT5pmusJjvUOYgVsI7OktbU6T8Qi1KJmbUpXfw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvtJ3aLl/oI0OWDcOPtanHy8GzS5treQKWb93RzaDJp8Mbme1K7uGoiP0QSaEVzPs
	 5rpgeGaBCG5Mvk2aYR15vfzNr/xHTF2JtiQRm+Z3Qpq71ltZ9vktLZNDoosUnErIz4
	 57yK7COK3YyXXEtgzo9mBJifL3PSxdeL/Sgz+Z+Ns8iojJOjKdkgp0yLvIXfErJfU8
	 N8xe6AGjqkpcon1wnYEsiqmQM27EcYA0OmIvSn9qUWPIFUejRxu+pUzlFt3ceOGdgr
	 dufpFsxh45SCGS6XBdaGGmBP5Z24r/LGdepE19KCagCzkX5UURO1WtuFA7aJld1cYK
	 HIO2hBEzGvZGw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 5/7] spi: topcliff-pch: fail the message whose buffers cannot be allocated
Date: Sat, 26 Dec 2026 19:49:51 -0500
Message-ID: <20261227004954.3107355-6-sashal@kernel.org>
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

When pch_spi_set_tx() cannot allocate the buffers of a PIO transfer, it
tries to fail the messages waiting in the queue. The message that needed
the buffers is not among them, the worker has already taken it off the
queue. The worker goes on with it and with NULL buffers: it reads
through the NULL pointer if the transfer has an rx_buf, and reports
success for data that was never sent if it has none. If no transfer has
finished since probe, it waits forever.

Return the error and end the current message with it. Leave the waiting
messages alone: they have nothing to do with the failure, and
spi_async() promises FIFO order for the messages of a device.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 47 +++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 341430cbc7de9..500e932caa1c7 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -530,12 +530,11 @@ static void pch_spi_flush_queue(struct pch_spi_data *data, int status)
 	}
 }
 
-static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
+static int pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 {
 	int size;
 	u32 n_writes;
 	int j;
-	struct spi_message *pmsg, *tmp;
 	const u8 *tx_buf;
 	const u16 *tx_sbuf;
 
@@ -575,19 +574,8 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 		}
 	}
 
-	if (!data->pkt_rx_buff) {
-		/* flush queue and set status of all transfers to -ENOMEM */
-		list_for_each_entry_safe(pmsg, tmp, data->queue.next, queue) {
-			pmsg->status = -ENOMEM;
-
-			if (pmsg->complete)
-				pmsg->complete(pmsg->context);
-
-			/* delete from queue */
-			list_del_init(&pmsg->queue);
-		}
-		return;
-	}
+	if (!data->pkt_rx_buff)
+		return -ENOMEM;
 
 	/* copy Tx Data */
 	if (data->cur_trans->tx_buf != NULL) {
@@ -621,14 +609,16 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 	/* reset transfer complete flag */
 	data->transfer_complete = false;
 	data->transfer_active = true;
+
+	return 0;
 }
 
-static void pch_spi_nomore_transfer(struct pch_spi_data *data)
+static void pch_spi_nomore_transfer(struct pch_spi_data *data, int status)
 {
 	dev_dbg(&data->host->dev, "%s called\n", __func__);
 	/* Invoke complete callback
 	 * [To the spi core..indicating end of transfer] */
-	data->current_msg->status = 0;
+	data->current_msg->status = status;
 
 	if (data->current_msg->complete) {
 		dev_dbg(&data->host->dev,
@@ -1157,7 +1147,8 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 				    data->current_msg->spi->bits_per_word);
 	pch_spi_writereg(data->host, PCH_SSNXCR, SSN_NO_CONTROL);
 	do {
-		int cnt;
+		int cnt, ret = 0;
+
 		/* If we are already processing a message get the next
 		transfer structure from the message otherwise retrieve
 		the 1st transfer request from the message. */
@@ -1206,16 +1197,26 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 			data->cur_trans->rx_buf = save_rx_buf;
 			data->cur_trans->tx_buf = save_tx_buf;
 		} else {
-			pch_spi_set_tx(data, &bpw);
-			pch_spi_set_ir(data);
-			pch_spi_copy_rx_data(data, bpw);
+			ret = pch_spi_set_tx(data, &bpw);
+			if (!ret) {
+				pch_spi_set_ir(data);
+				pch_spi_copy_rx_data(data, bpw);
+			}
 			kfree(data->pkt_rx_buff);
 			data->pkt_rx_buff = NULL;
 			kfree(data->pkt_tx_buff);
 			data->pkt_tx_buff = NULL;
 		}
-		/* increment message count */
 		data->cur_trans->len = data->save_total_len;
+
+		if (ret) {
+			spin_lock_irq(&data->lock);
+			pch_spi_nomore_transfer(data, ret);
+			spin_unlock_irq(&data->lock);
+			break;
+		}
+
+		/* increment message count */
 		data->current_msg->actual_length += data->cur_trans->len;
 
 		dev_dbg(&data->host->dev,
@@ -1229,7 +1230,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 		/* No more transfer in this message. */
 		if ((data->cur_trans->transfer_list.next) ==
 		    &(data->current_msg->transfers)) {
-			pch_spi_nomore_transfer(data);
+			pch_spi_nomore_transfer(data, 0);
 		}
 
 		spin_unlock_irq(&data->lock);
-- 
2.53.0

