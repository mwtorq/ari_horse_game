import SceneKit
import UIKit

/// Soft HT SoftFireBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBDBlooms(on: root)
        addEBDStems(on: root)
        addEBDLeaves(on: root)
        addEBDBees(on: root)
        addEBDDew(on: root)
        addEBDGrass(on: root)
        addEBDButterfly(on: root)
        addEBDStone(on: root)
        addEBDSoil(on: root)
        addEBDCloth(on: root)
        addEBDBase(on: root)
        addEBDShadow(on: root)
        polishSoftFireBlanketMossCrestMaterials(on: root)
    }

    private static func addEBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBDStems(on root: SCNNode) {
        if root.childNode(withName: "htEBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBDBees(on root: SCNNode) {
        if root.childNode(withName: "htEBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBDDew(on root: SCNNode) {
        if root.childNode(withName: "htEBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBDStone(on root: SCNNode) {
        if root.childNode(withName: "htEBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFireBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFireBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBDBase(on root: SCNNode) {
        if root.childNode(withName: "htEBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFireBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFireBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
