import SceneKit
import UIKit

/// Soft HT SoftFlangeSetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlangeSetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVABlooms(on: root)
        addEVAStems(on: root)
        addEVALeaves(on: root)
        addEVABees(on: root)
        addEVADew(on: root)
        addEVAGrass(on: root)
        addEVAButterfly(on: root)
        addEVAStone(on: root)
        addEVASoil(on: root)
        addEVACloth(on: root)
        addEVABase(on: root)
        addEVAShadow(on: root)
        polishSoftFlangeSetterMossCrestMaterials(on: root)
    }

    private static func addEVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlangeSetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVAStems(on root: SCNNode) {
        if root.childNode(withName: "htEVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlangeSetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlangeSetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVABees(on root: SCNNode) {
        if root.childNode(withName: "htEVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlangeSetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVADew(on root: SCNNode) {
        if root.childNode(withName: "htEVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlangeSetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlangeSetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlangeSetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVAStone(on root: SCNNode) {
        if root.childNode(withName: "htEVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlangeSetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVASoil(on root: SCNNode) {
        if root.childNode(withName: "htEVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlangeSetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVACloth(on root: SCNNode) {
        if root.childNode(withName: "htEVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlangeSetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVABase(on root: SCNNode) {
        if root.childNode(withName: "htEVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlangeSetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlangeSetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlangeSetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
