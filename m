Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526709;
	b=GCHAZa84PAsbeXdnH1TwBMmZPkpKbrDjDtWU1m5GQxHRtxIhqq2Ue1ft8iBf9V5Lrb7T
	 d4wncj3K81Yi+ZLPKCtqTD32YXl1pNu3GOIUll2degSbIz76hBmshtuXyXKMTCC/9lTsd
	 2IloO1vhzEqZQfQXVY1NvFweKsycRIHAan/mdz6Bmf/8gMWBwkODJo4S/G5k+HRrpI6kg
	 2wKMxndsvK9aPn97+JQyvO0PBsasW1POb4Wtp/Tyrrt//AipYu3QWtNTkR+TB91CdkkW2
	 25kBwpMBOUyPzkDg2BLTub+gufOogBHgkVBucoja/F4mvjbI/rZrax4QMEtHwaK5iiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526709;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=92ilpkPRaty842vbHv5derINDPttHcJtZ+Nc/k9wc8M=;
	b=qt15bGWsTHtdYqxI6SPqO24DAfZLbEtpqJKkr8V3CdDdGER31hL4ZfSmTS3cJZpyOopB
	 hqFAVrfrqLfd9ZXHyrxtU/AeDHDkVVNd/+E601G9I6NQhp0CtXVkEpJ4PX4w0n4M5KbUZ
	 x5geFROjDrqv6vqmovo4Ogxc90sz5/kzOmIHLhto8D0kNpokRIUQ5DcdScA0r1DfFcuIn
	 QCEaEqkvfUW9HjgDHzBM1fdBlREjdPUOHzbcDzci5BSB5u7QitduZ1wCBzB66/OuB2VUW
	 ljGSmjiUWDBLJ0v00v8YpiHrtmq+WUOdLXnsHgevx5qqQkNgeXd1vjeKQ02eFcGk/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfR6hghL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBB5606A33B
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 16:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfR6hghL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CA31F000D9;
	Thu, 17 Dec 2026 16:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797526709;
	bh=92ilpkPRaty842vbHv5derINDPttHcJtZ+Nc/k9wc8M=;
	h=Subject:From:Date:To;
	b=gfR6hghL5ewJ5Z68/Q/iucxqgnjQLWieldGxz9zeapVMdAZlk8pNPsKYJIIMVzHrN
	 Sx5vI+Zo9Dz4IsCDs2FxMqjfcUtDcBijZOlb4GKZMQbl38LZWfdy07BEilMyXs1zpG
	 Pw8DdFfY6ZQpmNk2ILIQq7emTYv8Ci+TulW3bxpbHJZ++gaoS8Bz3sRinLC1d5OABQ
	 Tc2u6e65l9CGsbdHL2UuCyiL6rddBLHzHjSPSnpcEee6P8fkWskoy5MyD43Qil7vVL
	 zP0jrYWg779rVoSE7baiUdOalaQyIZeWqg8lVysf3o1Gh+Hf27mCYohm1056KFDcII
	 3xaVVXuQQoT3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5D911380823D;
	Thu, 17 Dec 2026 16:58:29 +0000 (UTC)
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
 <179752670791.557477.12057227347890873408.git-patchwork-housekeeping@kernel.org>
Date: Thu, 17 Dec 2026 16:58:27 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: ma35d1-qspi: Fix continuous reads (2026-12-17T16:22:52)
  Superseding: [v2] spi: ma35d1-qspi: Fix continuous reads (2026-12-17T11:44:29):
    [v2,1/3] spi: ma35d1-qspi: Drop a pure software limitation
    [v2,2/3] spi: ma35d1-qspi: Reschedule during long PIO transfers
    [v2,3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer

Checked 278 series in 3.00 seconds.
This project currently has 17450 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

