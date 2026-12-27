Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332597;
	b=5jiSArDvzMlVFQWzxiFovgAbCauPAt+OY90ZanLLaYAq44aOpu4isJJjxIuLj7Eqd+y7
	 smsjA9qIDK1hI/MvNXZOqpWrXI21UWqyfs/4xD1aTvANd8mqYujKgnawg/yd1ID1W1RUH
	 /wBF3ogNp+MGB1hLDf4BW3YBP29OlzKsIjs/otpAvXU73MeRs1ev8pl5dGbRGzhCQyF/g
	 ZCruOKBvbBrNSfiSf2HU2A+BZ02vp+jU/YY0F1BkWXJmj2Lh/rHXmkH/QMCT9kydFLFdw
	 uJyDtJIOXq6z2smTtYRVgopRsf5PESphhJgAKtP2qh7nLQjo7NZR2z09R9Qc7rkQyQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CbFowsLU/JCqlYR/Lo0Qtp6wyJ3JqgsiSUwYdBui7i4=;
	b=OEM9tXIJ4LOGlmqplwPclJELpn5a+i4TT4//36LRp1U6k6xP+5nj8isJOi1vIo05CwQX
	 GiOVDMo8TXyspTcCavuSPAJCqY3/igR1Ztw5Afq6fARgaFQQio/pKSuvPYW6Uo8h3AxMl
	 3t6ZqTnRLiX5qRkxG5NLITzGIamP8vNn/ZfSkH4Mo4FyU0AIaBMgcKfHtxjOI8AF4Xebx
	 44radxuq7zsYRc75sT++OJFJO4SnK1epCIMQFSCu7WXotFmoX87YhNoiXPsmGAQmSgqhm
	 fKQa8eSikXhZaJNOmg++EVyDoguxBXoImtg1Jr+cV0VPYLWqmQCPJbC2tHaF/oPZwIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWc6Gyjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EA3606A31F
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWc6Gyjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96DE1F000D9;
	Sun, 27 Dec 2026 00:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332597;
	bh=CbFowsLU/JCqlYR/Lo0Qtp6wyJ3JqgsiSUwYdBui7i4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OWc6Gyjm/DNw8hh/boQfiojUFc4zUMTV7RvAoKU/rq+jlkI0jjnuKtp9Sz49WGj0F
	 APvo7nY+kK9zL30QBwCVhKugz0f1OvvI1G0z6QRUrDJwS7Hi+iH2oOOvTopgK6N8HO
	 8HFg9+UZVqbcfNUVKHSKFUgy+aD5B6bqO5MMU/Uvamgdr4lHEIeDYPT66d2xjYWq5r
	 6523VnG5SmqwErcHByKPk20x7sBBqamUZ/9Xubb2s70KqjZTP3wvtLE0Za5Z8EfOAZ
	 4HuYI8Y6TaW/X8d+vMPnXEeW4TzyizQQHKZMq5VFs/p91xD8fJnf5MGl9B0aMufO+x
	 muPTu+AxUiP7w==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 3/7] spi: topcliff-pch: drop data->lock around the message completion
Date: Sat, 26 Dec 2026 19:49:49 -0500
Message-ID: <20261227004954.3107355-4-sashal@kernel.org>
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

pch_spi_nomore_transfer() calls the completion of a finished message
with data->lock held. A client that submits its next message from the
completion with spi_async(), which the SPI API allows and at86rf230
does, reaches pch_spi_transfer(), which takes data->lock again. The
worker then spins forever on a lock it already holds, which hangs that
CPU and every later transfer on the controller.

Release data->lock around the call.

Found with slockdep, a static lock-order checker.

Fixes: e8b17b5b3f30 ("spi/topcliff: Add topcliff platform controller hub (PCH) spi bus driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-topcliff-pch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-topcliff-pch.c b/drivers/spi/spi-topcliff-pch.c
index 9cf359954d25a..2b2610a342aed 100644
--- a/drivers/spi/spi-topcliff-pch.c
+++ b/drivers/spi/spi-topcliff-pch.c
@@ -633,7 +633,9 @@ static void pch_spi_nomore_transfer(struct pch_spi_data *data)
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

