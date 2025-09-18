import { LitElement, css, html } from 'https://cdn.jsdelivr.net/gh/lit/dist@3/core/lit-core.min.js';

export class HelloWorld extends LitElement {
    static properties = {
        title: { type: String },
        count: { type: Number },
    };
    // Define scoped styles right with your component, in plain CSS
    static styles = css`
    :host {
      color: blue;
    }
    input{
        font-weight:bold;
        }
  `;

    constructor() {
        super();
        // Declare reactive properties
        this.title = 'World world';
        this.count = 0;
    }

    // Render the UI as a function of component state
    render() {
        return html`<h2>${this.title}-count:${this.count}</h2>
            <input type="button" @click=${this._addCount} value="點我"></input>
            <slot name='s1'></slot>
            <slot name='s2'></slot>
            
        `;
    }

    _addCount() {
        
        this.count++;
        this.dispatchEvent(new CustomEvent('addEvent', { detail: this.count }));
    }


}
customElements.define('hello-world', HelloWorld);
