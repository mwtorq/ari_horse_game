import SceneKit
import UIKit

/// Soft HT SoftShirtFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKVBlooms(on: root)
        addIKVStems(on: root)
        addIKVLeaves(on: root)
        addIKVBees(on: root)
        addIKVDew(on: root)
        addIKVGrass(on: root)
        addIKVButterfly(on: root)
        addIKVStone(on: root)
        addIKVSoil(on: root)
        addIKVCloth(on: root)
        addIKVBase(on: root)
        addIKVShadow(on: root)
        polishSoftShirtFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKVStems(on root: SCNNode) {
        if root.childNode(withName: "htIKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKVBees(on root: SCNNode) {
        if root.childNode(withName: "htIKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKVDew(on root: SCNNode) {
        if root.childNode(withName: "htIKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKVStone(on root: SCNNode) {
        if root.childNode(withName: "htIKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKVBase(on root: SCNNode) {
        if root.childNode(withName: "htIKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShirtFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
