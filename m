Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332595;
	b=eNTdzxYpgo1TUfgYB6yIIJcZP41m2WFSKruBvP3M/fcMZQbzTeX7OrUMyVDJYf9PpL6v
	 9VawxgfFOZceas3fsSh9EnEmI32Dgs1qBSmrJ+FqG62y5W8JIVJbVyEjIP98Q9W+whn2/
	 Dpa/kFXNKz3oRkbzHiZSjhS+pwZNN32BKF3Rq+eDWYnem0Z/ovswTYKr14nrKzlrSJCIm
	 wt6JkUWYnbsrqc2i8uJCx5ofwm98ox1/rXfyM5qzUDuHsGFzLZbEVa8+wXG+CiI4P4/c5
	 unFxxf+quw2/BUFdAzlJWKwJu2sMM8ZrOqVBu74q/jf2EYt2dri4NBo8V297XNk7QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1j4LlqF/VIvlRds/TsHhoJ1iVBZ+CnSSbMaVt4MduiI=;
	b=QlD03BhyT7DBOq0T3e+/ithuOL/RCpoJ7isrEWe17KJkPByLPYIC3PxtRz4GhMFDyChS
	 8VZR+UAIILN1+9IgqD6yjFKzsHhVD7EfLjTFtsC7kI5w+dtd5eO7LHpRmUFj5UjamOpm8
	 j7mWy80Cuh9pXb+A8yHTWt052NbbDMmmwPqL9x4L3OMWJ9sZO9nm8wCM5rXuz0H8G7Tll
	 xyZzGGwwjTpFI0l9Vi6D38JklH0txpZimBxdY02OjJHQkkRtqsMPu9KJ44/0BycUh9l7X
	 2/t6FhJdQdRkEcP7SC7zsEMo/mItjIZrouHHJjiCJJPk6eBj9/6Kk7X5p8DTVdgaNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9hIrM6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2231606A31A
	for <linux-spi@vger.kernel.org>; Sun, 27 Dec 2026 00:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9hIrM6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F971F000DA;
	Sun, 27 Dec 2026 00:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332595;
	bh=1j4LlqF/VIvlRds/TsHhoJ1iVBZ+CnSSbMaVt4MduiI=;
	h=From:To:Cc:Subject:Date;
	b=l9hIrM6wg4q1fJTine3YuynZBXqnSx9KYBqAKRvzYxVSr7IcvkwW6yLZROPHdmSgx
	 qrJIxbjVxsAatGtOkNa26P9EWIH7bpzPpbPb2snw5HF9yonMbtC9/zavpW+vyNJOra
	 lwiW7yRFpS6G4IV1yi7kGbNFHozMJzXekEos2F/CMryOA67EPdCejRmmhfMs6cRDOe
	 c/TYxWQM+BDJ8B7Lx5AX04DExAE4j5ODodCJZu5zx0kOS1bVy9p+McPerXiFN5S2Ki
	 BAgcjva2uJdkw8jsmTQ6V1NPMmc5EkarOTuFIPTwi5Pg+2tIuQ5F/6QPHXLfF8Z7sA
	 CQvb9amnDgmXQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject: [PATCH v2 0/7] spi: topcliff-pch: fix the message queue and error handling
Date: Sat, 26 Dec 2026 19:49:46 -0500
Message-ID: <20261227004954.3107355-1-sashal@kernel.org>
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

The driver mishandles its message queue and several of its errors. The
worker can run with an empty queue and take the list head for a message,
the flush on removal walks the queue wrongly, data->lock is held around
completions and with interrupts enabled, and a message whose buffers or
DMA setup fail, or that has a zero length transfer, is reported as sent,
is never completed, or crashes the worker.

The problems in 1/7 and 5/7 were pointed out in the review of v1. The
one in 3/7 was found with slockdep, a static lock-order checker, and the
others while reviewing the fixes for these.

Tested in a VM with a test module that runs the driver's code against a
software model of its registers and a stand-in for the DMA engine, with
injected failures and with delays that widen the narrow races. The
failed DMA setups were also run with the real pch_dma.c over a model of
its registers. Not tested on hardware.

Changes since v1:
- 1/7 is new: check for an empty queue in the worker. The race is older
  than v1, but the flush after a failed allocation in v1 1/3 added an
  easier way to an empty queue.
- 5/7 is new: a failed buffer allocation ends the message it was for,
  not the ones waiting in the queue. The hunk for it in v1 1/3 is gone.
- 6/7 and 7/7 are new: a failed DMA setup and a zero length transfer did
  not end the current message properly either.
- 2/7 to 4/7 are v1 1/3 to 3/3 otherwise, with shorter messages.
v1: https://lore.kernel.org/all/20261216155359.897024-1-sashal@kernel.org/


Sasha Levin (7):
  spi: topcliff-pch: return from the worker when the queue is empty
  spi: topcliff-pch: fix the message queue flush
  spi: topcliff-pch: drop data->lock around the message completion
  spi: topcliff-pch: disable interrupts while the worker holds
    data->lock
  spi: topcliff-pch: fail the message whose buffers cannot be allocated
  spi: topcliff-pch: fail the message when its DMA setup fails
  spi: topcliff-pch: complete messages with a zero length transfer

 drivers/spi/spi-topcliff-pch.c | 166 ++++++++++++++++++---------------
 1 file changed, 91 insertions(+), 75 deletions(-)


base-commit: 0328b9d681089e46e9f371431fd99b20554ccaa1
-- 
2.53.0

