Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436439;
	b=iIebwSsrd6Dzi4Qr0+pcDlE6RB6OJrVUOPMVmYWMHe5FhcXnLPt3irM5o9i41IV36GJQ
	 ieZpDsegNaUB69Xsx18O1nnweiE6uvLWVBlDF1xUrSvG6X64VU5OW7uuTB7Gvss8mrk4t
	 l+DcoW2gP16dowdpCg05E/fMN9vxGKcUwUOgEMahdBSWeyMUfgCpMOiHCpiPpFeH0u5/s
	 FAQDOKVpeFmOAE8WUVwEwDQMcLx0kJvAh/s0Eh+JzVLQE0+vlx57bZlfAL86JXb4nIrF/
	 iVdRPn4U+QvwXsNohVBqpMT4tFh1d7Rq2pZK9Adwn5mr7FMu1KOuV98tL9A8OqPFvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=czcwImAbqIn1ejRqaePTIrZjppjnbaE2sXf9gxxw9vA=;
	b=as86qzjBcZ1Z5azg0BFdhzD2/3R/m/zoIl3aXMvUIs+crCj+3PLKPdMx9a5cVGxKtujq
	 RMUin1U/md84y8i0G6zztbThXVEO277RYTMvo0VzIrF3pxzfrmDWlUrzVZ0qJAnx4hjEe
	 i3seO3ElicoGUzejM6885xeeUJmDLsuZvhWDqP8WkRzYgRdwIpKVLoxfrw/xPhwofIS5D
	 fNCmlYT2gQe4rwEbZG8ycLClE1sTAnjRyq/63FrnM26CBss4ldMl38XQMscJyTs5qXt5m
	 JijR+peevHAugd3l5CuvddXBidLSM0likC0TD28P/UWLa3iYI4VuZh+lNL+RvtjMSjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwpnY31O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5F4606A324
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwpnY31O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2561F01566;
	Wed, 16 Dec 2026 15:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436439;
	bh=czcwImAbqIn1ejRqaePTIrZjppjnbaE2sXf9gxxw9vA=;
	h=From:To:Cc:Subject:Date;
	b=kwpnY31O1lC/ceHwfrz51YMtCivewcCxbLHVEUPnfdKQY2z/JoOQC0/gMeGLQdVA9
	 D0laG0vt7vHzPpy5aDr5eTCSVQGLCEZqx2C5vjpxXdTccisScn490KfYr4Tat3KYys
	 pRPQR4PtUpiYeJcBsj3ngIroxuOQDeWUBdV0hLn5ucUIkARt9UvMb4VYZj5vjHUwx9
	 xU5YoelJSB433C6HZZxj6OvsnzFkBEiKYGaBn3nyiPf171rnpy8h5biNWWs4yobMmW
	 iFTmJfikK/rvAR/iF0I7Z932DEX7eGxUdbJbfAD4xA5qblVqRcNf7//CGnAq9Cclrv
	 UH6UUJdwaTuhw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>,
	linux-spi@vger.kernel.org
Subject: [PATCH] spi: Do not take board_lock under add_lock in spi_unregister_controller()
Date: Wed, 16 Dec 2026 10:53:57 -0500
Message-ID: <20261216155357.896713-1-sashal@kernel.org>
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

spi_unregister_controller() takes board_lock and a controller's
add_lock in the opposite order to the board info code.
spi_register_board_info() and spi_register_controller() hold board_lock
while they match board info against controllers and create the devices,
and spi_add_device() then takes the controller's add_lock. With
CONFIG_SPI_DYNAMIC, spi_unregister_controller() takes add_lock first
and board_lock afterwards, while the controller is still on
spi_controller_list.

With CONFIG_SPI_DYNAMIC, lockdep reports the inversion on any system
that creates a device from board info and later unregisters an SPI
controller, without any race. An actual deadlock needs board info for a
bus to be registered concurrently with the removal of that bus's
controller: each task then waits for the lock the other holds. The only
in-tree caller of spi_register_board_info() outside an __init function
is the Cragganmore 6410 module probe.

Take the controller off spi_controller_list and look up its bus id
under board_lock before taking add_lock, and free the bus id only after
add_lock is released. spi_unregister_controller() then no longer takes
board_lock while holding the controller's own add_lock, and a
controller that is going away can no longer be found by
spi_register_board_info(). The bus id is still freed after
device_del(), so a new controller cannot reuse the number while the old
device name is registered.

A controller that is the child of an SPI device (spi-mux) can still be
registered and unregistered under its parent controller's add_lock, and
takes board_lock there. spi-mux moves only the child's add_lock to a
lockdep subclass, so on a system with both spi-mux and board info
lockdep can still see board_lock taken inside an add_lock. That is left
as it is.

Found with slockdep.

Fixes: ddf75be47ca7 ("spi: Prevent adding devices below an unregistering controller")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index f57f8d5c04345..e670538ef2a81 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -3896,6 +3896,12 @@ void spi_unregister_controller(struct spi_controller *ctlr)
 	}
 #endif
 
+	/* First make sure that this controller was ever added */
+	mutex_lock(&board_lock);
+	found = idr_find(&spi_controller_idr, id);
+	list_del(&ctlr->list);
+	mutex_unlock(&board_lock);
+
 	/* Prevent addition of new devices, unregister existing ones */
 	if (IS_ENABLED(CONFIG_SPI_DYNAMIC))
 		mutex_lock(&ctlr->add_lock);
@@ -3921,28 +3927,21 @@ void spi_unregister_controller(struct spi_controller *ctlr)
 
 	device_for_each_child(&ctlr->dev, NULL, __unregister);
 
-	/* First make sure that this controller was ever added */
-	mutex_lock(&board_lock);
-	found = idr_find(&spi_controller_idr, id);
-	mutex_unlock(&board_lock);
 	if (ctlr->queued) {
 		if (spi_destroy_queue(ctlr))
 			dev_err(&ctlr->dev, "queue remove failed\n");
 	}
-	mutex_lock(&board_lock);
-	list_del(&ctlr->list);
-	mutex_unlock(&board_lock);
 
 	device_del(&ctlr->dev);
 
+	if (IS_ENABLED(CONFIG_SPI_DYNAMIC))
+		mutex_unlock(&ctlr->add_lock);
+
 	/* Free bus id */
 	mutex_lock(&board_lock);
 	if (found == ctlr)
 		idr_remove(&spi_controller_idr, id);
 	mutex_unlock(&board_lock);
-
-	if (IS_ENABLED(CONFIG_SPI_DYNAMIC))
-		mutex_unlock(&ctlr->add_lock);
 }
 EXPORT_SYMBOL_GPL(spi_unregister_controller);
 
-- 
2.53.0

