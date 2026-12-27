Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332596;
	b=rVZSow/+npI0DZJp1i9iyq+PHBJgm1spSaO7dwXzqr1VzH7po8RUhC/3trZkKMyfgG6G
	 rXXZ1uYociVq66tPxmbu8LvSssg6gjOw30d01mzzZCV98OjBZfVCJ8+spZ85p6SGg39rw
	 toMtnD9tulWQnynH5KGhgIElCAfKt7V12Un6QEMWmUO3KGg0PQBKlIcvM4LY6hkHUlrFI
	 FXwmABEB3HpledLjYdfJe5KLMaYLZRNZIlc6Nqa6oo244PgFQIzJYUkZrXx0XO0bZ6tWw
	 XIbQDxdxGIXgTyTNt/anceZSoRPAfbuIE6YGTrtLFoxv1T0yMYoC1SxzLTClK69WyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ia2l88FRfMRh6Z6aofgTPdaMKHkRGHGWIff3B4EASKQ=;
	b=jpCzfaKLo3RUYiAbtOVcLi9/kfePe6KWZPG7W1K/Zv3i/230sFbm6ic8dp8RLgUnGrOj
	 gA53GsvXm9IM4iotKC93+SvFVgKLVRWGfou2fOULEMtNEl4nhXvFvl0F/8s6C8naZLh4D
	 gDjsrKoGGaFEsi5614xlsnlCe2D3bOasshzhZMb4QvL8iDQ+YpScvLU8uYaNtgG6+ISKt
	 Md2QbQ94fI3niMu0TDE2KNESr/atTW9uXewhtUSoGnRBhe4gAUtQLrrb0qdKEOASLiuFj
	 Ja03NY/TMi9LZPZLc3gVUDWHaETGkuVytzilKtLXAilwZFqncSPSE4YvMurhb74OS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/VOSS3j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA8D606A321
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/VOSS3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1E81F000DC;
	Sun, 27 Dec 2026 00:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332596;
	bh=Ia2l88FRfMRh6Z6aofgTPdaMKHkRGHGWIff3B4EASKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m/VOSS3jYnv07zzI44RiQWaBn+PWDsVSYXDMh/90YXhvnRDTfM72/ubT+SPhC6kRx
	 RcWq++6kd0dZ4fvUFI1O7VSJdLsZiXQgG5aCifQ43kMmsFScz7kX8Ghm11tckg1Dil
	 JxI9MZd2mm7O5svmWWPIXkuuSvlVdXFTBgjT4Snx+DaXtES9NtcL+vuU/JfcoacbP1
	 5g42FnjQcYQKK7QlEC12gcX05PWy6IodQQU26IuiUfw9HbfjFHXK3wQzRr+RNuMENr
	 ZvmKljLh0NSqcSoAPJeOrKnAgjknOS5H5QGjeFOeMs6XWllj9293pKYq0JYPasoiIj
	 vQfdHaqUN+vow==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 2/7] spi: topcliff-pch: fix the message queue flush
Date: Sat, 26 Dec 2026 19:49:48 -0500
Message-ID: <20261227004954.3107355-3-sashal@kernel.org>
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

When the driver is removed with messages still queued it fails them with
-EIO, but both loops that do this go wrong. They pass data->queue.next
instead of &data->queue as the list head to list_for_each_entry_safe(),
so the walk starts after the first message and then visits the list head
as if it were a spi_message: it writes the status into struct
pch_spi_data and calls whatever lies where ->complete would be, if it is
not NULL. They also unlink a message only after its completion has run,
when its owner may have freed it. Removing the driver can then hang or
crash the kernel.

Add pch_spi_flush_queue(), which moves the queue to a local list under
data->lock, then unlinks each message before it completes it without the
lock held.

Later patches remove a third loop of this kind, in pch_spi_set_tx(), and
turn the plain spin_lock() of the worker into spin_lock_irq().

Found while reviewing a fix for a report from slockdep, a static
lock-order checker.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 45 ++++++++++++++++------------------
 1 file changed, 21 insertions(+), 24 deletions(-)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 0400fbec8f9e6..9cf359954d25a 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -513,6 +513,23 @@ static inline void pch_spi_select_chip(struct pch_spi_data *data,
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
@@ -608,7 +625,6 @@ static void pch_spi_set_tx(struct pch_spi_data *data, int *bpw)
 
 static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 {
-	struct spi_message *pmsg, *tmp;
 	dev_dbg(&data->host->dev, "%s called\n", __func__);
 	/* Invoke complete callback
 	 * [To the spi core..indicating end of transfer] */
@@ -645,15 +661,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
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
 
@@ -1103,7 +1113,6 @@ static void pch_spi_handle_dma(struct pch_spi_data *data, int *bpw)
 
 static void pch_spi_process_messages(struct work_struct *pwork)
 {
-	struct spi_message *pmsg, *tmp;
 	struct pch_spi_data *data;
 	int bpw;
 
@@ -1115,20 +1124,8 @@ static void pch_spi_process_messages(struct work_struct *pwork)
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

