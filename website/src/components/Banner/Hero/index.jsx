import { useEffect, useState } from "react";
import Action from "../../Action";
import planet from "../../../assets/netuno-hero-planet.png";
import HeroSlider from "../HeroSlider";
import { Button } from "antd";
import Cluar from "../../../common/Cluar.js";
import "./index.less";


function Hero({ section, type, actions, title, content }) {
    const [offset, setOffset] = useState(0);

    useEffect(() => {
        const onScroll = () => setOffset(window.scrollY);
        onScroll();
        window.addEventListener("scroll", onScroll, { passive: true });
        return () => window.removeEventListener("scroll", onScroll);
    }, []);

    return (
        <section className="hero">
            <img
                src={planet}
                alt=""
                aria-hidden
                className="hero__planet"
                style={{ transform: `translateY(${offset * 0.15}px) scale(1.06)` }}
            />
            <div aria-hidden className="hero__glow" />
            <div aria-hidden className="hero__fade" style={{ transform: `translateY(${offset * -0.05}px)` }} />

            <div className="hero__content">
                <Button
                  className="hero__badge"
                  href="https://github.com/netuno-org/platform"
                >
                    <span className="hero__badge-tag">{Cluar.plainTranslation('hero-open-source')}</span>
                  {Cluar.plainTranslation('low-code-polyglot')}
                </Button>
                <h1 className="hero__title" dangerouslySetInnerHTML={{ __html: title }} />
                <p className="hero__subtitle" dangerouslySetInnerHTML={{ __html: content }} />
                <div className="hero__actions">
                    <Action {... { section, type, actions }} />
                </div>
            </div>
            <HeroSlider />
        </section >
    );
}
export default Hero;
