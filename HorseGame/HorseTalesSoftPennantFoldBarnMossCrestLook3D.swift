import SceneKit
import UIKit

/// Soft HT SoftPennantFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVXBlooms(on: root)
        addIVXStems(on: root)
        addIVXLeaves(on: root)
        addIVXBees(on: root)
        addIVXDew(on: root)
        addIVXGrass(on: root)
        addIVXButterfly(on: root)
        addIVXStone(on: root)
        addIVXSoil(on: root)
        addIVXCloth(on: root)
        addIVXBase(on: root)
        addIVXShadow(on: root)
        polishSoftPennantFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVXStems(on root: SCNNode) {
        if root.childNode(withName: "htIVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVXBees(on root: SCNNode) {
        if root.childNode(withName: "htIVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVXDew(on root: SCNNode) {
        if root.childNode(withName: "htIVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVXStone(on root: SCNNode) {
        if root.childNode(withName: "htIVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVXBase(on root: SCNNode) {
        if root.childNode(withName: "htIVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
