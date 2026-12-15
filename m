Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376206;
	b=i3hYMxlfAcq6F+o8nXN4/62m6p0PpeuT/FDzdjK/zsXwQ4BdV4HYuZaWkyJdn6IxrDZ9
	 1Fe+KUwR3jjUqcIBUxogVOevmg4gHSDjwd9qaqDYELJtZ0i4OySIjxBSiBKQrn9hCn5tQ
	 zs/K1+mbtPZ5VzYRzx7DwTpKF4zwCqgGbOoNDfCi67bQNjStHrSIvGDTEal4Z3Nk9OSt8
	 VI8Mj9xmfRWnJg9rnddmSi59GBnml4bgRW7j9GH6yGlmE8/jss1JX1Erb+yB0f2sIWq+d
	 FAeAXPmbeqxGdRseSLwx1IGGKgnBFl8Ig9FrSQwsnn/W0ITVoVu1B+t41zau3vg2k8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=s0lsqVeNK6674vSzqay6lp/Xc2jv7574XgQLtahXepM=;
	b=rsBHeL5a0IQZDvfpdy0sRbEC14P/yfNyTckeUN4QmZd90/2E0iHzDAv+NvEsKm2o5LUM
	 l0mEoGl5PMTdI63d+NW6qcuxq9CmbxGIAEhRA+7oRziiDoQL1QEt8PbvAfsSliNl0FKPI
	 aY16CgZ8HsQO8Nxhm5g3DLCcivBaMmjrW/0Xo02WZZRRTy1PYeA8LYifTLtokzLWLmW9T
	 YJLqGnpb6njnU8gVyUW1z7g+4BQw9+sQykuCwsKXg0xz1Oa/NFSsCvud223J+1kHe5RXC
	 NC6E5XHXj/z1S8+C9HQoLbEbNa7zIf3sdAEnmBFWCiU1Bxmase7AUEbKMdtuAYy1QDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ozcbh/x+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCEB606A321
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 23:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozcbh/x+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1EF1F01564;
	Tue, 15 Dec 2026 23:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376206;
	bh=s0lsqVeNK6674vSzqay6lp/Xc2jv7574XgQLtahXepM=;
	h=Subject:From:Date:To;
	b=ozcbh/x+IQw+KwaLdMrDd20PzoJowhS0HAhjRPmVnigUR1X4rRjzeENdH+SGNpX/u
	 qmXbxM1nPMthR+dPXiz3mcWcglWGkNxU8DeAQbQB2PWdnFSx1kbBqngnGvmLQtSH4u
	 n3JxNy9Lc5JvynyJk1/Ygh95Z17O1r246oDMDb0ZsQVmfDoqP90wSZUwrq5d89QZdV
	 ASR+lEgC/Z/VuHVNlUMetk6d1GfMViDgE5oAe70GxUr8vnRdJefMswbOdU9RTXUPbu
	 MI3lTr7gRjffk+Rc7WxmfNj+xaAFSGHk226IYg+W1wlN3hl7qRwNb0QFG2gTt5ixn9
	 3MwOxAC2m2cQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5BFEA392ED29;
	Tue, 15 Dec 2026 23:10:06 +0000 (UTC)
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
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179737620487.723307.17805448650967563535.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 23:10:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: virtio: cleanup and small reworks
  Submitter: Francesco Valla <francesco@valla.it>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1240529/
  Lore link: https://lore.kernel.org/r/20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it
    Patches: [v2,1/9] spi: virtio: rework transfer setup
             [v2,2/9] spi: virtio: mark virtio_device_id array as const
             [v2,3/9] spi: virtio: cleanup includes
             [v2,4/9] spi: virtio: drop redundant buffer pointers
             [v2,5/9] spi: virtio: convert to cread_le accessors
             [v2,6/9] spi: virtio: simplify transfer_one return path
             [v2,7/9] spi: virtio: use variable instead of type for sizeof()
             [v2,8/9] spi: virtio: harmonize freeze/restore error messages
             [v2,9/9] spi: virtio: rework private data management


Total patches: 9

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


