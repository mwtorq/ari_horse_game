import SceneKit
import UIKit

/// Soft HT SoftCherryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKABlooms(on: root)
        addAKAStems(on: root)
        addAKALeaves(on: root)
        addAKABees(on: root)
        addAKADew(on: root)
        addAKAGrass(on: root)
        addAKAButterfly(on: root)
        addAKAStone(on: root)
        addAKASoil(on: root)
        addAKACloth(on: root)
        addAKABase(on: root)
        addAKAShadow(on: root)
        polishSoftCherryRowMossCrestMaterials(on: root)
    }

    private static func addAKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKAStems(on root: SCNNode) {
        if root.childNode(withName: "htAKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKABees(on root: SCNNode) {
        if root.childNode(withName: "htAKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKADew(on root: SCNNode) {
        if root.childNode(withName: "htAKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKAStone(on root: SCNNode) {
        if root.childNode(withName: "htAKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKASoil(on root: SCNNode) {
        if root.childNode(withName: "htAKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCherryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKACloth(on root: SCNNode) {
        if root.childNode(withName: "htAKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCherryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKABase(on root: SCNNode) {
        if root.childNode(withName: "htAKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCherryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCherryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
