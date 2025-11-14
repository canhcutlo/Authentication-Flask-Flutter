from flask import Flask, jsonify
from config import get_config
from extensions import db, bcrypt, jwt, token_blocklist
from auth import auth_bp
from web import web_bp


def create_app():
    app = Flask(__name__)
    cfg = get_config()
    app.config.from_object(cfg)

    # Init extensions
    db.init_app(app)
    bcrypt.init_app(app)
    jwt.init_app(app)

    # JWT callbacks
    @jwt.token_in_blocklist_loader
    def check_if_token_revoked(jwt_header, jwt_payload):
        return jwt_payload['jti'] in token_blocklist

    @jwt.revoked_token_loader
    def revoked_token_callback(jwt_header, jwt_payload):
        return jsonify({'error': 'Token has been revoked'}), 401

    @jwt.invalid_token_loader
    def invalid_token_callback(err):
        return jsonify({'error': 'Invalid token', 'detail': str(err)}), 422

    @jwt.unauthorized_loader
    def missing_token_callback(err):
        return jsonify({'error': 'Missing authorization header'}), 401

    @jwt.expired_token_loader
    def expired_token_callback(jwt_header, jwt_payload):
        return jsonify({'error': 'Token has expired'}), 401

    # Blueprints
    app.register_blueprint(auth_bp)
    app.register_blueprint(web_bp)

    @app.route('/')
    def index():
        return jsonify({'status': 'ok'}), 200

    # Create DB tables
    with app.app_context():
        db.create_all()

    return app


if __name__ == '__main__':
    app = create_app()
    app.run(debug=True)
