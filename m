Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332597;
	b=eS773H+o/sl27U4SsnM2OrhVnQh7AHUz+xNnXmkOkWu12BPwVeBESnFx8qq0dk+P7rVJ
	 C3rEI1UCEf0fJLPFpflz4t+59tDrUGrXx2UjgNL6DSdYiX4ZXBUADk/DEnwnznBtUB8UX
	 aXx2ilKk2xLEVAOKP6hYMuPE/vP8B1GgeQwLhkyqZDzGHvRYsHvR9Vm0hsU0YKUlrSPas
	 HKoj+ZHUQZuLNSlfSRWYOhRYvI0WMaWwMH8VZ7WDGqgKm9U+PttjjF2RvjnsIYXWd1BSH
	 yU2q55GDStNmwMxSWKC+rD+Ezt3oglIinXOARSX6ai37PUBxRdtYAd+Ab5SMckVsnTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uLd0vdl/h+/2pRrBfmrLjccXUimwbSMXDitJ+YqodMk=;
	b=SfTuS6hlG7C1NIm8b/LmUil0ErP+GYu6NkF3/oTutV2RWFZbjWLNdO1LzBh/ZSf2Bpn0
	 /hmc/euDG6KlASwQ4WLJoaz/orT69pYDWt4gCJtvTN1cVNOyOEAjANRK80IMewOz2XH7u
	 8x3H1BL9G+J1/emUCd8ioYnurVP+KftkpiS9qtoq8TxKr9g8YR0pX/p4xjF09ZfJ9Ijzp
	 pSVIFNxngrPaTGD7S1/riG52fKJ4tPbOdHq7jSAcj9hj/1Kc8AFxVf2JmwkGRfZ7BHyIO
	 YoAa6Tc3aRC8pK+Thtwp/4jRSw7SNw0kyD+jKefuIgN2JLQBzgk7WZAJQEwKepzvFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbikA0Y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6CE606A31F
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbikA0Y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529421F000DC;
	Sun, 27 Dec 2026 00:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332597;
	bh=uLd0vdl/h+/2pRrBfmrLjccXUimwbSMXDitJ+YqodMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbikA0Y2HguxDBNSOUv4vAdioUinn04VGGqavM5BMljOd8mjCEuaA3SL3z113owSz
	 0RxudYH6BRlLn89Eej/CeX3ztEbC8FY1iwY0yYYPyYFj3KKhOh4/W+PVQ/haf+p1Ej
	 xaNV+D2NkAUsjFaO9cg2sZjcjsdqfemkgTKP23Tc17+R3aw35YHWEHttdJMHJ7uG9/
	 juV8AH4hRqu2zEcQX7XdotR9s2DvqUczXDG9byTZHTfEtAn0rnAymZHXakM3b+8T7V
	 uwF7ldB9olU7YYssd/cupzQNaQD62H5lX1Efv0LyzAaJnznM0TcN2aOmKfkREcFANU
	 3wM2bC/sy1FOg==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 4/7] spi: topcliff-pch: disable interrupts while the worker holds data->lock
Date: Sat, 26 Dec 2026 19:49:50 -0500
Message-ID: <20261227004954.3107355-5-sashal@kernel.org>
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

pch_spi_process_messages(), pch_spi_flush_queue() and
pch_spi_nomore_transfer() take data->lock with spin_lock(), so
interrupts stay enabled while the worker holds the lock there.
pch_spi_transfer() takes the same lock and can run in hard interrupt
context, because spi_async() may be called from an interrupt handler, as
at86rf230 does. If such an interrupt arrives on the CPU running the
worker while the worker holds data->lock, the handler spins on the lock
forever and that CPU hangs.

Use spin_lock_irq() and spin_unlock_irq() in these three functions. They
only run from the work item, which starts with interrupts enabled.

Found while reviewing a fix for a report from slockdep, a static
lock-order checker.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 2b2610a342aed..341430cbc7de9 100644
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
@@ -633,9 +633,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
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
@@ -663,9 +663,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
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
 
@@ -1121,18 +1121,18 @@ static void pch_spi_process_messages(struct work_struct *pwork)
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
 
 	if (list_empty(&data->queue)) {
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 		return;
 	}
 
@@ -1150,7 +1150,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 
 	pch_spi_select_chip(data, data->current_msg->spi);
 
-	spin_unlock(&data->lock);
+	spin_unlock_irq(&data->lock);
 
 	if (data->use_dma)
 		pch_spi_request_dma(data,
@@ -1161,7 +1161,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 		/* If we are already processing a message get the next
 		transfer structure from the message otherwise retrieve
 		the 1st transfer request from the message. */
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 		if (data->cur_trans == NULL) {
 			data->cur_trans =
 				list_entry(data->current_msg->transfers.next,
@@ -1177,7 +1177,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 				"%s :Getting next transfer message\n",
 				__func__);
 		}
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 
 		if (!data->cur_trans->len)
 			goto out;
@@ -1224,7 +1224,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 
 		spi_transfer_delay_exec(data->cur_trans);
 
-		spin_lock(&data->lock);
+		spin_lock_irq(&data->lock);
 
 		/* No more transfer in this message. */
 		if ((data->cur_trans->transfer_list.next) ==
@@ -1232,7 +1232,7 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 			pch_spi_nomore_transfer(data);
 		}
 
-		spin_unlock(&data->lock);
+		spin_unlock_irq(&data->lock);
 
 	} while (data->cur_trans != NULL);
 
-- 
2.53.0

