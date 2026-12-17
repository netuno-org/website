import React from "react";
import Cluar from "../../../../common/Cluar.js";
import "./index.less";

const getPillars = () => [
  {
    num: "01",
    title: Cluar.plainTranslation('pillars-forms-fields'),
    body: Cluar.plainTranslation('pillars-forms-body'),
    tags: ["MariaDB", "PostgreSQL", "SQL Server", "H2", "CockroachDB"],
    more: Cluar.plainTranslation('pillars-forms-more'),
  },
  {
    num: "02",
    title: Cluar.plainTranslation('pillars-frontend-title'),
    body: Cluar.plainTranslation('pillars-frontend-body'),
    tags: ["React", "Webpack", "Sass", "Less", "Ant Design"],
    more: Cluar.plainTranslation('pillars-frontend-more'),
  },
  {
    num: "03",
    title: Cluar.plainTranslation('pillars-rest-title'),
    body: Cluar.plainTranslation('pillars-rest-body'),
    tags: ["JavaScript", "Kotlin", "Groovy", "Python", "Ruby", "Java"],
    more: Cluar.plainTranslation('pillars-rest-more'),
  },
  {
    num: "04",
    title: Cluar.plainTranslation('pillars-integrate-title'),
    body: Cluar.plainTranslation('pillars-integrate-body'),
    tags: ["Firebase", "SOAP", "Excel", "Mail", "SMS", "PDF"],
    more: Cluar.plainTranslation('pillars-integrate-more'),
  },
];

function Item({ }) {
  const pillars = getPillars();
    return (
        <div className="pillars">
            {pillars.map((p, i) => (
                <div key={p.title} delay={i * 80}>
                    <article className="pillar-card">
                        <div aria-hidden className="pillar-card__orbit">
                            <span className="pillar-card__dot" />
                        </div>

                        <span className="pillar-card__num">{p.num}</span>
                        <h3 className="pillar-card__title">{p.title}</h3>
                        <p className="pillar-card__body">{p.body}</p>
                        <div className="pillar-card__tags">
                            {p.tags.map((t) => (
                                <span key={t} className="pillar-card__tag">
                                    {t}
                                </span>
                            ))}
                        </div>
                        <div className="pillar-card__more">{p.more} →</div>
                    </article>
                </div>
            ))}
        </div>
    );
}
export default Item;