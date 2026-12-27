Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332596;
	b=Zh1d96wo0GCIW5eJzPyPiYIm1dP9ZqwAm7ZbaHx7wNeHnF8/In/8LMojJ7OzfDTsJbby
	 C3faFXx3cK+sAHg0e1r0Helt/fnqIrD+0ghdLgeTXrxpsSmaN63QKPfhb5ovB5FLI1i2b
	 JcRNcEffEyNznnq051qKXn4gBkgpIltQbEMQPj/veIAvNOo69f8YKfU/zfrHm4c+bsSnZ
	 daSLtlopblceMsZ5sc8IGb6g9kJc8rG4qU0OjNYJ7cVbVvhGhKhmmqomhWfZDkJ0kUaM7
	 ty2UfQAJYLLLIa9Ybf2eLO9+8ydR0IrtSS7AaXX95nAHg3Xc05uZur3V0ocFu6YLtWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0XOc+OJ8zy2t57eXwycYkIvBc5CLyD/z0M7UtZVWq+o=;
	b=ikaSneIbl7kpuJ/w5EdpEC1YLlUrcITScve44Fd6ITHx4EsN/ZZ8Q/MZG6XGdo0cljzS
	 +Ae5m+zaUPUTK5cprq2STu2ZnpY5FsLVXrpYqmp2EVM+JFf/sqJFzaqi3Dk7hr0fj7X7N
	 IxZ4K4aaj65aLfldY3AzCoWMjE+a5JNVeQd2aUEi0Od3DsV/zC+YWdsJA5zePmSNoAGtB
	 KMn6+NNvSCbTWxGt7Yd5+SmIcLBIvxlw73z5NmkkAm2+QJT602srqwo0pgyBkd1QGxHUD
	 hMAlMiT2lsESGFFZ+YCCR41X0fxs9ZoMgFUEMoLFSh0Ic+z7LeJFM7tYlOKnAqTyvew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+B40v1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E985606A321
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+B40v1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947761F000D9;
	Sun, 27 Dec 2026 00:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332595;
	bh=0XOc+OJ8zy2t57eXwycYkIvBc5CLyD/z0M7UtZVWq+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+B40v1mfmC0Xiov2DbtEernlOEgJpZuKGuKdJs/6FxHD6yz0VHkG2F08LxH2EtR/
	 FkTCgF/BD6dSPA+60slYGrQvQCnz7rf2c4GEGNL2pOnWK37/WOVqYfwe1O0fQl/Nw5
	 aoYUiF1ZVfYMXJjaTT58vwCqV6MBSdCZctvNNXpgiZVaXQIX4JsBv/TDaLVYovt9rV
	 LYSJ/ZyQ7QspqQcNESAyzToP2/QpgpHP9Kp40w5VxHiqyqwg2JS5QrqHq54c9rY6Tj
	 EY+C8aHnExcw1NzCbdAM+lF+Xqy3nzWfKwQbm+IToCy9g9S6gjqBPpdB3Q2Vxx56PU
	 A4mfUVCag66BA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 1/7] spi: topcliff-pch: return from the worker when the queue is empty
Date: Sat, 26 Dec 2026 19:49:47 -0500
Message-ID: <20261227004954.3107355-2-sashal@kernel.org>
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

pch_spi_process_messages() takes the first entry of data->queue without
checking that there is one. The queue can be empty, because
pch_spi_transfer() schedules the work after it has dropped data->lock. A
worker that is just finishing the previous message can see the new one
and schedule the work itself, and that run can take the message before
pch_spi_transfer() reaches schedule_work(). The work then runs once more
with nothing queued, treats the list head as a spi_message and uses what
lies around it as the message and its device, which can crash the
kernel.

Return if the queue is empty.

Fixes: c37f3c2749b5 ("spi/topcliff_pch: DMA support")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index cbe76c4ae2e88..0400fbec8f9e6 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -1132,6 +1132,11 @@ static void pch_spi_process_messages(struct work_struct *pwork)
 		return;
 	}
 
+	if (list_empty(&data->queue)) {
+		spin_unlock(&data->lock);
+		return;
+	}
+
 	data->bcurrent_msg_processing = true;
 	dev_dbg(&data->host->dev,
 		"%s Set data->bcurrent_msg_processing= true\n", __func__);
-- 
2.53.0

