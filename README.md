# Leak Detection System

A comprehensive Rails application for managing leak detection services, field testing, and reporting.

## 🎯 Requirements Alignment

This system is designed to address specific leak detection industry requirements:

### 1. **Sensor Data Capture & Storage**

**Requirement:** Capture and store data from leak detection tools (moisture meters, thermal cameras, UV fluorescence)

**Solution:**

- Enhanced `EquipmentLog` model with JSON storage for sensor readings
- Support for multiple equipment types: moisture meters, thermal cameras, UV fluorescence, pressure gauges, etc.
- Structured data storage with timestamps and units
- API endpoints for real-time sensor data ingestion

```ruby
# Example: Adding sensor readings
equipment_log.add_reading('moisture', 25.5, '%')
equipment_log.add_reading('temperature', 18.2, '°C')
equipment_log.add_reading('uv_intensity', 0.8, 'lux')
```

### 2. **Mobile Field Testing Forms**

**Requirement:** Fast, consistent mobile forms for 6+ different tests (moisture, salt, nitrate, temp, pH, thermal)

**Solution:**

- Smart test templates with dynamic field generation
- Pre-configured test types: moisture, salt, nitrate, temperature, pH, thermal, UV dye, pressure, visual, chlorine
- Mobile-responsive forms with offline capability
- Batch test entry for efficiency

```ruby
# Test types supported
TEST_TYPES = {
  'moisture' => 'Moisture Test',
  'salt' => 'Salt Test',
  'nitrate' => 'Nitrate Test',
  'temperature' => 'Temperature Test',
  'ph' => 'pH Test',
  'thermal' => 'Thermal Imaging',
  'uv_dye' => 'UV Dye Test',
  # ... more
}
```

### 3. **UV Dye Tracing & Multi-Modal Correlation**

**Requirement:** Link dye test results with thermal images and moisture data

**Solution:**

- Enhanced photo model with correlation tracking
- Photo types: visual, thermal, UV dye, moisture maps, before/after
- Cross-referencing system linking photos to specific tests
- Annotation system for marking leak locations

```ruby
# Linking photos to tests
photo.add_correlation(test.id, 'uv_dye_evidence', 'Dye visible at pipe joint')
photo.add_correlation(thermal_test.id, 'thermal_correlation', 'Hot spot matches dye location')
```

### 4. **Machine Learning Integration**

**Requirement:** Predict leak types based on test data (e.g., salt + temp + chlorine = hot water pipe)

**Solution:**

- Feature extraction from test readings and equipment data
- ML model integration points for prediction APIs
- Confidence scoring and prediction tracking
- Automated pattern recognition for common leak types

**Planned Implementation:**

```ruby
# Example ML prediction structure
class LeakPrediction < ApplicationRecord
  belongs_to :job
  belongs_to :test

  # Features extracted from test data
  # Prediction type (hot_water_pipe, cold_water_pipe, etc.)
  # Confidence score
  # Timestamp
end
```

### 5. **Smart Template System**

**Requirement:** Dynamic forms that change based on test outcomes (e.g., follow-up tests if salt is high)

**Solution:**

- Intelligent test logic with conditional follow-ups
- Automated suggestion system for additional tests
- Rule-based template generation

```ruby
# Smart template logic
def requires_follow_up?
  return true if result == 'fail' || result == 'critical'
  return true if test_type == 'salt' && readings&.dig('salt', 'value').to_f > 50
  return true if test_type == 'moisture' && readings&.dig('moisture', 'value').to_f > 20
  false
end

def suggested_follow_up_tests
  case test_type
  when 'salt'
    ['moisture', 'nitrate', 'ph'] if result == 'high' || result == 'fail'
  when 'moisture'
    ['thermal', 'uv_dye'] if result == 'high' || result == 'fail'
  # ... more logic
  end
end
```

### 6. **Photo & Test Organization**

**Requirement:** Attach photos with annotations to specific rooms/zones for logical reporting

**Solution:**

- Hierarchical organization: Job → Room → Test → Photo
- Rich annotation system with JSON storage
- Photo categorization (before/after, evidence, thermal, UV dye)
- Zone-based organization within rooms

### 7. **External System Integration**

**Requirement:** Sync with ServiceM8 job records and Xero invoicing

