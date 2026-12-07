Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637595;
	b=cV9wh3I0e62kY577gmybqh+3fVth3yxZWEFp+HSwuMHIBcDjHaqwd9F3A5SwgMCMzHtX
	 6zbbnn+KhHNP9z9HA8udjh+s+3GRJ4eqkrOzIJp1NFJhI35y6TLTRjyKPa5SFRYR7Su4a
	 ydy/wQZNywmkXhPO09/mDnAreVzhZGveQRtOV0ZzPrmU/etv6gpkvWgwVualgMqjT9VfT
	 rssin0nwBQYDtWvLiejMe56Wslp4RrgryuYdelPGW5AAiQ3cSaQN80gg807RbdVsyxXaI
	 2Le60iKG3wxA0jtuLFqn1VjHubaWerBomwOxVbY0jIiZ9qbWZsq5T62tvLxSj5q6E/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637595;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=c+cyOMjGZf2yFblRm7/iBOFHKUbryvOSpVbw14AGMrQ=;
	b=Gy5ygxFDub0BVXZAIWQkEMAS/XYyxJ6NzTOIjhnF3XfnrTvxSDsBpoDTb/P3mNSu5tqs
	 3UPE3InB/vy9fr6DfPe+/vYJ5kPGky7tgj8Qi6KoxNr/8EQfCCh4SsNz7Z1ADZJ5jxZhH
	 ycitmJlNKT6vReX2gZ/kVWDfPvu1nE58T3/YDsSYfOFQwU4mEAVBr68VkmcZ1SXXONBQ4
	 gOFA6fA9AzEiaxbyBVFkZ14Wo5CoRkynk8Nv+WSvbpy+7RU+j29kfEhmuV7CjwjDyOIsG
	 lHwx4Mcj/+Q6sOFntEWyBW+W4yyMYPkio2FfHnTdN4/PjzCAwpFOH8+zccmg3mcyviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaW3focr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA01606A31F
	for <linux-spi@vger.kernel.org>; Mon,  7 Dec 2026 09:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaW3focr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635321F00A10;
	Mon,  7 Dec 2026 09:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637595;
	bh=c+cyOMjGZf2yFblRm7/iBOFHKUbryvOSpVbw14AGMrQ=;
	h=Subject:From:Date:To;
	b=AaW3focrjCEkPzTrDUuHnotNd3XqH/z7gPVr3P+aslXHRDFlSi8W7cSguAc7pB7oD
	 KxmU4NQAydPrMRrMDiPMjGTV1iW/snTI3+SWNbhWWGd7ErzbPWFYiGc3MhTDPu68GA
	 BXqB/SJHjQPrEx7GWUXPWe2bMwgSi4f3qFjO4ayfDWW9LdfHNTGabMKgimW2Ccnz+V
	 kNUSrBuF8hbX+rcz9XplDr/aB1UFaK4NYgl/Efvp1TfJFOpBgtidEh+qJskxuTj1Gz
	 vVQ7aAapaCirVBNjhDmfpkiyw1qLWN9V9ROqJq5zixG91LbaOqN1oDGGkDQ8M8qzVJ
	 Xz+lNVJZKVCzQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C193808236;
	Mon,  7 Dec 2026 09:59:55 +0000 (UTC)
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
 <179663759380.3541499.11059347410630150817.git-patchwork-housekeeping@kernel.org>
Date: Mon, 07 Dec 2026 09:59:53 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-12-07T08:57:23)
  Superseding: [v2] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-11-30T02:39:34):
    [v2,1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller binding
    [v2,2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
    [v2,3/5] spi: dw-g2: Add support for indirect read and write for spi-mem transfers
    [v2,4/5] spi: dw-g2: Add support for SPI-NAND devices
    [v2,5/5] spi: dw-g2: Add support for memory-mapped XIP

Checked 265 series in 3.85 seconds.
This project currently has 17348 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

