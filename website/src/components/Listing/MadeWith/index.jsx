import React from "react";
import Item from "./Item";
import "./index.less";

function MadeWith({ type, items }) {
    const children = [];

    if (items && Array.isArray(items)) {
        for (const item of items) {
            children.push(<Item key={item.uid} {...{ type, ...item }} />);
        }
    }

    return (
        <section className="made-with__section made-with__section--tight">
            {children}
        </section>
    );
}
export default MadeWith;