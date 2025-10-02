# Social Engineering Attacks: Phishing, Pretexting and Baiting

## Introduction

Social engineering attacks utilize human psychology such as trust, curiosity, fear, urgency or greed to make people go into an action that can jeopardize their security. As opposed to the strictly technical attacks which use software vulnerabilities, social engineering exploits the human decision-making to obtain access to credentials, money, or sensitive systems. Phishing, pretexting, baiting are common social engineering methods, and they are frequently combined to create one of the primary causes of significant data breaches, business email compromise (BEC) and financial fraud cases all over the world.

                                                                 ## Phishing

Phishing involves sending fake messages (usually emails, SMS or instant messaging) that claim to be sent by known persons to lure unsuspecting persons into disclosing sensitive data (usernames, passwords, payment details) or installing malicious software. Phishing can be in the nature of wide mass marketing (spray-and-pray), as well as highly specific attacks (spear-phishing) and whaling (at the executive level). Trough believable lures (such as fake invoices, account alerts, or personalised messages with references to an internal topic) attackers overcome rational caution and activate urgently.

### Common variants:

- **Mass Phishing**: Massive, low-interest email or SMS mailings that are intended to ensnare any unsuspecting user.
- **Spear-phishing**: Narrowly focused emails sent to an individual or organisation, and commonly based on research conducted on social sites to make them more credible.
- **Whaling**: Spear-phishing against senior executives or high-value targets, based on business pretexts that are very plausible.
- **Smishing/Vishing**: Phishing through SMS messaging (smishing) or phone calls (vishing), and voice-based schemes to get OTPs or transfer convictions.

### Impact:

Phishing may result in stealing credentials, taking over an account, malware/ransomware infections, fraud, and unauthorised access to corporate networks. The first vector used in most big breaches is successful phishing, when an attacker gains credential access or malware, they can privilege-escalate, laterally move, and steal data.

### Case studies:

- **Target (2013)**: Hackers first entered the network of Target with stolen credentials of one of the vendors of HVAC, who was gained access via social engineering. The resulting hack revealed payment card information of millions of customers. This case also depicts how phishing, which targets vendors, can exploit large organisations through trust to third parties.
- **Sony Pictures (2014) and other spear-phishing attacks**: Spear-phishing has been employed by nation-state actors and organised criminals to install malware and hack sensitive corporate systems. These incidences demonstrate how well-planned e-mails to employees can result in disastrous loss of information.

### Prevention:

- Install email security measures (SPF, DKIM, DMARC) and anti-phishing tools.
- Implement hardening phishing-resistant muti-factor authentication (hardware tokens, passkeys) where it is possible.
- Conduct ongoing security education and real-life phishing exercises.
- Implement the least privilege principle and prompt credential rotation.
- Limit access to third parties vendor management: restrict access to third parties, track their activity, and insist upon security attestation: vendor management.

                                                                 ##Pretexting

Pretexting is a form of social engineering in which the attacker creates a believable excuse (pretext) and pretends to be someone or something in order to gain access or receive confidential information. Pretexting relies on the attacker successfully acting like someone he or she is not, a bank officer, IT technician, law enforcement officer, supplier, and leveraging this role to generate perceived legitimacy.

### Typical flows:

- The attacker does some research of the target to create a plausible persona and narrative (name, organisation, supporting facts).
- They call or email or message (social media) the target with the pretext - e.g., “I am IT and you have to check your password or I am your bank and you have to check the OTP to address a fraud warning.
- Relying on the claimed role and urgency, the victim provides credentials, gives access to the remote device, or transfers money.

### Impact:

Account takeover, fraud, unauthorised system access (when remote support is granted by employees), or sensitive data disclosure may be the direct result of pretexting. Pretending may take advantage of authority and urgency so even highly technical employees may be mistrained, particularly when stress is involved.

### Case studies:

