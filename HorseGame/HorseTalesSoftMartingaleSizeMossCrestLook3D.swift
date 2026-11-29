import SceneKit
import UIKit

/// Soft HT SoftMartingaleSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYDBlooms(on: root)
        addHYDStems(on: root)
        addHYDLeaves(on: root)
        addHYDBees(on: root)
        addHYDDew(on: root)
        addHYDGrass(on: root)
        addHYDButterfly(on: root)
        addHYDStone(on: root)
        addHYDSoil(on: root)
        addHYDCloth(on: root)
        addHYDBase(on: root)
        addHYDShadow(on: root)
        polishSoftMartingaleSizeMossCrestMaterials(on: root)
    }

    private static func addHYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYDStems(on root: SCNNode) {
        if root.childNode(withName: "htHYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYDBees(on root: SCNNode) {
        if root.childNode(withName: "htHYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYDDew(on root: SCNNode) {
        if root.childNode(withName: "htHYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYDStone(on root: SCNNode) {
        if root.childNode(withName: "htHYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYDBase(on root: SCNNode) {
        if root.childNode(withName: "htHYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
