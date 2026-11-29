import SceneKit
import UIKit

/// Soft HT SoftCoreTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYDBlooms(on: root)
        addJYDStems(on: root)
        addJYDLeaves(on: root)
        addJYDBees(on: root)
        addJYDDew(on: root)
        addJYDGrass(on: root)
        addJYDButterfly(on: root)
        addJYDStone(on: root)
        addJYDSoil(on: root)
        addJYDCloth(on: root)
        addJYDBase(on: root)
        addJYDShadow(on: root)
        polishSoftCoreTubeMossCrestMaterials(on: root)
    }

    private static func addJYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYDStems(on root: SCNNode) {
        if root.childNode(withName: "htJYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYDBees(on root: SCNNode) {
        if root.childNode(withName: "htJYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYDDew(on root: SCNNode) {
        if root.childNode(withName: "htJYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYDStone(on root: SCNNode) {
        if root.childNode(withName: "htJYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYDBase(on root: SCNNode) {
        if root.childNode(withName: "htJYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
