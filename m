Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436441;
	b=brtDmq8joOzB22vlOOKJWMTz/4xDUZPoFy6lS+sgK0139SbvVobkq1C6gB8gAvg6QRT7
	 YwVsRtoxFXzbV8PY3MOq6J1uwfAZWdEVm0xJNqyzBb8o8Q1/y5GKVdWqSFWvNiX5vMZV/
	 XGAwGqMmp2ZSioh0Yckm4az5N06yr2nUi6fRq2jVL0XvCoerFA4VURxUlTqY+kPa/cAfs
	 qCiI5wgrGoQypmtG5t5PjVhtRSxC7P0/oTnAPuGU5LfiojGss9/kKOC5M63juL4i2v9ED
	 M6coH/qebC4n1/8WwkZk04mQg5BWfpR/99+A4qnWm75AvPSBdDjFQYwUj645k0zU7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDQLDDMQoASW/UXvGz/vJVeT0Wmq4vspFU0ygZexT2M=;
	b=5bqtyO9kSM469W94VSPwKMdWHC7OWK1s5aGLcgVNue5qviMJHXaEJBJk7BrWSdm1qkCz
	 ahj+UV9RMAIW7EmLKc2jbVkaxJqRH92WpFMI0mI8hm/M9KDtA/Kgz+GUjCUKRF0b0rNAI
	 KnArt0uxfX/nxcxa87AfkmPHZxAmA3JC13irq2amsjUVKmgz9c4GFqvRJuznodFygrkUK
	 ijhrZuAYOrdh0BCUuvjc/LcKJEY32giATyNZ1jd9kpaOUh1B82KQVjh03VAJ+L9WwUf9c
	 6LVVkjD/oFbVX/eLI4bvkLXOu2XaB36YABsid47iCsiT/40Bt8oJQPWYxFy6ofOipPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBYZpxUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5F2606A320
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBYZpxUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1D81F00936;
	Wed, 16 Dec 2026 15:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436440;
	bh=LDQLDDMQoASW/UXvGz/vJVeT0Wmq4vspFU0ygZexT2M=;
	h=From:To:Cc:Subject:Date;
	b=aBYZpxUDbyrZrpdxktqtcDhWfdOJJQc9ySSJh5cT1Y8fIuNF3ODKMCagOXLQ0rMSt
	 FT+67eRuWcmktVe0V0cA4m//zVOx4fuGhPMki6eAX+mi3k8iO7aIlst3HNIJsMO7sO
	 G9/i2duiGu2cTK2xR/OhxIv11FWrqNYMJAzVJkCjh1VDDmM+Y3vFgDzbFOuK19Q8wx
	 t/iSJswJMnWJbZzHKUI6/LE2jH2A1P+WlEJE6p5vl9o/Fvj5zP2s6z2P/QTUFaAEoU
	 VznFWbyTjYISNCo/SZans8CsWtVQXPUF+8rWXCRHUx8zhL5hAW2lJ2Eb7NlU5bYmSf
	 +QqPdioifVPrA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH 1/3] spi: topcliff-pch: fix the message queue flush
Date: Wed, 16 Dec 2026 10:53:57 -0500
Message-ID: <20261216155359.897024-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When the driver fails all queued messages, on removal with messages
still queued or when the worker cannot allocate its transfer buffers
while other messages are queued, the flush goes wrong. The three flush
loops pass data->queue.next instead of &data->queue as the list head to
list_for_each_entry_safe(). They fail the second and later messages and
then visit the list head in struct pch_spi_data as if it were a
spi_message: they write the error code into struct pch_spi_data and
call the pointer found where ->complete would be, if it is not NULL. If
that call returns, the loop does not end: the head has been unlinked,
the loop test reads data->queue.next again, and the first message is
failed and its completion called over and over.

