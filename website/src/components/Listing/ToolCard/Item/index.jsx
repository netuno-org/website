import React from "react";
import "./index.less";
import {FaGithub} from "react-icons/fa";
import Cluar from "../../../../common/Cluar.js";
import {Button} from "antd";

function Item({ title, content, section, image, image_alt, image_title, link }) {
    const imageSrc =
        image?.indexOf("base64") === -1
            ? `/cluar/images/page_${section}/${image}`
            : image;

    return (
        <article className="tool-card">
            <img
                className="tool-card__image"
                src={imageSrc}
                alt={image_alt}
                title={image_title}
                loading="lazy"
            />
            <div className="tool-card__body">
                <h3 dangerouslySetInnerHTML={{ __html: title }} className="tool-card__title" />
                <p dangerouslySetInnerHTML={{ __html: content }} className="tool-card__text" />
                <div className="tool-card__button">
                    <Button
                        className="tool-card__button-2"
                        href={link}
                    >
                        {Cluar.plainTranslation('button-tool-card')}
                    </Button>
              </div>
            </div>
        </article>
    );
}
export default Item;