- **Business Email Compromise (BEC) / Pretexting to Redirect Payments**: Attackers can use pretexting to redirect payments along with email-based pretexting, as in the Pune BEC/MITM case (2025), attackers intercepted emails and spoofed supplier communications, which allowed them to transfer 2.35 crore.
- **Vishing / Impersonation Scams (India)**: There have been numerous reported efforts in which the attacker calls to pose as either a government official or a bank employee to request payment or personal information; several of these cases have been prosecuted by the law enforcement. (See local press releases and police warnings.)

### Prevention

- Introduce stringent verification procedures: no alteration of payment particulars without separate verification (call-back to a familiar number, multi-person authentication).
- Limit support privileges: never permit unauthorised or unscheduled remote access; verify technician credentials through authenticated channels.
- Record and trace authorized activities and remote log-ins.
- Give staff that handles funds or privileged action specific role training and scripted verification documents.

                                                                 ## Baiting

Baiting plays on curiosity or greed, by providing something alluring (free software, a physical USB drive labeled Salary List, a seductive download) to entice the victims into performing an unsafe action. Examples of baiting are either physical (leaving USB drives in parking lots or other public areas) or digital (malicious downloads, deceptive promotions). The payload will usually install malware or redirect the victim to a credential-stealing page.

### Typical attack vectors:

- **Physical baiting**: Attacker drops USB drives or CDs somewhere in a target environment; curious employees place them into the work machines and free-willingly run malware on them.
- **Digital baiting**: Fifake download pages, free media files or fake promotions that convince users to click and install malware or enter credentials.

### Impact:

Baiting works well since it appeals to natural human behavior (curiosity, the desire to have free things). After a device has been infected, malware may steal credentials, open backdoors, encrypt files (ransomware), or branch into bigger intrusions. Physical baiting is particularly risky in secure settings wherein an unknown USB plug defeats perimeter defences.

### Case studies:

- **USB baiting demos and actual attacks**: Security researchers have demonstrated several times that placing infected USB drives in corporate parking lots will result in high click-through rates. Real breaches have been reported in organisations that have started with such physical baiting resulting in ransomware or data theft. (General industry reports and write-ups of security vendor)
- **Rogue download / fake software downloads**: attackers send out trojanised installers that appear as valid software or media and infect a large number of users downloading the alleged free or cracked software. Produced by security vendors (See security vendor advisories).

### Prevention

- Ban the use of untrusted removable media on company computers; use policies and technical measures ( USB autorun is disabled, mass-storage drivers are blocked).
- Endpoints protection and application allowlisting are used to block unauthorised executables.
- Train workers upon the dangers of free downloads and physical baits.
- Do routine physical security inspections and campaigns.

## Case Studies and Organisational Impact

- **Target (2013) -- hypothetically targets social engineering results in mass breach.**
- A social engineering breach by an initial vendor enabled the attackers to gain access to the network of Target and steal payment card information of millions of customers. The case highlights the importance of social engineering of supply-chain or vendor employees that can lead to significant, high impact breaches.
- **Sony Pictures (2014) -- spear-phishing and credential theft.**
- Credentialing was obtained by spear-phishing and the malware was distributed, subsequently disabling the corporate environment of Sony and causing information leaks and critical damage to its reputation. The case shows how devastating the combination of social engineering that is targeted and malware can be.
- **Twitter (2020) -- social engineering of workers to steal high-profile accounts.Social**
- engineering through phones was used to persuade internal employees to grant them access to their account information, allowing a mass hack on celebrity and corporate accounts to be used to perpetuate a cryptocurrency pyramid scheme. This shows that social engineering that is directed towards humans within organizations can be used to do high-visibility fraud.
- **Pune BEC/MITM (India, 2025) - payment diversion and invoice manipulation.An**
- attacker-controlled account was paid 2.35 crore by a firm based in Pune after fraudulent emails (spear-phishing / pretexting) changed supplier bank account details. This real life Indian example indicates that even the laid down procurement processes may be compromised with poor verification steps.

### General organisational influence:

Social engineering triggers direct (fraud, diverted payments) and indirect (incident response, legal, remediation, regulatory fines) financial losses and reputational damage. Within India, the level of high-value cyber frauds and losses by social-engineering were growing exponentially over the past years and millions of dollars have been lost by organisations and individuals in total.