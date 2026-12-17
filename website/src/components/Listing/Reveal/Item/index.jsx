import React from "react";
import { Row } from "antd";
import StatCard from "../../StatCard";
import CountUp from "../../../Banner/CountUp";
import Cluar from "../../../../common/Cluar.js";
import "./index.less";


function Item({ }) {
    return (
        <section className="stat__section">
            <Row>
                <div className="stat__stat-card ">
                    <StatCard from={50} to={80}
                        label= {Cluar.plainTranslation('stat-card-title')}
                        note= {Cluar.plainTranslation('stat-card-body')}
                    />
                    <StatCard from={70} to={90}
                        label= {Cluar.plainTranslation('stat-card-label')}
                        note= {Cluar.plainTranslation('stat-card-note')}
                    />
                    <div className="stat__count-card">
                        <div className="stat__count-value">
                            <CountUp to={6} />
                        </div>
                        <p className="stat__count-label">{Cluar.plainTranslation('count-label-languages')}</p>
                        <p className="stat__count-note">JS, Kotlin, Groovy, Python, Ruby, Java.</p>
                    </div>
                    <div className="stat__count-card">
                        <div className="stat__count-value">
                            <CountUp to={5} />
                        </div>
                        <p className="stat__count-label">{Cluar.plainTranslation('count-label-databases')}</p>
                        <p className="stat__count-note">MariaDB, PostgreSQL, SQL Server, H2, CockroachDB.</p>
                    </div>
                </div>
            </Row>
        </section>
    );
}
export default Item;