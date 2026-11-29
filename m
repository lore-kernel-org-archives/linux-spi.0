Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985878;
	b=kBkCEHe8J0eeaMg+g+LbuPFGLCIhZUfVb8i1rVNTpwAeOZz1XL0a/RmdtNPl9T1eLRhG
	 jUxdY1XlWj39EQzZc4GhokTZ6pj+WfSIqFILWP+SgDC5gg3VuVO1MkjmFMXdqua9myp01
	 zxUNxxlQmuWiOo1wUFoaojUrwp1AgCo092s9fVP0gXheDCOOTqEOVtzhBCvSWtY5tqGLL
	 RFNwtEGUTgsWipNU4opVwFN4br0315cZrGAdYSYxBlRtlJTVlC3x2uWo02vtsSW4iP11H
	 Oh0kpTIHQEXg1QS5s8LzY6Kp/Lng1NJcPo2zGRE9WHdtZUDd51UDvtlKRMRjNYLPpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985878;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=HUqb0NE7Acvf5jvQ/1f52SfWzQrk83j+WaJLHVpiQJ4=;
	b=1EqI0466YPyluV5MGh2cucyDXWYbxacG2j7GjOW/m6S8tJJrWH0BFBa+mqbMypxWU2e0
	 1nxV4uuizZxx/pb+sMWJuA+HDYwTLUEjU6/Jxhxls070ju522tkp1CVK10tCCzh9tTU9z
	 HAamPtJdyg3OlLHbNyEVlKwsWglN9fe3q9Dec4q3vyL93jxiGKHU7T/87ciFNesmz+XsW
	 mljh3tHQMQXiqr3YK09s6qjWTmuOB29C+prftAVRZDeopdLGZEep7/UTAWUriQifQ69oY
	 AQ5cClf5vzlyOAAb/34og6m4/ZGE00QU1G+RJYz+Brxnye78+4ASEWt7ALylJa+zRSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9qYrOtV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E25C606A31C
	for <linux-spi@vger.kernel.org>; Sun, 29 Nov 2026 20:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9qYrOtV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D5C1F00896;
	Sun, 29 Nov 2026 20:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985877;
	bh=HUqb0NE7Acvf5jvQ/1f52SfWzQrk83j+WaJLHVpiQJ4=;
	h=Subject:From:Date:To;
	b=T9qYrOtVM/g/G1grDMXhJNbEekYibGyzHY/1ytA1z2XkXcXqPkShp4vkRDrKz2LIA
	 zNhMZgDrAS9GCJmTbT5HTqHVI5Lyc0ygzvscDtElI9DqThWUAytwWP+WO0wWGLqJsO
	 MingQRi30DwztGGH35liRPyoZxsO7aROYNCBvzoGoAQzybvMt0w7cO/5n+izBFmp4Y
	 TAOO2iqUiAfy4eev1YqFLsgwBk345OgQN/1F9QI06U56CVVsqcMsJCTZWGRagcaqmJ
	 jzJffd89iSaGit1GcU4WrCyLpjd6E9sDhIPqmYCErTzZXq9ULxUIZ7tEL8aLvv7GMw
	 T7vBq05OKBKMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B0F68392E9E6;
	Sun, 29 Nov 2026 20:57:57 +0000 (UTC)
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
 <179598587638.2432624.17850033427188105590.git-patchwork-housekeeping@kernel.org>
Date: Sun, 29 Nov 2026 20:57:56 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: serialize OF notifier device removal with controller removal (2026-11-29T20:50:08)
  Superseding: [v1] spi: serialize OF notifier device removal with controller removal (2026-11-28T02:48:30):
    spi: serialize OF notifier device removal with controller removal

Checked 257 series in 2.59 seconds.
This project currently has 17298 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

