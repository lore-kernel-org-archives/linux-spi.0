Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345005;
	b=vbukjdZRk2EqBD4Xb6VmanPkljOgqnjgilxubmVgHNluQQmP5qJ9XFsRNxYRt3b9gyTH
	 dUsyZ2pZ+XBvnXiA8wy9CReKPMrqapoWz1QF3E3hTJLmP67fee7gybqmzDBWBSKxWrsh0
	 l08XWuSTbp21DO7Sm6hLe+KSZg1saeAOoEOHDG/eRBSG/V+Hb1JU5YY+D/JV6a92ypufg
	 k2hkv1q92JYTZJxwIBwic7FWaP+J4Vrl3VHi5U9C0wGRXjG/n75fYFiab3b9SrMf4CBgo
	 4qkuyIg2do0A93xVwyWbjH6sLe3ei2H1gKfGO7PsgYLz1DXwO6b2Tioy7+Kvq5BCY5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=hTTupLNUmjQgGNkif9kTfdfRtmKjV5UGVoTOvFUnZGQ=;
	b=p7lONS6OX3uAGhXHhQg9Ma4KmPzJFlO/OFWDmfVkLi37My9u0E+C7vcfgfv8bNPMstOi
	 Q4TdM7dm6NgW/Su8qu8QBh0cXVHSDJQlCMGE/hjxmyq3384PT0KN2tTg+6MI/w0d/X53O
	 9ypkhNpRp5PTj/IIuA04LW4FE6+63BQkIslTIAXOgMw7lbXFhN+V4e9UsW1+url2nt9yd
	 4lKs3J5uimOyRMWI/waG8N9T8fbkSIyDFSyyuCv2W+tSnxBGJ3mVDpcD51mJ51c/cyc99
	 Q1G14Og0h8NqIhZ5gy7RndNgAPrAEAOv2aVNodQ3VAl4iNJiPI+PSnmmkss/o0cUSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBQJ2QZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B726606A322
	for <linux-spi@vger.kernel.org>; Tue, 15 Dec 2026 14:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBQJ2QZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2881F00936;
	Tue, 15 Dec 2026 14:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345005;
	bh=hTTupLNUmjQgGNkif9kTfdfRtmKjV5UGVoTOvFUnZGQ=;
	h=Subject:From:Date:To;
	b=gBQJ2QZ5T/M20Z2yUdTCv8yr5IEYhBK1E+rnYKEuFH08lzgiFUF0tsLmwsGkLwm5D
	 oAnH3KRJjhysqpTndc/jwrpY4o1AFdFb4PPaH8HQdFfWDtfHSD18CyHt3Rmf55Hqaw
	 fblTGuw0QC9y5M7kvqubEVb47ABdkDUh4DtCaivIRh3KMj7E9CsdfoXPCkJKSpPpPi
	 Ii3oDl4YIngmEB9Gu+UgGL56yg3jXi2+M3WCsk0Emr+iuU9iF0wZVgX/jUHxGJqeC+
	 v7KrQnvH4gkq3TZZSGRNdWCKRnUy1CO6WSzwDYnaT8jCF7KndsRrrG5LQC4Zj7WQJZ
	 NuQaMbXabUgwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F1A1391B0AF;
	Tue, 15 Dec 2026 14:30:05 +0000 (UTC)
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
 <179734500355.4172987.18397940577811496564.git-patchwork-summary@kernel.org>
Date: Tue, 15 Dec 2026 14:30:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Series: spi: Add MStar/SigmaStar SPI flash controller
  Submitter: Angelo Compagnucci <angelo.compagnucci@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1240449/
  Lore link: https://lore.kernel.org/r/20261211204902.2497797-1-angelo.compagnucci@gmail.com
    Patches: [1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
             [2/2] spi: Add MStar/SigmaStar SPI flash controller driver


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


