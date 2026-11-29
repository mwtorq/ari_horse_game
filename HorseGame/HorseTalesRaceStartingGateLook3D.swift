import SceneKit
import UIKit

/// Soft HT racestartinggate accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRaceStartingGateLook3D {

    static func applyAll(on root: SCNNode) {
        addFrame(on: root)
        addStalls(on: root)
        addDoors(on: root)
        addNumbers(on: root)
        addBell(on: root)
        addFlags(on: root)
        addLights(on: root)
        addPlatform(on: root)
        addLever(on: root)
        addCones(on: root)
        addPath(on: root)
        addShadow(on: root)
        polishRaceStartingGateMaterials(on: root)
    

    }
    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htRaceGateFrame", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceGateFrame"
        let p = WorldCoords3D.place(.raceTrack)
        let f = GeometryKit3D.raceGateFrame()
        f.position = SCNVector3(p.x - 5.0, 0, p.z)
        group.addChildNode(f)
        root.addChildNode(group)
    

    }
    private static func addStalls(on root: SCNNode) {
        if root.childNode(withName: "htRaceStalls", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceStalls"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<4 {
            let s = GeometryKit3D.raceGateStall(index: i)
            s.position = SCNVector3(p.x - 5.0 + Float(i) * 1.0 - 1.5, 0, p.z)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addDoors(on root: SCNNode) {
        if root.childNode(withName: "htRaceDoors", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceDoors"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<4 {
            let d = GeometryKit3D.raceGateDoor(index: i)
            d.position = SCNVector3(p.x - 5.0 + Float(i) * 1.0 - 1.5, 0, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    

    }
    private static func addNumbers(on root: SCNNode) {
        if root.childNode(withName: "htRaceNumbers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceNumbers"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<4 {
            let n = GeometryKit3D.raceGateNumber(index: i)
            n.position = SCNVector3(p.x - 5.0 + Float(i) * 1.0 - 1.5, 1.5, p.z + 0.5)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    

    }
    private static func addBell(on root: SCNNode) {
        if root.childNode(withName: "htRaceBell", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceBell"
        let p = WorldCoords3D.place(.raceTrack)
        let b = GeometryKit3D.raceGateBell()
        b.position = SCNVector3(p.x - 5.0, 2.3, p.z)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htRaceFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceFlags"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<2 {
            let f = GeometryKit3D.raceGateFlag(index: i)
            f.position = SCNVector3(p.x - 7.0 + Float(i) * 4.0, 2.0, p.z)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addLights(on root: SCNNode) {
        if root.childNode(withName: "htRaceLights", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceLights"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<2 {
            let l = GeometryKit3D.raceGateLight(index: i)
            l.position = SCNVector3(p.x - 5.0 + Float(i) * 0.3 - 0.15, 2.4, p.z)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    

    }
    private static func addPlatform(on root: SCNNode) {
        if root.childNode(withName: "htRacePlatform", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRacePlatform"
        let p = WorldCoords3D.place(.raceTrack)
        let pl = GeometryKit3D.raceGatePlatform()
        pl.position = SCNVector3(p.x - 5.0, 0, p.z)
        group.addChildNode(pl)
        root.addChildNode(group)
    

    }
    private static func addLever(on root: SCNNode) {
        if root.childNode(withName: "htRaceLever", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceLever"
        let p = WorldCoords3D.place(.raceTrack)
        let l = GeometryKit3D.raceGateLever()
        l.position = SCNVector3(p.x - 3.0, 0.5, p.z + 0.8)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htRaceCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceCones"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<3 {
            let c = GeometryKit3D.raceGateCone(index: i)
            c.position = SCNVector3(p.x - 6.0 + Float(i) * 1.0, 0, p.z + 1.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htRacePath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRacePath"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<4 {
            let s = GeometryKit3D.raceGatePath(index: i)
            s.position = SCNVector3(p.x - 5.0, 0, p.z + 2.0 + Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htRaceGateShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceGateShadow"
        let p = WorldCoords3D.place(.raceTrack)
        let s = GeometryKit3D.raceGateShadow()
        s.position = SCNVector3(p.x - 5.0, 0.01, p.z)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishRaceStartingGateMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htRaceGateFrame",
            "htRaceStalls",
            "htRaceDoors",
            "htRaceNumbers",
            "htRaceBell",
            "htRaceFlags",
            "htRaceLights",
            "htRacePlatform",
            "htRaceLever",
            "htRaceCones",
            "htRacePath",
            "htRaceGateShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
