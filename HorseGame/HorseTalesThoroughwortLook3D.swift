import SceneKit
import UIKit

/// Soft HT Thoroughwort accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesThoroughwortLook3D {

    static func applyAll(on root: SCNNode) {
        addThwBlooms(on: root)
        addThwStems(on: root)
        addThwLeaves(on: root)
        addThwBees(on: root)
        addThwDew(on: root)
        addThwGrass(on: root)
        addThwButterfly(on: root)
        addThwStone(on: root)
        addThwSoil(on: root)
        addThwCloth(on: root)
        addThwBase(on: root)
        addThwShadow(on: root)
        polishThoroughwortMaterials(on: root)
    }

    private static func addThwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.thoroughwortBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.22, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThwStems(on root: SCNNode) {
        if root.childNode(withName: "htThwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.thoroughwortStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.11, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.thoroughwortLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.25, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThwBees(on root: SCNNode) {
        if root.childNode(withName: "htThwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.thoroughwortBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.32, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThwDew(on root: SCNNode) {
        if root.childNode(withName: "htThwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.thoroughwortDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.12, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThwGrass(on root: SCNNode) {
        if root.childNode(withName: "htThwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.thoroughwortGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.24, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.thoroughwortButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.38, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThwStone(on root: SCNNode) {
        if root.childNode(withName: "htThwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.thoroughwortStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThwSoil(on root: SCNNode) {
        if root.childNode(withName: "htThwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.thoroughwortSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addThwCloth(on root: SCNNode) {
        if root.childNode(withName: "htThwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.thoroughwortCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addThwBase(on root: SCNNode) {
        if root.childNode(withName: "htThwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.thoroughwortBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addThwShadow(on root: SCNNode) {
        if root.childNode(withName: "htThwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.thoroughwortShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishThoroughwortMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
