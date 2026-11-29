import SceneKit
import UIKit

/// Soft HT SoftIsletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIsletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNciBlooms(on: root)
        addNciStems(on: root)
        addNciLeaves(on: root)
        addNciBees(on: root)
        addNciDew(on: root)
        addNciGrass(on: root)
        addNciButterfly(on: root)
        addNciStone(on: root)
        addNciSoil(on: root)
        addNciCloth(on: root)
        addNciBase(on: root)
        addNciShadow(on: root)
        polishSoftIsletMossCrestMaterials(on: root)
    }

    private static func addNciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softIsletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNciStems(on root: SCNNode) {
        if root.childNode(withName: "htNciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softIsletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softIsletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNciBees(on root: SCNNode) {
        if root.childNode(withName: "htNciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softIsletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNciDew(on root: SCNNode) {
        if root.childNode(withName: "htNciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softIsletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNciGrass(on root: SCNNode) {
        if root.childNode(withName: "htNciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softIsletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softIsletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNciStone(on root: SCNNode) {
        if root.childNode(withName: "htNciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softIsletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNciSoil(on root: SCNNode) {
        if root.childNode(withName: "htNciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNciCloth(on root: SCNNode) {
        if root.childNode(withName: "htNciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNciBase(on root: SCNNode) {
        if root.childNode(withName: "htNciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNciShadow(on root: SCNNode) {
        if root.childNode(withName: "htNciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softIsletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIsletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
