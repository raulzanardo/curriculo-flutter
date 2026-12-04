import 'package:i18n_extension/i18n_extension.dart';

extension Localization on String {
  static final _t =
      Translations.byText("pt-BR") +
      {"pt-BR": "", "en-US": ""} +
      {"pt-BR": "Oi, meu nome é Raul!", "en-US": "Hello, my name is Raul!"} +
      {
        "pt-BR":
            "Sou desenvolvedor mobile e frontend com mais de 5 anos de experiência, atuando principalmente com Flutter e Dart em aplicativos publicados nas lojas, além de React e TypeScript em produto SaaS e backend com Node.js e NestJS. Tenho formação em Engenharia de Controle e Automação e experiência integrando aplicativos a hardware e IoT, além de projetos próprios com ESP32 e Raspberry Pi.",
        "en-US":
            "I'm a mobile and frontend developer with over 5 years of experience, working primarily with Flutter and Dart on apps published in app stores, as well as React and TypeScript for SaaS products and Node.js and NestJS backend services. I have a degree in Control and Automation Engineering and experience integrating apps with hardware and IoT, as well as personal projects with ESP32 and Raspberry Pi.",
      } +
      {
        "pt-BR":
            "Nascido e criado em São Paulo, sou apaixonado por tecnologia e inovação. Nos meus momentos livres, exercito minha criatividade através da programação, design de interfaces, desenvolvimento de projetos eletrônicos e produção musical.",
        "en-US":
            "Born and raised in São Paulo, I'm passionate about technology and innovation. In my free time, I exercise my creativity through programming, interface design, electronic projects, and music production.",
      } +
      {
        "pt-BR":
            "Reconhecido pela minha abordagem criativa na resolução de problemas e paixão por inovação, valorizo a experimentação e não tenho receio de explorar novas tecnologias. Acredito em metas bem definidas, comunicação clara e processos estruturados. Família e amigos são fundamentais na minha vida, proporcionando equilíbrio entre vida pessoal e profissional.",
        "en-US":
            "Known for my creative approach to problem-solving and passion for innovation, I value experimentation and embrace exploring new technologies. I believe in well-defined goals, clear communication, and structured processes. Family and friends are fundamental in my life, providing balance between personal and professional life.",
      } +
      {
        "pt-BR":
            "Minha experiência inclui desenvolvimento web com React, desenvolvimento de APIs backend com NestJS, programação de CLPs (Controladores Lógicos Programáveis), desenvolvimento de sistemas para robótica industrial (pintura e paletização), e criação de soluções completas de IoT para monitoramento e análise de dados em plantas industriais. Também possuo experiência diversificada no setor de áudio e música, atuando como produtor musical, engenheiro de som e técnico de palco.",
        "en-US":
            "My experience includes web development with React, backend API development with NestJS, PLC (Programmable Logic Controllers) programming, industrial robotics systems development (painting and palletizing), and creating complete IoT solutions for monitoring and data analysis in industrial plants. I also have diverse experience in the audio and music sector, working as a music producer, sound engineer, and stage technician.",
      };

  String get i18n => localize(this, _t);

  String fill(List<Object> params) => localizeFill(this, params);

  String plural(value) => localizePlural(value, this, _t);

  String version(Object modifier) => localizeVersion(modifier, this, _t);

  Map<String?, String> allVersions() => localizeAllVersions(this, _t);
}
