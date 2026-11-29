import SceneKit
import UIKit

/// Soft HT trailmarker accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTrailMarkerLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addBoard(on: root)
        addArrows(on: root)
        addBlazes(on: root)
        addStones(on: root)
        addMile(on: root)
        addFlowers(on: root)
        addCairn(on: root)
        addLantern(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishTrailMarkerMaterials(on: root)
    

    }
    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htTrailPost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailPost"
        let p = WorldCoords3D.place(.forest)
        let p0 = GeometryKit3D.trailMarkerPost()
        p0.position = SCNVector3(p.x + 2.0, 0, p.z - 3.0)
        group.addChildNode(p0)
        root.addChildNode(group)
    

    }
    private static func addBoard(on root: SCNNode) {
        if root.childNode(withName: "htTrailBoard", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailBoard"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.trailMarkerBoard()
        b.position = SCNVector3(p.x + 2.0, 1.2, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addArrows(on root: SCNNode) {
        if root.childNode(withName: "htTrailArrows", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailArrows"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let a = GeometryKit3D.trailMarkerArrow(index: i)
            a.position = SCNVector3(p.x + 2.0, 1.15 + Float(i) * 0.12, p.z - 2.95)
            a.eulerAngles.y = Float(i) * 0.8
            group.addChildNode(a)
        }
        root.addChildNode(group)
    

    }
    private static func addBlazes(on root: SCNNode) {
        if root.childNode(withName: "htTrailBlazes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailBlazes"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.trailMarkerBlaze(index: i)
            b.position = SCNVector3(p.x + 2.05, 0.5 + Float(i) * 0.25, p.z - 3.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addStones(on root: SCNNode) {
        if root.childNode(withName: "htTrailStones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailStones"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.trailMarkerStone(index: i)
            s.position = SCNVector3(p.x + 1.5 + Float(i) * 0.4, 0, p.z - 2.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addMile(on root: SCNNode) {
        if root.childNode(withName: "htTrailMile", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailMile"
        let p = WorldCoords3D.place(.forest)
        let m = GeometryKit3D.trailMarkerMile()
        m.position = SCNVector3(p.x + 2.0, 1.4, p.z - 2.95)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htTrailFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailFlowers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let f = GeometryKit3D.trailMarkerFlower(index: i)
            f.position = SCNVector3(p.x + 1.6 + Float(i) * 0.25, 0, p.z - 3.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addCairn(on root: SCNNode) {
        if root.childNode(withName: "htTrailCairn", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailCairn"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.trailMarkerCairn()
        c.position = SCNVector3(p.x + 2.8, 0, p.z - 3.0)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htTrailLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.trailMarkerLantern()
        l.position = SCNVector3(p.x + 2.0, 1.5, p.z - 3.0)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htTrailPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailPath"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let s = GeometryKit3D.trailMarkerPath(index: i)
            s.position = SCNVector3(p.x + 2.0, 0, p.z - 2.2 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htTrailBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.trailMarkerBase()
        b.position = SCNVector3(p.x + 2.0, 0, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrailShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrailShadow"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.trailMarkerShadow()
        s.position = SCNVector3(p.x + 2.0, 0.01, p.z - 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishTrailMarkerMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htTrailPost",
            "htTrailBoard",
            "htTrailArrows",
            "htTrailBlazes",
            "htTrailStones",
            "htTrailMile",
            "htTrailFlowers",
            "htTrailCairn",
            "htTrailLantern",
            "htTrailPath",
            "htTrailBase",
            "htTrailShadow",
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
