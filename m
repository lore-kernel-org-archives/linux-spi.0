Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436442;
	b=1VwXzYgdxNvSs5N0JepJcmblK6dhIYvt3By+R07mgEV0SkH4oNrOCsMQhJYlE1rIb/cT
	 jDj3JQmF6ePySP/BS4CdL0lkvQDhUW8mUOf2hR9k3itbaWfl7CDciCYl08GWSMRL9Tpsb
	 Wi053ptbkULnustxvefcbBZIYhWWT9Bi/n7NoM8vSYwvBUqW6emyrZJYRtwV1Juf5SLkZ
	 SxB7GoVfm/GhM9fg6zMnzP3tbtCjf6oCXc/0CBRyGL89T05VYG9ngpaGPx14YZjVMW2UA
	 rWNyJaYNYKRqo/FPRgVysDJzu8dMGLYrYuLOcvmAiIXQKKqNrENYa0psBY3sklUFT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WML4cwID0qe5bHUmus8rcgSgK7ddmTrqoLuxDhX1UJ0=;
	b=jxTw2Wa5bHdmgN7DfKq5plrEAHo6+wbnEeREDW2d0aVjt+SKvYH9slb0ISi7E7wcM9T1
	 l/3hVq87uAnsATezFGYXc0u2LgimpAxVSUls2PYc6ikRxs+okB2gJZxXFCAFhu8+bXgiS
	 Gj+cieA/XE/nN5zrhcD4RgyI0tseYLal2jD2jFeIOfr7WlEwZNoqE1FYjIUGf0hMNair8
	 nUlvIvFhKV8KJQ5iHNWVX2/vpTJFKB52s5VF4ANLOtSIe32UDBVaNv2MlCAI28nsAReA1
	 4ba7yhg4/EkanRYraCbhzrbguYlc+4KINh+VAv3IjF+1QKlgX33JlQ8Vt8cmLtiGTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPgaTh9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356B7606A31D
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPgaTh9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA7E1F01562;
	Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436442;
	bh=WML4cwID0qe5bHUmus8rcgSgK7ddmTrqoLuxDhX1UJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DPgaTh9L2bUqCImgjDo35rsb6oUAZXs8/lpRZCgo4Lc3ttg6rtcdAoHjhgq4amVqY
	 M2E4OXyM+EZWZrwddHj+GzKeBNG3ggBrCnDHgT4L4YVOIcGv1tKq1JBT3SfbAVH8q+
	 kaGxTCkrRRDHwocgmmZwSrLxEcuGVh+D69q8sM6B/zwwew2S4itJdo5d1DPjRvDZAa
	 xBbRL0DTikykTs0T/uMz/0GX+E/YiwWlQ9/OZHtAQGkS3ayUb4KqFRu38LX8tCmmOa
	 RHYwQ9fKq2d/iihBfogU0KjlJqA8+R3oy5n7y+jpAQC0GW6SNLYk38OBpZoTV9zN8n
	 iIY3ix7EImzVA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH 3/3] spi: topcliff-pch: disable interrupts while the worker holds data->lock
Date: Wed, 16 Dec 2026 10:53:59 -0500
Message-ID: <20261216155359.897024-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155359.897024-1-sashal@kernel.org>
References: <20261216155359.897024-1-sashal@kernel.org>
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

pch_spi_process_messages() and the functions it calls take data->lock
with spin_lock(), so interrupts stay enabled while the worker holds the
lock. pch_spi_transfer() takes the same lock and can run in hard
interrupt context, because spi_async() may be called from an interrupt
handler, as at86rf230 does. If such an interrupt arrives on the CPU
running the worker while the worker holds data->lock, the handler spins
on the lock forever and that CPU hangs. Any client of the controller
that submits from its interrupt handler can hit this whenever the
interrupt lands in one of the worker's locked sections.

Use spin_lock_irq() and spin_unlock_irq() in the worker and in the
functions it calls. They are only reached from the work item, in process
context, and every place that takes the lock does so with interrupts
enabled.

Found while reading the code around a lockdep report from slockdep.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index b7caff9f2aa7f..2291eefb4282e 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -518,9 +518,9 @@ static void pch_spi_flush_queue(struct pch_spi_data *data, int status)
 	struct spi_message *pmsg, *tmp;
 	LIST_HEAD(msgs);
 
-	spin_lock(&data->lock);
+	spin_lock_irq(&data->lock);
 	list_splice_init(&data->queue, &msgs);
-	spin_unlock(&data->lock);
+	spin_unlock_irq(&data->lock);
 
 	list_for_each_entry_safe(pmsg, tmp, &msgs, queue) {
 		list_del_init(&pmsg->queue);
@@ -624,9 +624,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 	if (data->current_msg->complete) {
 		dev_dbg(&data->host->dev,
 			"%s:Invoking callback of SPI core\n", __func__);
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 		data->current_msg->complete(data->current_msg->context);
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 	}
 
 	/* update status in global variable */
@@ -654,9 +654,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 		dev_dbg(&data->host->dev,
 			"%s suspend/remove initiated, flushing queue\n",
 			__func__);
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 		pch_spi_flush_queue(data, -EIO);
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 	}
 }
 
@@ -1111,12 +1111,12 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 	data = container_of(pwork, struct pch_spi_data, work);
 	dev_dbg(&data->host->dev, "%s data initialized\n", __func__);
 
-	spin_lock(&data->lock);
+	spin_lock_irq(&data->lock);
 	/* check if suspend has been initiated;if yes flush queue */
 	if (data->board_dat->suspend_sts || (data->status == STATUS_EXITING)) {
 		dev_dbg(&data->host->dev,
 			"%s suspend/remove initiated, flushing queue\n", __func__);
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 		pch_spi_flush_queue(data, -EIO);
 		return;
 	}
@@ -1135,7 +1135,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 
 	pch_spi_select_chip(data, data->current_msg->spi);
 
-	spin_unlock(&data->lock);
+	spin_unlock_irq(&data->lock);
 
 	if (data->use_dma)
 		pch_spi_request_dma(data,
@@ -1146,7 +1146,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 		/* If we are already processing a message get the next
 		transfer structure from the message otherwise retrieve
 		the 1st transfer request from the message. */
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 		if (data->cur_trans == NULL) {
 			data->cur_trans =
 				list_entry(data->current_msg->transfers.next,
@@ -1162,7 +1162,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 				"%s :Getting next transfer message\n",
 				__func__);
 		}
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 
 		if (!data->cur_trans->len)
 			goto out;
@@ -1206,7 +1206,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 
 		spi_transfer_delay_exec(data->cur_trans);
 
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 
 		/* No more transfer in this message. */
 		if ((data->cur_trans->transfer_list.next) ==
@@ -1214,7 +1214,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 			pch_spi_nomore_transfer(data);
 		}
 
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 
 	} while (data->cur_trans != NULL);
 
-- 
2.53.0

