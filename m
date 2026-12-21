Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837734;
	b=a4v7IQ705Q1ZgXbffdMKxAusoNKe6uIK49AxaJ/RgO5z47xrAPPXdzuu0VleWqJh9z66
	 P77EKHLK4S08HnC4PxlWzHpBzHRMWjnDJio2xRDOl2GcMrGhPHe6osWnbJE09T24Mvd1t
	 P5fG9hM3yXINPzvKvtzFQcQCN3AxqL9/UzsP6iE2IF6uM0vNVLnc12kVb/71r8KMzvgvx
	 fhN6YeREfd7LhvYtzmzt7DHO3hgfcOhdiBGBS0qc60Yom7uTBYqIS9FrAVJDfvtACgKxu
	 aNAOyO+TqputFVGx60a1/yRRFMUi4ekfFYYSZrmmof97+Ut0/gkNpWhtbypSia5ufFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837734;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=za0YOW2VV03QU7TH/4SGD4uZE5LBN82+VWjvPqlOYGk=;
	b=zE9s85Zn0fx0XfN+flWV/cLSkX+Y+lq/8ravVWLEEYd1vc60/MkLDY8zJZvVTQ6rZv8I
	 58bdu2q+ipp//ZVLvOmYl6Ibz3SzgNA8ECDmmYnpjVaOLyDHLrisjvoJluWiwN3O0XYBM
	 H9BOPyZyyUi50Yzp7/BJ72yrjBItrauCceY52QChkimR1CaW7bMtOrbdI1zE3I5F9VMQk
	 jkwTzLVGEKp/8rbfFLpmeWqyE/KvUrYqhiIPDCqPgP33FolfJJ77qLFo5sEknrs3Xeiiy
	 cnj66bt4yX+QHYkx292DXLwAzC4VL5Pckm5Ms277GHzk4xqiXFJOg9gRIHeHLClJ76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6768A606A335
	for <linux-spi@vger.kernel.org>; Mon, 21 Dec 2026 07:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6768A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S13;
	Mon, 21 Dec 2026 15:22:07 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org
Subject:
 [BUG] spi: tle62x0: tx_buff/rx_buff share cachelines with lock and gpio_state
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769964.7822.3132491230084381253@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S13
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr1DGr1xZw4rJFyDKFWkXrb_yoW8Xr4UpF
	WDKw4qyFW7t34kG342kr1IvFWagrnYg3yUG397t3sYq3Wjyry3ZFyqkFy5Xw43WFyfuFW2
	yw42y397ua1kZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5x8n3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Align `tx_buff` and `rx_buff` to `ARCH_DMA_MINALIGN` (isolated from `lock`, `nr_gpio`, `gpio_state`, and from each other) in `struct tle62x0_state` (`drivers/spi/spi-tle62x0.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/spi/spi-tle62x0.c:33`

```c
	struct spi_device	*us;
	struct mutex		lock;
	unsigned int		nr_gpio;
	unsigned int		gpio_state;

	unsigned char		tx_buff[4];
	unsigned char		rx_buff[4];
};

static int to_gpio_num(struct device_attribute *attr);

static inline int tle62x0_write(struct tle62x0_state *st)
{
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/spi/spi-tle62x0.c:33` (`struct tle62x0_state`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

