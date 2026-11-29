import SceneKit
import UIKit

/// Soft HT dressageletter accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDressageLetterLook3D {

    static func applyAll(on root: SCNNode) {
        addLetters(on: root)
        addBases(on: root)
        addFlowers(on: root)
        addCones(on: root)
        addRail(on: root)
        addCorners(on: root)
        addPath(on: root)
        addFlags(on: root)
        addBench(on: root)
        addCenter(on: root)
        addBucket(on: root)
        addShadow(on: root)
        polishDressageLetterMaterials(on: root)
    

    }
    private static func addLetters(on root: SCNNode) {
        if root.childNode(withName: "htDressageLetters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageLetters"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<6 {
            let l = GeometryKit3D.dressageLetterBlock(index: i)
            let ang = Float(i) * (.pi / 3)
            l.position = SCNVector3(p.x + cos(ang) * 4.0, 0, p.z + sin(ang) * 4.0)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    

    }
    private static func addBases(on root: SCNNode) {
        if root.childNode(withName: "htDressageBases", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageBases"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<6 {
            let b = GeometryKit3D.dressageLetterBase()
            let ang = Float(i) * (.pi / 3)
            b.position = SCNVector3(p.x + cos(ang) * 4.0, 0, p.z + sin(ang) * 4.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htDressageFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageFlowers"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<4 {
            let f = GeometryKit3D.dressageLetterFlower(index: i)
            f.position = SCNVector3(p.x - 2.0 + Float(i) * 1.3, 0, p.z + 5.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htDressageCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageCones"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<4 {
            let c = GeometryKit3D.dressageLetterCone(index: i)
            c.position = SCNVector3(p.x - 1.5 + Float(i) * 1.0, 0, p.z - 5.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addRail(on root: SCNNode) {
        if root.childNode(withName: "htDressageRail", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageRail"
        let p = WorldCoords3D.place(.dressageArena)
        let r = GeometryKit3D.dressageLetterRail()
        r.position = SCNVector3(p.x, 0, p.z + 5.5)
        group.addChildNode(r)
        root.addChildNode(group)
    

    }
    private static func addCorners(on root: SCNNode) {
        if root.childNode(withName: "htDressageCorners", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageCorners"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<4 {
            let c = GeometryKit3D.dressageLetterCorner(index: i)
            let x: Float = i % 2 == 0 ? -4.5 : 4.5
            let z: Float = i < 2 ? -4.5 : 4.5
            c.position = SCNVector3(p.x + x, 0, p.z + z)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htDressagePath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressagePath"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<3 {
            let s = GeometryKit3D.dressageLetterPath(index: i)
            s.position = SCNVector3(p.x, 0, p.z - 5.5 - Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htDressageFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageFlags"
        let p = WorldCoords3D.place(.dressageArena)
        for i in 0..<2 {
            let f = GeometryKit3D.dressageLetterFlag(index: i)
            f.position = SCNVector3(p.x + (i == 0 ? -5.0 : 5.0), 0, p.z)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htDressageBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageBench"
        let p = WorldCoords3D.place(.dressageArena)
        let b = GeometryKit3D.dressageLetterBench()
        b.position = SCNVector3(p.x + 5.5, 0, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addCenter(on root: SCNNode) {
        if root.childNode(withName: "htDressageCenter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageCenter"
        let p = WorldCoords3D.place(.dressageArena)
        let c = GeometryKit3D.dressageLetterCenter()
        c.position = SCNVector3(p.x, 0.02, p.z)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htDressageBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageBucket"
        let p = WorldCoords3D.place(.dressageArena)
        let b = GeometryKit3D.dressageLetterBucket()
        b.position = SCNVector3(p.x + 5.5, 0, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htDressageShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDressageShadow"
        let p = WorldCoords3D.place(.dressageArena)
        let s = GeometryKit3D.dressageLetterShadow()
        s.position = SCNVector3(p.x, 0.01, p.z)
        s.scale = SCNVector3(3.0, 1, 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishDressageLetterMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htDressageLetters",
            "htDressageBases",
            "htDressageFlowers",
            "htDressageCones",
            "htDressageRail",
            "htDressageCorners",
            "htDressagePath",
            "htDressageFlags",
            "htDressageBench",
            "htDressageCenter",
            "htDressageBucket",
            "htDressageShadow",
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
