# Contributing to Hospital Management System

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## Code of Conduct

By participating in this project, you agree to maintain a respectful and inclusive environment for all contributors.

## How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in Issues
2. If not, create a new issue with:
   - Clear title and description
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable
   - Environment details (OS, browser, versions)

### Suggesting Features

1. Check existing feature requests in Issues
2. Create a new issue with:
   - Clear description of the feature
   - Use cases and benefits
   - Proposed implementation (optional)

### Pull Requests

1. **Fork the repository**
   ```bash
   git clone https://github.com/yourusername/hospital-management-system.git
   cd hospital-management-system
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the existing code style
   - Write clear, commented code
   - Add tests if applicable
   - Update documentation

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add amazing feature"
   ```

   Use conventional commits:
   - `feat:` New feature
   - `fix:` Bug fix
   - `docs:` Documentation changes
   - `style:` Code style changes (formatting)
   - `refactor:` Code refactoring
   - `test:` Adding tests
   - `chore:` Maintenance tasks

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your branch
   - Fill in the PR template
   - Link any related issues

## Development Setup

See README.md for complete setup instructions.

### Quick Start

```bash
# Install dependencies
npm install

# Setup environment
cp .env.example .env.local

# Run development server
npm run dev
```

### Code Style

- Use TypeScript for type safety
- Follow ESLint rules
- Use Prettier for formatting
- Write meaningful variable names
- Add comments for complex logic

### Testing

```bash
# Run tests
npm run test

# Run tests in watch mode
npm run test:watch

# Check coverage
npm run test:coverage
```

## Project Structure

```
src/
├── app/          # Next.js pages
├── components/   # React components
├── lib/          # Utilities and helpers
├── services/     # Business logic
├── types/        # TypeScript types
└── hooks/        # Custom React hooks
```

## Areas for Contribution

### High Priority
- Additional UI components
- Test coverage
- Performance optimizations
- Accessibility improvements
- Documentation

### Feature Ideas
- Mobile app (React Native)
- Advanced reporting
- Integration with external systems
- Multi-language support
- Voice-to-text for clinical notes

### Good First Issues

Look for issues labeled `good-first-issue` for beginner-friendly tasks.

## Security

If you discover a security vulnerability:
1. **DO NOT** create a public issue
2. Email security@yourhospitalsystem.com
3. Include detailed information
4. Wait for response before disclosure

## Questions?

- Open a discussion in GitHub Discussions
- Join our Discord server (link in README)
- Email: contribute@yourhospitalsystem.com

## Recognition

Contributors will be acknowledged in:
- README.md contributors section
- Release notes
- Project website (if applicable)

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for making this project better!
