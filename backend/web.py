from flask import Blueprint, render_template

web_bp = Blueprint('web', __name__)


@web_bp.route('/ui')
def ui():
    return render_template('ui.html')


@web_bp.route('/app')
def app_page():
    return render_template('index.html')
