import SceneKit
import UIKit

/// Soft HT SoftQuackgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuackgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQkgBlooms(on: root)
        addQkgStems(on: root)
        addQkgLeaves(on: root)
        addQkgBees(on: root)
        addQkgDew(on: root)
        addQkgGrass(on: root)
        addQkgButterfly(on: root)
        addQkgStone(on: root)
        addQkgSoil(on: root)
        addQkgCloth(on: root)
        addQkgBase(on: root)
        addQkgShadow(on: root)
        polishSoftQuackgrassCrestMaterials(on: root)
    }

    private static func addQkgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQkgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuackgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkgStems(on root: SCNNode) {
        if root.childNode(withName: "htQkgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuackgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQkgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuackgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQkgBees(on root: SCNNode) {
        if root.childNode(withName: "htQkgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuackgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkgDew(on root: SCNNode) {
        if root.childNode(withName: "htQkgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuackgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQkgGrass(on root: SCNNode) {
        if root.childNode(withName: "htQkgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuackgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQkgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQkgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuackgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkgStone(on root: SCNNode) {
        if root.childNode(withName: "htQkgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuackgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkgSoil(on root: SCNNode) {
        if root.childNode(withName: "htQkgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuackgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkgCloth(on root: SCNNode) {
        if root.childNode(withName: "htQkgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuackgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkgBase(on root: SCNNode) {
        if root.childNode(withName: "htQkgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuackgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkgShadow(on root: SCNNode) {
        if root.childNode(withName: "htQkgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkgShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softQuackgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuackgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
