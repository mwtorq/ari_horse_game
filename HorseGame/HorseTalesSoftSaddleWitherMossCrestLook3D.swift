import SceneKit
import UIKit

/// Soft HT SoftSaddleWitherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleWitherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQDBlooms(on: root)
        addHQDStems(on: root)
        addHQDLeaves(on: root)
        addHQDBees(on: root)
        addHQDDew(on: root)
        addHQDGrass(on: root)
        addHQDButterfly(on: root)
        addHQDStone(on: root)
        addHQDSoil(on: root)
        addHQDCloth(on: root)
        addHQDBase(on: root)
        addHQDShadow(on: root)
        polishSoftSaddleWitherMossCrestMaterials(on: root)
    }

    private static func addHQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleWitherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQDStems(on root: SCNNode) {
        if root.childNode(withName: "htHQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleWitherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleWitherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQDBees(on root: SCNNode) {
        if root.childNode(withName: "htHQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleWitherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQDDew(on root: SCNNode) {
        if root.childNode(withName: "htHQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleWitherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleWitherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleWitherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQDStone(on root: SCNNode) {
        if root.childNode(withName: "htHQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleWitherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleWitherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleWitherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQDBase(on root: SCNNode) {
        if root.childNode(withName: "htHQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleWitherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddleWitherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleWitherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
