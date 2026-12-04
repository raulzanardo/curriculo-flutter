import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../localization/localization_resume.i18n.dart';

class PageResume extends StatelessWidget {
  const PageResume({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final experiences = <_Experience>[
      _Experience(
        'Desenvolvedor Frontend | Petplace'.i18n,
        'Mai 2025 – Dez 2025'.i18n,
        [
          'Desenvolvi interfaces responsivas e acessíveis em React e TypeScript para a plataforma SaaS 24Pet Shelter, usada na gestão de abrigos e organizações de proteção animal.'
              .i18n,
          'Traduzi requisitos de Produto em experiências claras para usuários não técnicos.'
              .i18n,
          'Otimizei fluxos críticos para simplificar tarefas recorrentes e melhorar a usabilidade em produção.'
              .i18n,
          'Trabalhei com Produto, QA e DevOps em entregas ágeis, com CI/CD no Microsoft Azure, code review e padrões frontend.'
              .i18n,
        ],
      ),
      _Experience('Desenvolvedor Flutter | MyOrbit'.i18n, 'Mai 2024 – Mai 2025'.i18n, [
        'Desenvolvi funcionalidades em Flutter e Dart para Android e iOS em um aplicativo de gestão de relacionamentos e círculos sociais voltado à privacidade.'
            .i18n,
        'Implementei fluxos e componentes UX/UI em conjunto com Design, da concepção à evolução em produção.'
            .i18n,
        'Integrei o app a APIs REST e implementei serviços em Node.js, NestJS e TypeScript, aplicando regras de negócio e Clean Architecture.'
            .i18n,
        'Implementei autenticação e autorização e usei Design Patterns para manter o código seguro e sustentável.'
            .i18n,
      ]),
      _Experience(
        'Desenvolvedor Flutter | Pensenova'.i18n,
        'Out 2020 – Mai 2024'.i18n,
        [
          'Atuei como referência técnica no desenvolvimento de aplicativos mobile publicados para automação industrial, tomando decisões de arquitetura e entregando apps Flutter da concepção à publicação.'
              .i18n,
          'Entreguei o CoPal, app para parametrização e controle de robôs industriais.'
              .i18n,
          'Desenhei interfaces mobile para operações industriais complexas, priorizando clareza e usabilidade.'
              .i18n,
          'Integrei os aplicativos ao hardware de automação (IoT), preservando confiabilidade e desempenho em ambiente operacional.'
              .i18n,
        ],
        appLink: 'https://apps.apple.com/br/app/copal/id1660752505',
      ),
      _Experience(
        'Desenvolvedor de Automação | Nova Tecnologia'.i18n,
        'Out 2014 – Abr 2018'.i18n,
        [
          'Desenvolvi sistemas de automação industrial com SCADA e programei robôs industriais para processos de pintura.'
              .i18n,
          'Elaborei projetos elétricos e documentação de quadros de comando em EPLAN, e otimizei o controle de processos industriais.'
              .i18n,
        ],
      ),
      _Experience(
        'Técnico em Eletrônica | Flex Automation'.i18n,
        'Mai 2014 – Set 2014'.i18n,
        [
          'Montagem e manutenção de placas eletrônicas (SMD e PTH), testes e diagnóstico de falhas.'
              .i18n,
        ],
      ),
      _Experience(
        'Estagiário de Automação | Nova Tecnologia'.i18n,
        'Nov 2012 – Out 2013'.i18n,
        [
          'Desenvolvi sistemas de controle para automação predial e soluções de eficiência energética.'
              .i18n,
        ],
      ),
    ];

    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final profile = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Raul Zanardo',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Desenvolvedor Mobile (Flutter) & Frontend'.i18n),
                      Text('São Paulo, Brasil'.i18n),
                      const SizedBox(height: 12),
                      _Link(
                        label: 'raulzanardo@gmail.com',
                        uri: 'mailto:raulzanardo@gmail.com',
                      ),
                    ],
                  );

                  final photo = CircleAvatar(
                    radius: 56,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    backgroundImage: const AssetImage(
                      'assets/images/photo.png',
                    ),
                  );

                  if (constraints.maxWidth < 560) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(alignment: Alignment.center, child: photo),
                        const SizedBox(height: 24),
                        profile,
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: profile),
                      const SizedBox(width: 32),
                      photo,
                    ],
                  );
                },
              ),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 24),
              _SectionTitle('Resumo Profissional'.i18n),
              Text(
                'Desenvolvedor mobile e frontend com mais de 5 anos de experiência, atuando principalmente com Flutter e Dart em aplicativos publicados nas lojas, além de React e TypeScript em produto SaaS e backend com Node.js e NestJS. Background em automação industrial, com experiência integrando aplicativos a hardware e IoT, e projetos próprios com ESP32 e Raspberry Pi.'
                    .i18n,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.65),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 18,
                runSpacing: 8,
                children: const [
                  _Link(
                    label: 'raulzanardo.github.io',
                    uri: 'https://raulzanardo.github.io',
                  ),
                  _Link(label: 'GitHub', uri: 'https://github.com/raulzanardo'),
                  _Link(
                    label: 'LinkedIn',
                    uri: 'https://www.linkedin.com/in/raulzanardo/',
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 24),
              _SectionTitle('Experiência Profissional'.i18n),
              for (final experience in experiences)
                _ExperienceTile(experience: experience),
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 24),
              _SectionTitle('Formação Acadêmica'.i18n),
              _Education(
                title: 'Engenharia de Controle e Automação'.i18n,
                details:
                    'IFSP – Instituto Federal de São Paulo - 2009 – 2019'.i18n,
              ),
              _Education(
                title: 'Técnico em Eletrônica'.i18n,
                details: 'ETEC Professor Aprígio Gonzaga - 2007 – 2008'.i18n,
              ),
              const SizedBox(height: 18),
              _SectionTitle('Cursos e Certificações'.i18n, small: true),
              Text('Google UX Design Certificate – Coursera (2024)'.i18n),
              Text('Flutter Provider Essential Course – Udemy (2024)'.i18n),
              const SizedBox(height: 24),
              _SectionTitle('Tecnologias'.i18n, small: true),
              for (final technology in [
                'Mobile: Flutter • Dart • Android • iOS • Provider (gerenciamento de estado)'
                    .i18n,
                'Frontend: React • Next.js • TypeScript/JavaScript • HTML • CSS'
                    .i18n,
                'Backend: Node.js • NestJS • TypeScript • APIs REST • Autenticação e autorização'
                    .i18n,
                'Arquitetura: Clean Architecture • Design Patterns • Clean Code'
                    .i18n,
                'UX/UI: Experiência do usuário • Design de interface • Usabilidade • Figma'
                    .i18n,
                'Ferramentas e Entrega: Git • GitHub • CI/CD • Microsoft Azure • Docker • VS Code • Android Studio • Xcode'
                    .i18n,
                'Tecnologias Adicionais: Python • Bash • Linux'.i18n,
                'IA e Produtividade: GitHub Copilot • Cursor • Windsurf • Engenharia de prompts'
                    .i18n,
                'Embarcado e IoT: ESP32 / ESP8266 • Raspberry Pi • C/C++ • PlatformIO • Painéis LED HUB75'
                    .i18n,
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(technology),
                ),
              const SizedBox(height: 18),
              _SectionTitle('Idiomas'.i18n, small: true),
              Text('Português – Nativo'.i18n),
              Text('Inglês – Avançado'.i18n),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.small = false});

  final String title;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontSize: small ? 20 : 23,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Experience {
  const _Experience(this.title, this.period, this.bullets, {this.appLink});

  final String title;
  final String period;
  final List<String> bullets;
  final String? appLink;
}

class _ExperienceTile extends StatelessWidget {
  const _ExperienceTile({required this.experience});

  final _Experience experience;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            experience.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            experience.period,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          for (final bullet in experience.bullets)
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(
                    child: Text(
                      bullet,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          if (experience.appLink != null)
            Padding(
              padding: const EdgeInsets.only(top: 5, left: 4),
              child: _Link(
                label: 'App publicado: apps.apple.com/br/app/copal/id1660752505'
                    .i18n,
                uri: experience.appLink!,
              ),
            ),
        ],
      ),
    );
  }
}

class _Education extends StatelessWidget {
  const _Education({required this.title, required this.details});

  final String title;
  final String details;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(
            details,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({required this.label, required this.uri});

  final String label;
  final String uri;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return InkWell(
      onTap: () => launchUrl(Uri.parse(uri)),
      child: Text(label, style: TextStyle(color: color)),
    );
  }
}
