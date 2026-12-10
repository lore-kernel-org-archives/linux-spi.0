Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864309;
	b=Mhj/oiitRNRzgv7e7FzuqcZUNqDm+9wWc/XBC7NZf1r55ZQquffGGvHKtIhsbWe4IZYm
	 tWslOePsGPglexYsHGWZXhGZ//++77lRX3Ft4k+QXNu1jOjNdmDyAjbc6eZvs0MBbp67G
	 OWr++4gp1oih0dpZW3hmHTKMS+tbaGhPHxN2XS9i8ng1K1HtqjXwlhfQRhTeU6DUFUZU+
	 /oM0BtZoGWkY3JWUme0M1gSOxeAXl1Up2ZNsxYJrXSw/fL/SK/Nnlw1DBV9ftzLUfzKCS
	 hZxiV9FmP1Yd2ETjHknus7e5d+XpBGP8mqbUmrC8vcraDDekJtYqgKw2eIBOUaqvoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864309;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=G4J4puEDdPBblIJIn/65XTUah2SKfRdFXOrL2y79q40=;
	b=vz9utM9BCSAiIZp2AygfoGV70ng0SZuClqVF0st4PKnGNbd3s/SPfTajz5tlUOW7wTro
	 zrrEhfgrdUpB+T9tSdjNn1qFsRiygk7RFuSX4P1wA5rXmBGWrVWdcdpjH4lxfBy+7IM6b
	 h8CEqRsjgktc5+3YmvwTrtEGXwjH+olg2b6HOjt+csjy1Xd/N/R9MF0SQzfRYw5Knhp+H
	 maZS7AEzbQ4MOZJf2yHMCIcLPcmt+2vkVAVbFdiPpGNaOHquOXsCcYlfIgm2CZFeCH4Oo
	 /ZLSs54kLpUUzOu9BQxJLnOb65WE3ztZfLwoWmufmRKZ84AkV0Tv+fpLs++tWu+zJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOfQa+bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30AD606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 00:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOfQa+bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4E81F0092B;
	Thu, 10 Dec 2026 00:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864308;
	bh=G4J4puEDdPBblIJIn/65XTUah2SKfRdFXOrL2y79q40=;
	h=Subject:From:Date:To;
	b=WOfQa+blf7EgPWbuK8MmUV5iIYewBfEgTcgAWOjAFc6+1XFvh736R/3+DtrFhRoin
	 RnlN9L0bNTd+6VQvm+SfqmNTv3BVJzgJ+CT8yazAddI4IMqZTCn31KWakp//2iXhac
	 Ag58/b5NSRoPVipFKNyPYbeQgfldrhrfGr9eQ8INj0dDw6SEvgQnbrsoohGn0gUwte
	 9502lAEvInfzABibsOUdXkwAENz0hy4J+fz9iwYTjroqXfjis4cfTNxMAgmolTre2x
	 iv9lA1GD78+lhkGiLqxrjbIeNXWahBqA2sCYmf8gZDOpiYTHA6QrlC2hLsvCOfWrGa
	 wtJIPAuMBr1IQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C28380AA52;
	Thu, 10 Dec 2026 00:58:28 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179686430753.2733028.4612188055127576558.git-patchwork-housekeeping@kernel.org>
Date: Thu, 10 Dec 2026 00:58:27 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v18] spi: pxa2xx: PM fixes, teardown overhaul, and LPSS restore for MacBook8,1 (2026-12-10T00:11:50)
  Superseding: [v17] spi: pxa2xx: PM fixes, teardown overhaul, and LPSS restore for MacBook8,1 (2026-09-30T16:06:26):
    [v17,1/6] spi: pxa2xx: rename local status variable to ret
    [v17,2/6] spi: pxa2xx: introduce clock enable and disable helper functions
    [v17,3/6] spi: pxa2xx: acquire active PM runtime reference in interrupt handler
    [v17,4/6] spi: pxa2xx: overhaul teardown and suspend sequence to synchronize IRQ before clock gating
    [v17,5/6] spi: pxa2xx-pci: restore LPSS private register state across S3 resume
    [v17,6/6] spi: pxa2xx-pci: disable DMA and runtime autosuspend for Apple MacBook8,1

Checked 267 series in 3.26 seconds.
This project currently has 17375 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

