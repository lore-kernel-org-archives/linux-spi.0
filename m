Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415111;
	b=T42C3y9w/vbM82256Aiq9tb6b4eohhQnPuyvcneb297VR9Od6xpmi1y4/lqrybw2ilsd
	 JVUBEWZ6kzht3JDZmbHoqWEEQTcdPZJ5/BXxcbFQbu/02yga1gXFeqjWC1ADMkyWpDpqE
	 t3rTag2MrFV1Er31Iak7EBXeJ8yS4Pkv/3/P2wqQ51O1e7FVV0o/b62iZiwoaKJPRPwwE
	 bdpXAnMAFtGelyA9XgQS8Z6NOMN9xF7yyYAl/R8g1AmE7ViKfE3AAmEKXdO0qnqrcQrwJ
	 z6WMzIp4XXGlc8k7lXuAyct17Fy5dwj2eFw3Fhg80f0wumnzbtLdVPrUsbXwBKepTgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415111;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=4mgClHy2cPoU24gULwaUPkcVA7T1gzGHguQATlaFipc=;
	b=y86Xt9En+Vh8ltZGqCIoRYwGVG3AHiLLxcvMmNHW8aZEPOnNq9OuUm0p9VJ/RDXGVXtB
	 yu9UpC/Rn/LLdYDfPzXX7q2IxmcvdHmeYIHc3zoHLwxHc2tmFakK8op7dKJqDgHSGq7z1
	 6OmdddWrLLlXThBnLqTK1eO+A+IEbhiKhTajfZpJk0ZU5VCE0jnHwaioEZTdfPsd/a6/K
	 FInTUCw5jLSbuyJZltL+70yEF/3Rz0AlQDJTVqpdJtmYbW6Xes/y9krqIp+sxKqbhBL4V
	 kTf62oHeG8LrFBWS/Wd0S476S7yw4HPTZqaR/53nfmXnLFEGREPoh923Af14x8FGLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTl2jBxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2E2606A329
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTl2jBxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649901F01562;
	Wed, 16 Dec 2026 09:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415111;
	bh=4mgClHy2cPoU24gULwaUPkcVA7T1gzGHguQATlaFipc=;
	h=Subject:From:Date:To;
	b=eTl2jBxbU6BAtkfrlev+Nx3d57URx82Mc39a5oCLUFok4960blZrOogVS4CU3nPBp
	 ujWBfeSYJrJRo2EbfSnuZtqDNXy5ZdnlAWR0p8IYpto22Ur6okUxDNX1Jc6D7WaqvE
	 Z8XeEtD/wmlv11dpfCJ6MKv2Y0bXq2h/s6jSCqW95FCX4Wo+Ys6CqyNAS5DSOMon61
	 AAGptjfqkwCJWnOAkaFhu0sq9q3yms6Rj4QabH3NJaK1Vd/RNE9DxyRvjyVAo4Yihf
	 d44DgIXxq3L89ZEKclujkA/cWyKLEBQ8UpNVSMSkTWF5FdwoYQQw6KLA25e2B3xJNb
	 vz3YPgGXjJN0Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B15391B079;
	Wed, 16 Dec 2026 09:58:31 +0000 (UTC)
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
 <179741510984.1018385.10911536372589780355.git-patchwork-housekeeping@kernel.org>
Date: Wed, 16 Dec 2026 09:58:29 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: cadence-quadspi: Stop controller on shutdown (2026-12-16T09:13:05)
  Superseding: [v2] spi: cadence-quadspi: Stop controller on shutdown (2026-12-09T12:51:55):
    [v2] spi: cadence-quadspi: Stop controller on shutdown

Checked 275 series in 2.83 seconds.
This project currently has 17433 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

