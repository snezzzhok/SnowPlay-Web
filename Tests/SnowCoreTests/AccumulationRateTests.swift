#if canImport(XCTest)
import XCTest
#else
import Foundation
#endif
@testable import SnowCore
final class AccumulationRateTests:XCTestCase {
 func testOldSettingsDefaultAndLimits() throws {
  var object=try JSONSerialization.jsonObject(with:JSONEncoder().encode(Configuration())) as! [String:Any]
  object.removeValue(forKey:"accumulationRate")
  let restored=try Configuration.decodeCompatible(JSONSerialization.data(withJSONObject:object))
  XCTAssertEqual(restored.accumulationRate,1)
  object["accumulationRate"]=0
  let disabled=try Configuration.decodeCompatible(JSONSerialization.data(withJSONObject:object))
  XCTAssertEqual(disabled.accumulationRate,0)
  var c=Configuration();c.accumulationRate=999;c.validate();XCTAssertEqual(c.accumulationRate,5)
  c.accumulationRate = -1;c.validate();XCTAssertEqual(c.accumulationRate,0)
  c.accumulationRate = .nan;c.validate();XCTAssertEqual(c.accumulationRate,1)
 }
 func testMoreAccumulationWithoutMoreParticles() {
  func simulate(_ rate:Double)->Double {
   let surfaces=SurfaceManager();surfaces.surfaces["ground-test"]=SnowSurface(id:"ground-test",screenID:"test",frame:Rect(0,98,1000,1),maxHeight:70)
   let engine=ParticleEngine(bounds:Rect(0,0,1000,100),surfaces:surfaces,seed:44);engine.setCount(30)
   var config=Configuration();config.accumulationRate=rate
   for _ in 0..<120 {engine.step(dt:1.0/60,config:config)}
   XCTAssertEqual(engine.particles.count,30)
   return surfaces.surfaces["ground-test"]!.volume
  }
  XCTAssertEqual(simulate(0),0)
  let slow=simulate(0.1),fast=simulate(5)
  XCTAssertGreaterThan(slow,0);XCTAssertGreaterThan(fast,slow*5)
 }

 func testFallingClumpsOnlyDepositWhenAccumulationIsEnabled() {
  let surfaces=SurfaceManager()
  let ground=SnowSurface(id:"ground-test",screenID:"test",frame:Rect(0,98,1000,1),maxHeight:70)
  surfaces.surfaces[ground.id]=ground
  let engine=ParticleEngine(bounds:Rect(0,0,1000,100),surfaces:surfaces)
  let clump=SnowFallEvent([SnowChunk(Vec(500,80),Vec(0,20),100,fallsToGround:true)])
  var config=Configuration()
  config.accumulationRate=0
  engine.emit(clump)
  for _ in 0..<60 {engine.step(dt:1.0/60,config:config)}
  XCTAssertEqual(surfaces.surfaces[ground.id]?.volume,0)
  XCTAssertEqual(engine.escapedMass,100)

  config.accumulationRate=1
  engine.emit(clump)
  for _ in 0..<60 {engine.step(dt:1.0/60,config:config)}
  XCTAssertGreaterThan(surfaces.surfaces[ground.id]?.volume ?? 0,0)
 }
}
