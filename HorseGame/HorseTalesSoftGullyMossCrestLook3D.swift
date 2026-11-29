import SceneKit
import UIKit

/// Soft HT SoftGullyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGullyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAkwBlooms(on: root)
        addAkwStems(on: root)
        addAkwLeaves(on: root)
        addAkwBees(on: root)
        addAkwDew(on: root)
        addAkwGrass(on: root)
        addAkwButterfly(on: root)
        addAkwStone(on: root)
        addAkwSoil(on: root)
        addAkwCloth(on: root)
        addAkwBase(on: root)
        addAkwShadow(on: root)
        polishSoftGullyMossCrestMaterials(on: root)
    }

    private static func addAkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGullyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkwStems(on root: SCNNode) {
        if root.childNode(withName: "htAkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGullyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGullyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAkwBees(on root: SCNNode) {
        if root.childNode(withName: "htAkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGullyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkwDew(on root: SCNNode) {
        if root.childNode(withName: "htAkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGullyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGullyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGullyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkwStone(on root: SCNNode) {
        if root.childNode(withName: "htAkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGullyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkwBase(on root: SCNNode) {
        if root.childNode(withName: "htAkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGullyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
