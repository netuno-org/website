import React from "react";
import docsPreview from "../../../assets/mockup-cluar.jpg";
import "./index.less";
import {Button} from "antd";
import { LuArrowUpRight } from "react-icons/lu";
import { IoLogoYoutube } from "react-icons/io5";
import Cluar from "../../../common/Cluar.js";

function DocsPanel({ title, content, section, type, actions }) {
    return (
        <section className="doc__section doc__section--bottom-only">
            <div className="docs-panel">
                <div>
                    <h2 dangerouslySetInnerHTML={{ __html: title }} className="docs-panel__title" />
                    <p dangerouslySetInnerHTML={{ __html: content }} className="docs-panel__text" />
                    <div className="docs-panel__button">
                      <Button
                        className="docs-panel__button-2"
                        href="https://github.com/netuno-org/platform"
                      >
                        {Cluar.plainTranslation('doc-panel-documentation')}
                        <LuArrowUpRight className="docs-panel__icon" />
                      </Button>
                      <Button
                        className="docs-panel__button-3"
                        href="https://www.youtube.com/watch?v=KW6GlTZ9nYk"
                      >
                        <IoLogoYoutube className="docs-panel__icon-2" />
                        {Cluar.plainTranslation('doc-panel-youtube')}
                      </Button>
                    </div>
                </div>
                <img src={docsPreview}
                    alt="Prévia da documentação do Netuno"
                    loading="lazy"
                    width={1280}
                    height={800}
                    className="docs-panel__image" />
            </div>
        </section>
    );
}
export default DocsPanel;
