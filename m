Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006620;
	b=CYVOZP1S1EXVxekAhUsgggQF+bCgM6IpcaMEJEgub5iYS8U7dyzM39izU0NlIVQFvGBu
	 fR6tG6wYvOMyICqHTgAcdoNLGZuJ52WEm9thJirtMXpCZwPTGI7kPB7yETuGe7Sc7g1Mb
	 NptQTCwIOgY7/FkNG0hRn3VgjhMbEONWeRMVfJydWsZ6GjVIAxfFIzYe2EBVSvXFgFR4A
	 JVmcqKWX+ySYgVELK7dnaH5IbLzjoOFLIYg//WDw14vpchJv7QgZNnALfxIWT/FMN1Q8T
	 iI/eXZWFnsMNsLsCY1DdcL6TjF7Q7Kl+8H9L7QtgDHoMDDW/5Kx0k1/6e8zSTjmJEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4A19LOUCHXWW3FSIniYiV/46Bsf+CDsJzK17i8MdyJE=;
	b=IcmwyEFJfRoPUKZ8YHrw68MNpM/vuBQkhQ99BTsmSPp1E/Qi1cUItL6Si1no/T7MoSLx
	 DFFn+hiEXrzbqbbvxJgF4TRNqTIEsf+FJwFbTi+neX5/otBLaqxQoBVKdyBsZQNMCHzxy
	 Iyu8ybn9UpAxgXTRWnlOl2HaVf2E7jxkxS4YUJjeqmyvNos9y47NJTNdVixoaTDNabuQw
	 J6jIsCvEM2MjEjGoZQwlb0eHilpn7drzbi8JfWCk0FW3AFdzZmazb1CJ9/987OiM0YaJL
	 EPkaHZURa+XFcAH5rXKLWxI20oEP6n48/1HbS9tlM4LdFjLTLwN5zB3wJkmu3x/0MIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=iFvNXR6X;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=if0YnOxa;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8002C606A31C;
	Mon, 30 Nov 2026 02:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8002C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=iFvNXR6X;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=if0YnOxa
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0iRRl2461068;
	Sun, 29 Nov 2026 18:43:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=4A19LOUC
	HXWW3FSIniYiV/46Bsf+CDsJzK17i8MdyJE=; b=iFvNXR6X9+07qzCOsskdyt+c
	tCK6Dmn8FSie0qysurbSbhUYMXf+muC54xtdimn/Tb+YzNfCSowDJ2sgR3Su5W2s
	9TgA6bSTXQH0YhZ+Q+SSa04yvyYjQsDmzNcCXYMPgpjCpEoP33ar6ei0/q/eZDD7
	+JfzwWS86sSBzxZtycmGVWRbpVed+NSs7UeyB4q5TELEGM4kYoO49up0kwA70X4k
	r7KdyrxzDqM37uO9XOLcnvm+NcUoiLys7k9HqnEFvL2LQLf1i+T9t+EHobJ4piUI
	1ahGPefbl5NdHp8/5jK02Mn54t+R9rZqhL7J/sSLkzcj0NPZ21AFQUk4pBnr4g==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4j7xfkumtr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796006610; bh=4A19LOUCHXWW3FSIniYiV/46Bsf+CDsJzK17i8MdyJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=if0YnOxaaKEPQvi0ZymqInU6yDnFbYxXTxr23ydxNjMmXDXE5T4tsU7rgShRKAtPD
	 ubOKFhhtLWpUWUZYBDn0jYY8E/6dr5El+SuppXiU9RwT1UzIgYA6qB4oR1n4k4OZDG
	 YffY6zaUreA10hY/sQ8yJFvzYxmDzVlO7TlX2dA9P7zq253X78TYDvEQ8Xhf3ywJfJ
	 Vnr116o/0ip7/hBosb6Gl1dUOD1M/FhJT4ioz4dsTitio4xJkJM9V48lbt4pbt6a89
	 0ZW85/qMGA6nZktnY+Hf3duaIp36MCR+/yxq17IzS2IEOo/2gFT2Jnqg6eYIceLZ0n
	 d+4MroyeDuTgQ==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 267E7404AF;
	Mon, 30 Nov 2026 02:43:30 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id E5CF9C0085;
	Mon, 30 Nov 2026 02:43:25 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: Re: [PATCH 6/6] spi: dw-g2: Add XIP support
Date: Mon, 30 Nov 2026 08:13:10 +0530
Message-Id: <20261130024310.4276-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179511909434.116416.7980842980021055081.b4-review@b4>
References: <20261119100513.433044-1-prakriti@synopsys.com> <20261119100513.433044-7-prakriti@synopsys.com> <179511909434.116416.7980842980021055081.b4-review@b4>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX/P31kxp7PatX
 N+Y64NfFdZpE0SHKZogGR+qRzn/rMUZaM0Ldwu1Ksb5TNjBtT9CWHAbzlPu71PE9DDjLZdOjKS+
 yI8/eFsFK8beif0iEKNcmavlEjvjViw9lXVPqVlZtJcmlu7LDkxMs2bOi+K7uX1ofsZxjIIoadR
 /YZ4xNDv99RrZkptBAH2j4po1x6h/Cbla0AiemS7X2LUo0F3BlEFvKQYNhz0OcTSsoaTFYLYY/9
 k2LfPkEyhZRPrGG/KjyrJodW9htkI0+9tKSogSUOJI3QPTniM8d6BSM+q+6sKFz3UTO9CkINXf/
 1bGUdnFbkaaeL4ufiZs+ZW8dLQ8YSx1UncDMqDRLfqKwjJhSI2H7qjk6gJEKKUL6NR84ZCCFlT/
 6FQIT/RwFcb+/MXAny4CxveBsw9JtNYnb3lxM7C/CLr/dZOWA2budNAbKVQyLxMSZgClV2kNtwW
 Rx4CYTkm7Q0vKZqo0bg==
X-Proofpoint-GUID: l0zrH6WwGbfu0ZrV-9qo_cGEuIe_lVia
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX428kjbKAr/AE
 SjxZyHq0V6bJEdHOWV9EPKBv1o6xbaI3QeczPWYAutAUvqLeh5IMcF4AaIJrULeq60bpS9XM+n9
 2HFsVNCWVKHFXW4+nocyjnu/Ws7AEGc=
X-Proofpoint-ORIG-GUID: l0zrH6WwGbfu0ZrV-9qo_cGEuIe_lVia
X-Authority-Analysis: v=2.4 cv=GtvXaU1C c=1 sm=1 tr=0 ts=6b0ce2d3 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=zJRp6_cAMcgA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=5gQsoxkEdsB0QUXQIS4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2611300010

Hi Mark,

Thanks for the XIP review comments. They are addressed in v2 (patch 5/5).

> continuous mode without suitable flash command - error?

Enabling continuous or prefetch mode without the matching DT property now
returns -EINVAL from the sysfs store instead of an informational message.

> No module parameters

Removed the xip_mode module_param; configuration is via device tree and
sysfs only.

> redundant includes in later patch

Includes are consolidated, the XIP patch no longer re-adds headers.

Thanks,
Prakriti
