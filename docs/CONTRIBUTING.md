# Contributing to Smart Dustbin

Thank you for your interest in contributing to this project!

## How to Contribute

### Reporting Bugs
- Check if the bug already exists in Issues
- Provide a clear description with steps to reproduce
- Include hardware setup details and serial output
- Mention your Arduino board type and VL53L0X sensor variant

### Suggesting Enhancements
- Describe the enhancement clearly
- Explain the use case and benefits
- Provide examples if applicable

### Code Contributions
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test thoroughly with your hardware setup
5. Commit with clear messages (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Code Style Guidelines
- Use clear variable names
- Add comments for complex logic
- Keep functions focused and modular
- Test on actual Arduino Uno hardware
- Update documentation for any changes

## Testing
Before submitting changes:
1. Verify code compiles in PlatformIO
2. Test with VL53L0X sensor connected
3. Test servo movement at different angles
4. Verify serial output at 115200 baud
5. Check for memory usage (flash/RAM)

## License
By contributing, you agree that your contributions will be licensed under the MIT License.

## Questions?
Open an issue or discussion for questions about contributing.
