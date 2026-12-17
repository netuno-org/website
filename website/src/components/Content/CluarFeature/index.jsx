import React from "react";
import Window from "../../Banner/Window";
import cluar from "../../../assets/mockup-cluar.jpg";
import Cluar from "../../../common/Cluar.js";
import {Button} from "antd";
import {LuArrowUpRight} from "react-icons/lu";
import "./index.less";

const cluarStack = ["Netuno", "React", "Ant Design", "PostgreSQL", "Multilíngue"];

function CluarFeature({title, content, section, type, actions}) {
  return (
    <div className="ecosystem__body">
      <article className="cluar-feature">
        <div className="cluar-feature__content">
          <div className="cluar-feature__badges">
            <span className="cluar-feature__badge">{Cluar.plainTranslation("cluar-badge")}</span>
            <span className="cluar-feature__url">cluar.netuno.org</span>
          </div>
          <h2 dangerouslySetInnerHTML={{__html: title}} className="cluar-feature__title"/>
          <p dangerouslySetInnerHTML={{__html: content}} className="cluar-feature__text"/>
          <div className="cluar-feature__stack">
            {cluarStack.map((t) => (
              <span key={t} className="cluar-feature__tag">
                                {t}
                            </span>
            ))}
          </div>
          <div className="cluar-feature__button">
            <Button
              className="cluar-feature__button-2"
              href="https://doc.netuno.org/pt/"
            >
              {Cluar.plainTranslation('cluar-button-documentation')}
              <LuArrowUpRight className="cluar-feature__icon"/>
            </Button>
            <Button
              className="cluar-feature__button-3"
              href="https://github.com/netuno-org/cluar"
            >
              {Cluar.plainTranslation('cluar-button-repository')}
              <LuArrowUpRight className="cluar-feature__icon-2"/>
            </Button>
          </div>
        </div>
        <div className="cluar-feature__visual">
          <Window title={Cluar.plainTranslation("cluar-feature-content-editor")} className="cluar-feature__window">
            <img src={cluar} alt="Interface do CLUAR" loading="lazy" className="cluar-feature__image"/>
          </Window>
        </div>
      </article>
    </div>
  );
}

export default CluarFeature;
