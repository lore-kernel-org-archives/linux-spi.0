Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436441;
	b=3/nv+WX2d6WG3jkn9GouGK0u1Z2blpjUuOBvI4fRZ17h5YrdX0izL4kOZBaEE+QzhHC2
	 w06niJTaS1DqaFY5kOKqMArmoT79CuTVsjRud4cLp2MQYBTZf3uyXcNFk2rYu7whzTgLO
	 IG0C6XytZISrxphNcZQOWe507GBG8eu0hg94Ile54DjLfePKOGTCyDAcwMOeM2zoVQjwC
	 QSplDo8bHs5X9AuW/oCUBP986pJ7cC8zUgU75z3BeFxepkp0o6ybk8SOjMX/aFrylDwVF
	 nvoMI/yLk89K3U/qSDIKBa4knwut7NnC+5zwqtsl0vmn0c5tC7EBixETLXoJLbRi9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=txl85oNG4DngbDZauMn8+D7HL/ey3BBLzROCcWsddIE=;
	b=cxzx6o1RhCkfgYYaAa1QcrCoF1nPGcxHddo3/O6q+FZfJ9JdUGcTZj+EaOn4oLlJ8JsX
	 eGRGsPAFNO56q7LhA2rJ/xvkplvWdmMQ7y/2j8XT51x4Hzy46O4mWIJZ1wcHGiA3scGAm
	 QmhNQiUyEERfhSf4SrD5W7cziy0YeHhCIg1YkLxD+aSNMo0Y5sg+QoewBJyJlV3hC0fRI
	 25d0E9Cp8Syht3zql2hGQreeykD+jYvM0ECSTe8iUq8RldFh8lkImRJ3FQcev79Xl953x
	 8V1He4OwOh6m6Kb0qBiL371UXu+B0OUM4zvN/qsfZY37YE+Rn1ATLqYyq1I2jt41ptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lncyhXId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9585C606A320
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lncyhXId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27FE51F01562;
	Wed, 16 Dec 2026 15:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436441;
	bh=txl85oNG4DngbDZauMn8+D7HL/ey3BBLzROCcWsddIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lncyhXIda2HB7gVG6rLeTmMadtvlzUysIexnS8/6M5JE6DSOEQYEcQerJy/6eN2cR
	 Eh6Pf3gF7qxJq5AFFIJXZX0/X4NqjK31kTIoRAHPRDqZDegR2zw03g3LVfzqLcXux9
	 BdHjbZCCOpvV2uVslyqDmTPLasio35WwoWfX+qq/lkKRGtPROfpH7CZWnQVvtKsYl0
	 ta/4wsJBrhKKio8KJjQsgRa5ojVxBcS0Nh9VDFLXgzOELBINF2VFqysrY+zdGTASnN
	 cCKeHCJaeMcMhj102ckS+GHLXMekzlPcsLw9/DUN+EmYbeJQHAD59nFDTeEo4LeAVr
	 8YH0/Jn8Xngjw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH 2/3] spi: topcliff-pch: drop data->lock around the message completion
Date: Wed, 16 Dec 2026 10:53:58 -0500
Message-ID: <20261216155359.897024-2-sashal@kernel.org>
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

pch_spi_nomore_transfer() calls the completion of a finished message
with data->lock held. A client that submits its next message from the
completion with spi_async(), which the SPI API allows and at86rf230
does, reaches pch_spi_transfer(), which takes data->lock again. The
worker then spins forever on a lock it already holds, which hangs that
CPU and every later transfer on the controller. Any client of the
controller that resubmits from its completion hits this the first time
it does so. The resubmission also takes the controller's
bus_lock_spinlock inside data->lock, the reverse of the order
spi_async() uses.

Release data->lock around the call. The worker took the message off the
queue when it started it, a resubmission only adds to the queue under
the lock and schedules the worker, and the code after the call runs
with the lock taken again.

Found with slockdep.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 635fa001394ef..b7caff9f2aa7f 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -624,7 +624,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
 	if (data->current_msg->complete) {
 		dev_dbg(&data->host->dev,
 			"%s:Invoking callback of SPI core\n", __func__);
+		spin_unlock(&data->lock);
 		data->current_msg->complete(data->current_msg->context);
+		spin_lock(&data->lock);
 	}
 
 	/* update status in global variable */
-- 
2.53.0

