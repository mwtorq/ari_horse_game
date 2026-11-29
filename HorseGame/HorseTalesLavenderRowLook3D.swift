import SceneKit
import UIKit

/// Soft HT LavenderRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLavenderRowLook3D {

    static func applyAll(on root: SCNNode) {
        addLavBlooms(on: root)
        addLavStems(on: root)
        addLavLeaves(on: root)
        addLavBees(on: root)
        addLavDew(on: root)
        addLavGrass(on: root)
        addLavButterfly(on: root)
        addLavStone(on: root)
        addLavSoil(on: root)
        addLavCloth(on: root)
        addLavBase(on: root)
        addLavShadow(on: root)
        polishLavenderRowMaterials(on: root)
    }

    private static func addLavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.lavenderRowBloom(index: i)
            b.position = SCNVector3(p.x + 1.4 + Float(i % 4) * 0.12, 0.2, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLavStems(on root: SCNNode) {
        if root.childNode(withName: "htLavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.lavenderRowStem(index: i)
            s.position = SCNVector3(p.x + 1.4 + Float(i % 4) * 0.12, 0.1, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.lavenderRowLeaf(index: i)
            l.position = SCNVector3(p.x + 1.3499999999999999 + Float(i) * 0.12, 0.08, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLavBees(on root: SCNNode) {
        if root.childNode(withName: "htLavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.lavenderRowBee(index: i)
            b.position = SCNVector3(p.x + 1.5 + Float(i) * 0.12, 0.35, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLavDew(on root: SCNNode) {
        if root.childNode(withName: "htLavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.lavenderRowDew(index: i)
            d.position = SCNVector3(p.x + 1.45 + Float(i) * 0.08, 0.18, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLavGrass(on root: SCNNode) {
        if root.childNode(withName: "htLavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.lavenderRowGrass(index: i)
            g.position = SCNVector3(p.x + 1.2999999999999998 + Float(i) * 0.1, 0.1, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.lavenderRowButterfly(index: i)
            b.position = SCNVector3(p.x + 1.5499999999999998 + Float(i) * 0.2, 0.4, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLavStone(on root: SCNNode) {
        if root.childNode(withName: "htLavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.lavenderRowStone(index: i)
            s.position = SCNVector3(p.x + 1.25 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLavSoil(on root: SCNNode) {
        if root.childNode(withName: "htLavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.lavenderRowSoil()
        s.position = SCNVector3(p.x + 1.5499999999999998, 0.03, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addLavCloth(on root: SCNNode) {
        if root.childNode(withName: "htLavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.lavenderRowCloth()
        c.position = SCNVector3(p.x + 1.5499999999999998, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLavBase(on root: SCNNode) {
        if root.childNode(withName: "htLavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.lavenderRowBase()
        b.position = SCNVector3(p.x + 1.5499999999999998, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLavShadow(on root: SCNNode) {
        if root.childNode(withName: "htLavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLavShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.lavenderRowShadow()
        sh.position = SCNVector3(p.x + 1.5499999999999998, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLavenderRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
