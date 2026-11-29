import SceneKit
import UIKit

/// Soft HT SoftServiceberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftServiceberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKIBlooms(on: root)
        addAKIStems(on: root)
        addAKILeaves(on: root)
        addAKIBees(on: root)
        addAKIDew(on: root)
        addAKIGrass(on: root)
        addAKIButterfly(on: root)
        addAKIStone(on: root)
        addAKISoil(on: root)
        addAKICloth(on: root)
        addAKIBase(on: root)
        addAKIShadow(on: root)
        polishSoftServiceberryRowMossCrestMaterials(on: root)
    }

    private static func addAKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softServiceberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKIStems(on root: SCNNode) {
        if root.childNode(withName: "htAKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softServiceberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softServiceberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKIBees(on root: SCNNode) {
        if root.childNode(withName: "htAKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softServiceberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKIDew(on root: SCNNode) {
        if root.childNode(withName: "htAKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softServiceberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softServiceberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softServiceberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKIStone(on root: SCNNode) {
        if root.childNode(withName: "htAKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softServiceberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKISoil(on root: SCNNode) {
        if root.childNode(withName: "htAKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softServiceberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKICloth(on root: SCNNode) {
        if root.childNode(withName: "htAKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softServiceberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKIBase(on root: SCNNode) {
        if root.childNode(withName: "htAKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softServiceberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softServiceberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftServiceberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