**Solution:**

- RESTful API endpoints for external integrations
- Webhook support for real-time data sync
- Export capabilities for ServiceM8 and Xero
- Job status synchronization

**Planned API Endpoints:**

```
GET /api/jobs/:id/export_servicem8
POST /api/webhooks/servicem8_update
GET /api/jobs/:id/xero_invoice_data
```

### 8. **Equipment Usage Tracking**

**Requirement:** Automate equipment usage tracking in reports

**Solution:**

- Comprehensive equipment logging with usage reasons
- Automated report generation including equipment lists
- Equipment type categorization and usage statistics

```ruby
EQUIPMENT_TYPES = {
  'moisture_meter' => 'Moisture Meter',
  'thermal_camera' => 'Thermal Camera',
  'uv_fluorescence' => 'UV Fluorescence',
  'borescope' => 'Borescope',
  'dye_test' => 'Dye Test Kit',
  # ... more equipment types
}
```

### 9. **Legal/Insurance Compliance**

**Requirement:** Traceable, timestamped, tamper-proof data for legal/insurance contexts

**Solution:**

- Comprehensive audit logging system
- Immutable timestamps on all records
- Digital signatures for report integrity
- Chain of custody tracking
- Export capabilities for legal documentation

### 10. **Comprehensive Dashboard**

**Requirement:** Dashboard showing leak history, test results, and photos searchable by postcode/client

**Solution:**

- Advanced search and filtering capabilities
- Geographic search by postcode
- Client-based history views
- Timeline visualization of leak events
- Photo galleries with test correlations

## 🏗️ System Architecture

### Core Models

- **Job**: Main work order with client, address, status
- **Client**: Customer information and contact details
- **Room**: Specific areas within a job site
- **Test**: Individual test results with readings and metadata
- **Photo**: Images with annotations and correlations
- **EquipmentLog**: Equipment usage and sensor data
- **AuditLog**: Complete audit trail for compliance

### Key Features

- **Mobile-First Design**: Responsive forms optimized for field use
- **Real-Time Updates**: Live data synchronization
- **Offline Capability**: Forms work without internet connection
- **Multi-Media Support**: Photos, annotations, sensor data
- **Compliance Ready**: Audit trails, timestamps, digital signatures
- **API-First**: RESTful APIs for external integrations

## 🚀 Getting Started

### Prerequisites

- Ruby 3.2+
- Rails 8.0+
- PostgreSQL
- Node.js (for Tailwind CSS)

### Installation

```bash
git clone <repository>
cd leak-detection-system
bundle install
bin/rails db:create db:migrate db:seed
bin/dev
```

### Development

```bash
# Start development server with Tailwind CSS watching
bin/dev

# Run tests
bin/rails test

# Generate reports
bin/rails reports:generate
```

## 📊 Data Flow

1. **Field Technician** creates job and enters room information
2. **Equipment** is logged with sensor readings
3. **Tests** are performed with structured data entry
4. **Photos** are taken and annotated with test correlations
5. **Reports** are generated with all data integrated
6. **External Systems** receive data via API/webhooks

## 🔧 Configuration

### Environment Variables

```bash
# Database
DATABASE_URL=postgresql://localhost/leak_detection

# External APIs
SERVICEM8_API_KEY=your_key
XERO_CLIENT_ID=your_client_id

# File Storage
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
```

### Customization

- Test types can be configured in `app/models/test.rb`
- Equipment types in `app/models/equipment_log.rb`
- Photo types in `app/models/photo.rb`

## 📈 Future Enhancements

### Phase 2 Features

- **ML Integration**: Automated leak type prediction
- **Mobile App**: Native iOS/Android applications
- **Real-Time Alerts**: Instant notifications for critical findings
- **Advanced Analytics**: Trend analysis and predictive maintenance
- **3D Mapping**: Spatial visualization of leak locations

### Integration Roadmap

- **ServiceM8**: Full job management integration
- **Xero**: Automated invoicing and accounting
- **Google Maps**: Geographic data and routing
- **Weather APIs**: Environmental factor correlation

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:

- Email: support@leakdetection.com
- Documentation: [docs.leakdetection.com](https://docs.leakdetection.com)
- Issues: [GitHub Issues](https://github.com/your-org/leak-detection-system/issues)
