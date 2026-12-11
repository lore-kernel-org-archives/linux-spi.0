Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033502;
	b=kvzbCFI7kbn0Crz+MDv1ZRkBZkdjDH4yVX7rk5UXGovMI+Kv0xQoEDRGo84iOyjwQmLc
	 vVqExyzg2Bsvhy5t4trOwLhdVx6W0ui50Qf3j7gDxQw088tUsOfcItVI3ct836zQi1iao
	 CpWkYdLUIsR2egknMITJQGbVRhLTkQW/3r2TRCAzhB1gVI6QoVNlWigb3/fxV31xyDlvf
	 b2gSrhj2h4AlJYfCRfALAHiaeF046mOYvRQPKPIdla/aqKauxs6lSlLQK4pTrjXZkaugh
	 hXdN/ElGL9wm6Ul8zsPiHxiZMcwZWoVoKZhldqUC8S83DitfSBPd7XjLGRf1stAXEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033502;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=uBfeZL+6aa4+SLDlglo2tkqETiTgHZVOC94AQrCoWfg=;
	b=nSV7xN2juNr9i3qXej2PbMI5q/yTd4g6OtaWG3RMnV2i+YqC5TxgnHdD09DK78nU2waW
	 jScwb0DsuTfz2kIxI2KV6kX4Uu8PSuoo9uVhrtKjhVXfb32HLGsSEc+DFBQNgGOifmtGc
	 arFAlHEa7DZvT/j2ugE9mcNrWq+96xov2S2YkoZEIC20QUw7Cyro6PeymZVzodE0qyahl
	 Ni6LTpV8XijXZ0kp6EGk/rnE9xkf/Dh2ZvsOaZveKqAQpweMSVmUkDRC6DOB8X9ZQo+Li
	 s/yiYf4DEZ22PyHVS6aqufAbIJZ9P49seX+Dza6NgLrAtTqx1SBPxYiT0JIdP5dnKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isiIBAp+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7E4606A327
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isiIBAp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68561F01562;
	Fri, 11 Dec 2026 23:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033502;
	bh=uBfeZL+6aa4+SLDlglo2tkqETiTgHZVOC94AQrCoWfg=;
	h=Subject:From:Date:To;
	b=isiIBAp+el+vJS9BqF5lsTkx9VktbjfKhkSBl1MvQ07ngLY16YfWQZxWa1jzVdYqB
	 AcPNYvFqNu8hi7ylE+pIjXra0gDctsrG3VKrp6ITtEfnZH876/DBJaU2TSC7rIvMAP
	 A9YMMZC89uWngdhyfc/1H4oPcuvet3pC7ZSKCwz6wt662kDZ3h4sGtrsfnlHFkCAXN
	 5Y8tujMIfrl7t84h5mU/Gzrn38DpDy0T30VWZHxffBP9/KgxBmofDABtdxFMQq9r7B
	 7KStCac9FHC+xGIeXpxK8tfYTnKhpS9b4HBkSCE6Ev32GGD0d224zf7HGMFaBmAI5Q
	 wDR1uRz8PbiBw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992343808236;
	Fri, 11 Dec 2026 23:58:22 +0000 (UTC)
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
 <179703350111.1031280.11144683006117069943.git-patchwork-housekeeping@kernel.org>
Date: Fri, 11 Dec 2026 23:58:21 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: virtio: cleanup and small reworks (2026-12-11T23:33:59)
  Superseding: [v1] spi: virtio: cleanup and small reworks (2026-12-11T21:19:56):
    [1/9] spi: virtio: rework transfer setup
    [2/9] spi: virtio: mark virtio_device_id array as const
    [3/9] spi: virtio: cleanup includes
    [4/9] spi: virtio: drop redundant buffer pointers
    [5/9] spi: virtio: convert to cread_le accessors
    [6/9] spi: virtio: simplify transfer_one return path
    [7/9] spi: virtio: use variable instead of type for sizeof()
    [8/9] spi: virtio: harmonize freeze/restore error messages
    [9/9] spi: virtio: rework private data management

Checked 269 series in 3.60 seconds.
This project currently has 17415 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

