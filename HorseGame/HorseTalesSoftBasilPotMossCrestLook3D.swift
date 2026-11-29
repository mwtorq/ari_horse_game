import SceneKit
import UIKit

/// Soft HT SoftBasilPotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasilPotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRelBlooms(on: root)
        addRelStems(on: root)
        addRelLeaves(on: root)
        addRelBees(on: root)
        addRelDew(on: root)
        addRelGrass(on: root)
        addRelButterfly(on: root)
        addRelStone(on: root)
        addRelSoil(on: root)
        addRelCloth(on: root)
        addRelBase(on: root)
        addRelShadow(on: root)
        polishSoftBasilPotMossCrestMaterials(on: root)
    }

    private static func addRelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasilPotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRelStems(on root: SCNNode) {
        if root.childNode(withName: "htRelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasilPotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasilPotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRelBees(on root: SCNNode) {
        if root.childNode(withName: "htRelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasilPotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRelDew(on root: SCNNode) {
        if root.childNode(withName: "htRelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasilPotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRelGrass(on root: SCNNode) {
        if root.childNode(withName: "htRelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasilPotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasilPotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRelStone(on root: SCNNode) {
        if root.childNode(withName: "htRelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasilPotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRelSoil(on root: SCNNode) {
        if root.childNode(withName: "htRelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilPotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRelCloth(on root: SCNNode) {
        if root.childNode(withName: "htRelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilPotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRelBase(on root: SCNNode) {
        if root.childNode(withName: "htRelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilPotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRelShadow(on root: SCNNode) {
        if root.childNode(withName: "htRelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRelShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBasilPotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasilPotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
