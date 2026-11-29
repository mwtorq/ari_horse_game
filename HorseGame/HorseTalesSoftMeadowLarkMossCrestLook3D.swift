import SceneKit
import UIKit

/// Soft HT SoftMeadowLarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowLarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCtaBlooms(on: root)
        addCtaStems(on: root)
        addCtaLeaves(on: root)
        addCtaBees(on: root)
        addCtaDew(on: root)
        addCtaGrass(on: root)
        addCtaButterfly(on: root)
        addCtaStone(on: root)
        addCtaSoil(on: root)
        addCtaCloth(on: root)
        addCtaBase(on: root)
        addCtaShadow(on: root)
        polishSoftMeadowLarkMossCrestMaterials(on: root)
    }

    private static func addCtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowLarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtaStems(on root: SCNNode) {
        if root.childNode(withName: "htCtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowLarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowLarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtaBees(on root: SCNNode) {
        if root.childNode(withName: "htCtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowLarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtaDew(on root: SCNNode) {
        if root.childNode(withName: "htCtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowLarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowLarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowLarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtaStone(on root: SCNNode) {
        if root.childNode(withName: "htCtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowLarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowLarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowLarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtaBase(on root: SCNNode) {
        if root.childNode(withName: "htCtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowLarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowLarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowLarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
