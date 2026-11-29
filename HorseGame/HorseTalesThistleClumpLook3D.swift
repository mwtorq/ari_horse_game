import SceneKit
import UIKit

/// Soft HT ThistleClump accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesThistleClumpLook3D {

    static func applyAll(on root: SCNNode) {
        addThistleStems(on: root)
        addThistleHeads(on: root)
        addThistleLeaves(on: root)
        addThistleSpines(on: root)
        addThistleBees(on: root)
        addThistleDew(on: root)
        addThistleGrass(on: root)
        addThistleStone(on: root)
        addThistleSoil(on: root)
        addThistleCloth(on: root)
        addThistleBase(on: root)
        addThistleShadow(on: root)
        polishThistleClumpMaterials(on: root)
    }

    private static func addThistleStems(on root: SCNNode) {
        if root.childNode(withName: "htThistleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<6 {
            let s = GeometryKit3D.thistleClumpStem(index: i)
            s.position = SCNVector3(p.x - 0.8 + Float(i) * 0.12, 0.25, p.z + 0.6)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addThistleHeads(on root: SCNNode) {
        if root.childNode(withName: "htThistleHeads", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleHeads"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<6 {
            let h = GeometryKit3D.thistleClumpHead(index: i)
            h.position = SCNVector3(p.x - 0.8 + Float(i) * 0.12, 0.48, p.z + 0.6)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }
    private static func addThistleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThistleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.thistleClumpLeaf(index: i)
            l.position = SCNVector3(p.x - 0.85 + Float(i) * 0.14, 0.2, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThistleSpines(on root: SCNNode) {
        if root.childNode(withName: "htThistleSpines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleSpines"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let s = GeometryKit3D.thistleClumpSpine(index: i)
            s.position = SCNVector3(p.x - 0.75 + Float(i) * 0.1, 0.35, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addThistleBees(on root: SCNNode) {
        if root.childNode(withName: "htThistleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.thistleClumpBee(index: i)
            b.position = SCNVector3(p.x - 0.7 + Float(i) * 0.12, 0.55, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThistleDew(on root: SCNNode) {
        if root.childNode(withName: "htThistleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let d = GeometryKit3D.thistleClumpDew(index: i)
            d.position = SCNVector3(p.x - 0.78 + Float(i) * 0.08, 0.4, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThistleGrass(on root: SCNNode) {
        if root.childNode(withName: "htThistleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let g = GeometryKit3D.thistleClumpGrass(index: i)
            g.position = SCNVector3(p.x - 0.9 + Float(i) * 0.12, 0.12, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThistleStone(on root: SCNNode) {
        if root.childNode(withName: "htThistleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.thistleClumpStone(index: i)
            s.position = SCNVector3(p.x - 0.95 + Float(i) * 0.18, 0.06, p.z + 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addThistleSoil(on root: SCNNode) {
        if root.childNode(withName: "htThistleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleSoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.thistleClumpSoil()
        s.position = SCNVector3(p.x - 0.55, 0.03, p.z + 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addThistleCloth(on root: SCNNode) {
        if root.childNode(withName: "htThistleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.thistleClumpCloth()
        c.position = SCNVector3(p.x - 0.55, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addThistleBase(on root: SCNNode) {
        if root.childNode(withName: "htThistleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.thistleClumpBase()
        b.position = SCNVector3(p.x - 0.55, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addThistleShadow(on root: SCNNode) {
        if root.childNode(withName: "htThistleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThistleShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.thistleClumpShadow()
        sh.position = SCNVector3(p.x - 0.55, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishThistleClumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
