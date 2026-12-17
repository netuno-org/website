import {useKeenSlider} from "keen-slider/react";
import {useState, useEffect} from "react";
import "keen-slider/keen-slider.min.css";
import editor from "../../../assets/mockup-editor.jpg";
import form from "../../../assets/mockup-form.jpg";
import Window from "../Window";
import {
  DiagramPanel,
  FormBuilderPanel,
  GeneratedFormPanel,
  OpenApiPanel,
  ServiceClientPanel,
  ServiceCodePanel,
} from "../HeroPanels/index";

import "./index.less";

const slides = [
  {
    caption: "Dos dados à interface",
    windows: [
      {title: "Diagrama de dados", content: <DiagramPanel/>},
      {title: "Construtor de Dados", content: <FormBuilderPanel image={form}/>},
      {title: "Formulário Autogerado", content: <GeneratedFormPanel/>},
    ],
  },
  {
    caption: "Do serviço ao consumo",
    windows: [
      {title: "Código do Serviço", content: <ServiceCodePanel image={editor}/>},
      {title: "OpenAPI", content: <OpenApiPanel/>},
      {title: "Front-End", content: <ServiceClientPanel/>},
    ],
  },
];

function HeroSlider() {
  const [current, setCurrent] = useState(0);
  const [sliderRef, instanceRef] = useKeenSlider({
    loop: true,
    slideChanged: (slider) => setCurrent(slider.track.details.rel),
  });

  useEffect(() => {
    const id = setInterval(() => {
      instanceRef.current?.next();
    }, 8000);

    return () => clearInterval(id);
  }, [instanceRef]);

  return (
    <div className="hero-slider">
      <div ref={sliderRef} className="keen-slider hero-slider__track">
        {slides.map((slide) => (
          <div key={slide.caption} className="keen-slider__slide">
            <p className="hero-slider__caption">{slide.caption}</p>
            <div className="hero-slider__windows">
              {slide.windows.map((w) => (
                <Window key={w.title} title={w.title}>
                  {w.content}
                </Window>
              ))}
            </div>
          </div>
        ))}
      </div>

      <div className="hero-slider__dots">
        {slides.map((slide, i) => (
          <button
            key={slide.caption}
            type="button"
            aria-label={`Ir para "${slide.caption}"`}
            onClick={() => instanceRef.current?.moveToIdx(i)}
            className={`hero-slider__dot ${current === i ? "hero-slider__dot--active" : ""}`}
          />
        ))}
      </div>
    </div>
  );
}

export default HeroSlider;