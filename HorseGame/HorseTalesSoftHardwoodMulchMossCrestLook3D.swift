import SceneKit
import UIKit

/// Soft HT SoftHardwoodMulchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardwoodMulchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOPBlooms(on: root)
        addDOPStems(on: root)
        addDOPLeaves(on: root)
        addDOPBees(on: root)
        addDOPDew(on: root)
        addDOPGrass(on: root)
        addDOPButterfly(on: root)
        addDOPStone(on: root)
        addDOPSoil(on: root)
        addDOPCloth(on: root)
        addDOPBase(on: root)
        addDOPShadow(on: root)
        polishSoftHardwoodMulchMossCrestMaterials(on: root)
    }

    private static func addDOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardwoodMulchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOPStems(on root: SCNNode) {
        if root.childNode(withName: "htDOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardwoodMulchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardwoodMulchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOPBees(on root: SCNNode) {
        if root.childNode(withName: "htDOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardwoodMulchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOPDew(on root: SCNNode) {
        if root.childNode(withName: "htDOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardwoodMulchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardwoodMulchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardwoodMulchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOPStone(on root: SCNNode) {
        if root.childNode(withName: "htDOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardwoodMulchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHardwoodMulchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHardwoodMulchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOPBase(on root: SCNNode) {
        if root.childNode(withName: "htDOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHardwoodMulchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHardwoodMulchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardwoodMulchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
