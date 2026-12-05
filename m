Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433694;
	b=1Gk5Xsvo1jNvqxoad/hrZbUce/sg9tv0H6QaMFXftc/g2rAlrO+VaqGYyWRpr1yg6o1V
	 HLCp0X/7pOVIn1D//oCjvPO99smXHNvYdMUtDWY5DeeP2p+2csQ9Hr3mZzVZldzta+C62
	 uMK5NPKbf8Kv4NtcoPBbU4r6F5B2OhPD7oID5lZLhJGQKwUj4QJ3Oyayd2LRbjE0XqaSl
	 8d+1sosNJRIn7syOhzNGGphr/R2GS7IdJTpf5A/vTv2fJHCkAfyzNaMcnxcjvwXrPDMlN
	 X0nmH4BNolVQgofJQWNBtC29gTLS1IKWpCZ7ooN9WV1kx83i6E7vJ74ZZTGwKJvt5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433694;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fJ17ELfTkzxA3cix+M6Tjk4Gl098qrgJ5+Bu/LohXwk=;
	b=MXnEawn8JSesm4DAC9c1InCl7hSjzat7LhbMLk3+wjEImobIY6nebs9C06J0DjDLV1JF
	 o4/nUjLCTQTTPdn+UzrTZnbhOEdjxFyt31ZaXpTUISbskHIWMHnLjzTndZ6My4Wz6n8it
	 2QqxP6VpoL2iWMWg5Cgt2n/qEJGGMUCoLeRHl6L9+UTTVc7HlLgwKASRAn5NqHrkV2ls2
	 hTWIaXmELs6R64/uY9ct9jyZyfkIShUN5kaOnn0eCEJExtaWcyYHAEwFhqEtGxIX3NRjt
	 0Q78t68f5kzs6lajyXBtUGZ/9bgsAQG4BDM9fJrpekrn1TfvrgidS5qFw91qM072F7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uOu6JAzj;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FEC606A322;
	Sat,  5 Dec 2026 01:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FEC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uOu6JAzj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796433687; bh=fJ17ELfTkzxA3cix+M6Tjk4Gl098qrgJ5+Bu/LohXwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uOu6JAzj4kIPj0azJdRVRvL4XdsXAHAk8c1sQtPm6hg9CvbROLW/4KPtoOD3DI4Bw
	 z557/eY3R5uYfYnN05L4Xy3ntfE0cv4crjD5wa1V3Liv3K1SGpp8GsjEzkWi+vpaXI
	 mU8wjBwN4N5ERfKj9uFgLgBzfYPtTEDe5xn4mOR4=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 55A2382E; Sat, 05 Dec 2026 09:21:26 +0800
X-QQ-mid: xmsmtpt1796433686tdz5e71m3
Message-ID: <tencent_414D76B86A62D41357EE01D2132CB1F24908@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL3LSOjiqNjlU3B3ybeF5x0FmzfwyKiAStfoQ2moifhlMNSyqSRU
	 0O3FzkIyhgoMoKOSoPjghFOXjB1lPNBE6jAeGHk+gnLoZHqDtGrYGa2PWYaVYo2TnuysqTjeqQhY
	 /RqOX2wOyXHell0ClCbWx84RuH4KT+Qf8LkMpr63+pzG1Ogl+yS5AwVOAKidCGhLGM3l7vGueTBv
	 o3l2xE2BdM7ZuMceWS+YE22Ce4RPvTelt5pFiMaZA3X3GroqmkBjC9LcqAHwz6kAzACLHZNOr/g7
	 X/Q1cVWlDCRZar9GwO2+0dfHYW9fUll2SDUJ32rhgKOAARhHSdMJEtaGxVtCDTHvhbe+b03HPlXe
	 MXlkTMHQg5AKJOTbF1SogghlL8/qEWOnUz0Imunn26M/g0fcZ/KVxqQcqCM/4qBb5YtMjHSQo7hb
	 X/NFtNLG/8X6/WYKBINZ+gi98lLme7so4iytJkP2gSmlsfC/ThXnjDEAUMW8AV+9WORp0FKUPS+P
	 nVt2+3LqCpUoLj1ZjTaEMy3MOkVv6FLaNtWl1tPyHAn5TF1z2/eP/n4uljvOXTjkbF98o/4M6eRN
	 YMJrPFWRSyytPwW4pc4T1EZEOgajeBMvFbEYZ+R86roq1pXuZsTYmh4vHEAOl8nWxFV9feLD21cY
	 Qu+MW8dQLTJBY5ZUFRfjVvwU4gr+t9WhjoC3pF0JuO/n/a50M9+75uv1GzdSezPj7HDUG0PDe0Do
	 6frOBCdD309KvX3JECVu+yNMdfYgWJoc5+nTEmf1WHnpAefZC+XwTIZ/bS/lKLQoEe5PTMC+KxBz
	 g1l/eTwHSLnGBQb7ONUufNNjQA7CSX4//rsFa1efC/MhOcNTwTipqAc20PK3zKVN42DMM1Z/8qq/
	 49irmLuo3TUan8DWj0REZIhyj46+8f222h4621AFcQ1hoy0mAPP0bftInaQJtU5NW8SuRQdSyy55
	 S1s5Pcb/Umf2Pquy0y2QzPrX+0JJWGxRxm9ZQRQ9HjTnw4UHjWjYFDP68zQffcRMrG7LePdlgmRa
	 I0pt5gXt3LDZjTjqnIv0/906RcLEJKOv2YpGxwQiNFwWbQOG/h6QVyU0YDPqjjZ1zMI/TEVoFPLH
	 MG7VZb
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Joam Brochard <joam.brochard@ecole2600.com>
Cc: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v8 0/3] rust: spi: add SPI driver abstractions
Date: Sat,  5 Dec 2026 09:21:25 +0800
X-OQ-MSGID: <20261205014500.110000-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAPXVMWkuvmGy04B1am9shCPAMiqdu9HoKJmc=KO6Z6cAT2zSTw@mail.gmail.com>
References: <tencent_5FBF490F375F4C66A2C8DD421A8E8542FE05@qq.com> <50ec630e-68c1-401d-b0a7-565c0c313ffc@sirena.org.uk> <tencent_9BE7B198CA373629E0AE898D4E0CB9A7490A@qq.com> <CAPXVMWkuvmGy04B1am9shCPAMiqdu9HoKJmc=KO6Z6cAT2zSTw@mail.gmail.com>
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

Hi Joam,

Thanks for the interest! Reviews are welcome - please post them on the
mailing lists (linux-spi and rust-for-linux, Cc'd here) so the whole
thread stays public and traceable. The v8 series is available via
b4/lore from the cover letter Message-ID. Note that Danilo Krummrich
(driver core maintainer) is already planning a review, so you may want
to follow the thread for his comments first.

Best regards,
Shuai

