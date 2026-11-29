import SceneKit
import UIKit

/// Soft HT SoftBootTreeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTreeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFXBlooms(on: root)
        addIFXStems(on: root)
        addIFXLeaves(on: root)
        addIFXBees(on: root)
        addIFXDew(on: root)
        addIFXGrass(on: root)
        addIFXButterfly(on: root)
        addIFXStone(on: root)
        addIFXSoil(on: root)
        addIFXCloth(on: root)
        addIFXBase(on: root)
        addIFXShadow(on: root)
        polishSoftBootTreeBarnMossCrestMaterials(on: root)
    }

    private static func addIFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTreeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFXStems(on root: SCNNode) {
        if root.childNode(withName: "htIFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTreeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTreeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFXBees(on root: SCNNode) {
        if root.childNode(withName: "htIFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTreeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFXDew(on root: SCNNode) {
        if root.childNode(withName: "htIFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTreeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTreeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTreeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFXStone(on root: SCNNode) {
        if root.childNode(withName: "htIFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTreeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootTreeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootTreeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFXBase(on root: SCNNode) {
        if root.childNode(withName: "htIFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootTreeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootTreeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTreeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
