import React from "react";
import { Button } from "antd";
import { GrCubes } from "react-icons/gr";
import { FaGithub } from "react-icons/fa";
import Cluar from '../../../common/Cluar';
import "./index.less";


function OrbitCta({ title, content }) {
  return (
    <section className="orbit-cta__section orbit-cta__section--last">
      <div className="orbit-cta">
        <div aria-hidden className="orbit-cta__glow"/>
        <div className="orbit-cta__content">
          <GrCubes className="orbit-cta__icon"/>
          <h2 dangerouslySetInnerHTML={{__html: title}} className="orbit-cta__title"/>
          <p dangerouslySetInnerHTML={{__html: content}} className="orbit-cta__text"/>
          <div className="orbit-cta__button">
            <Button
              className="orbit-cta__button-2"
              href="https://github.com/netuno-org/platform"
            >
              <FaGithub className="orbit-cta__button-2__icon"/>
              {Cluar.plainTranslation('button-orbit-github')}
            </Button>
            {/*<Button
              className="orbit-cta__button-3"
              href="https://discord.gg/9UzTuNMG"
            >
              {Cluar.plainTranslation('button-orbit-discord')}
            </Button>*/}
          </div>
        </div>
      </div>
    </section>
  );
}
export default OrbitCta;