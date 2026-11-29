import SceneKit
import UIKit

/// Soft HT SoftThimbleberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThimbleberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKYBlooms(on: root)
        addAKYStems(on: root)
        addAKYLeaves(on: root)
        addAKYBees(on: root)
        addAKYDew(on: root)
        addAKYGrass(on: root)
        addAKYButterfly(on: root)
        addAKYStone(on: root)
        addAKYSoil(on: root)
        addAKYCloth(on: root)
        addAKYBase(on: root)
        addAKYShadow(on: root)
        polishSoftThimbleberryRowMossCrestMaterials(on: root)
    }

    private static func addAKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThimbleberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKYStems(on root: SCNNode) {
        if root.childNode(withName: "htAKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThimbleberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThimbleberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKYBees(on root: SCNNode) {
        if root.childNode(withName: "htAKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThimbleberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKYDew(on root: SCNNode) {
        if root.childNode(withName: "htAKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThimbleberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThimbleberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThimbleberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKYStone(on root: SCNNode) {
        if root.childNode(withName: "htAKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThimbleberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThimbleberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThimbleberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKYBase(on root: SCNNode) {
        if root.childNode(withName: "htAKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThimbleberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThimbleberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThimbleberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