Each loop also unlinks a message only after its completion has run. The
SPI API lets the owner free a message once its completion returns, so
list_del_init() can then write to freed memory. The flush after a failed
allocation also edits the queue without data->lock, while
pch_spi_transfer() can add to it at the same time.

Add pch_spi_flush_queue(), which moves the queue to a local list under
data->lock, then unlinks each message before it sets the status and runs
the completion without the lock held. Use it in all three places.

Found while reading the code around a lockdep report from slockdep.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 56 +++++++++++++---------------------
 1 file changed, 22 insertions(+), 34 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index eb3485149e75a..635fa001394ef 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -513,12 +513,28 @@ static inline void pch_spi_select_chip(struct pch_spi_data *data,
 	pch_spi_setup_transfer(pspi);
 }
 
+static void pch_spi_flush_queue(struct pch_spi_data *data, int status)
+{
+	struct spi_message *pmsg, *tmp;
+	LIST_HEAD(msgs);
+
+	spin_lock(&data->lock);
+	list_splice_init(&data->queue, &msgs);
+	spin_unlock(&data->lock);
+
+	list_for_each_entry_safe(pmsg, tmp, &msgs, queue) {
+		list_del_init(&pmsg->queue);
+		pmsg->status = status;
+		if (pmsg->complete)
+			pmsg->complete(pmsg->context);
+	}
+}
+
 static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 {
 	int size;
 	u32 n_writes;
 	int j;
-	struct spi_message *pmsg, *tmp;
 	const u8 *tx_buf;
 	const u16 *tx_sbuf;
 
@@ -560,15 +576,7 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 
 	if (!data->pkt_rx_buff) {
 		/* flush queue and set status of all transfers to -ENOMEM */
-		list_for_each_entry_safe(pmsg, tmp, data->queue.next, queue) {
-			pmsg->status = -ENOMEM;
-
-			if (pmsg->complete)
-				pmsg->complete(pmsg->context);
-
-			/* delete from queue */
-			list_del_init(&pmsg->queue);
-		}
+		pch_spi_flush_queue(data, -ENOMEM);
 		return;
 	}
 
@@ -608,7 +616,6 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 
 static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 {
-	struct spi_message *pmsg, *tmp;
 	dev_dbg(&data->host->dev, "%s called\n", __func__);
 	/* Invoke complete callback
 	 * [To the spi core..indicating end of transfer] */
@@ -645,15 +652,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 		dev_dbg(&data->host->dev,
 			"%s suspend/remove initiated, flushing queue\n",
 			__func__);
-		list_for_each_entry_safe(pmsg, tmp, data->queue.next, queue) {
-			pmsg->status = -EIO;
-
-			if (pmsg->complete)
-				pmsg->complete(pmsg->context);
-
-			/* delete from queue */
-			list_del_init(&pmsg->queue);
-		}
+		spin_unlock(&data->lock);
+		pch_spi_flush_queue(data, -EIO);
+		spin_lock(&data->lock);
 	}
 }
 
@@ -1102,7 +1103,6 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 
 static void pch_spi_process_messages(struct work_struct *pwork)
 {
-	struct spi_message *pmsg, *tmp;
 	struct pch_spi_data *data;
 	int bpw;
 
@@ -1114,20 +1114,8 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 	if (data->board_dat->suspend_sts || (data->status == STATUS_EXITING)) {
 		dev_dbg(&data->host->dev,
 			"%s suspend/remove initiated, flushing queue\n", __func__);
-		list_for_each_entry_safe(pmsg, tmp, data->queue.next, queue) {
-			pmsg->status = -EIO;
-
-			if (pmsg->complete) {
-				spin_unlock(&data->lock);
-				pmsg->complete(pmsg->context);
-				spin_lock(&data->lock);
-			}
-
-			/* delete from queue */
-			list_del_init(&pmsg->queue);
-		}
-
 		spin_unlock(&data->lock);
+		pch_spi_flush_queue(data, -EIO);
 		return;
 	}
 
-- 
2.53.0

