import SceneKit
import UIKit

/// Soft HT SoftSpitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJciBlooms(on: root)
        addJciStems(on: root)
        addJciLeaves(on: root)
        addJciBees(on: root)
        addJciDew(on: root)
        addJciGrass(on: root)
        addJciButterfly(on: root)
        addJciStone(on: root)
        addJciSoil(on: root)
        addJciCloth(on: root)
        addJciBase(on: root)
        addJciShadow(on: root)
        polishSoftSpitMossCrestMaterials(on: root)
    }

    private static func addJciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJciStems(on root: SCNNode) {
        if root.childNode(withName: "htJciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJciBees(on root: SCNNode) {
        if root.childNode(withName: "htJciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJciDew(on root: SCNNode) {
        if root.childNode(withName: "htJciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJciGrass(on root: SCNNode) {
        if root.childNode(withName: "htJciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJciStone(on root: SCNNode) {
        if root.childNode(withName: "htJciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJciSoil(on root: SCNNode) {
        if root.childNode(withName: "htJciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJciCloth(on root: SCNNode) {
        if root.childNode(withName: "htJciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJciBase(on root: SCNNode) {
        if root.childNode(withName: "htJciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJciShadow(on root: SCNNode) {
        if root.childNode(withName: "htJciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
