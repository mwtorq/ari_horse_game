import SceneKit
import UIKit

/// Soft HT SoftIronweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addIrxBlooms(on: root)
        addIrxStems(on: root)
        addIrxLeaves(on: root)
        addIrxBees(on: root)
        addIrxDew(on: root)
        addIrxGrass(on: root)
        addIrxButterfly(on: root)
        addIrxStone(on: root)
        addIrxSoil(on: root)
        addIrxCloth(on: root)
        addIrxBase(on: root)
        addIrxShadow(on: root)
        polishSoftIronweedBloomMaterials(on: root)
    }

    private static func addIrxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIrxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrxStems(on root: SCNNode) {
        if root.childNode(withName: "htIrxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIrxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIrxBees(on root: SCNNode) {
        if root.childNode(withName: "htIrxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrxDew(on root: SCNNode) {
        if root.childNode(withName: "htIrxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIrxGrass(on root: SCNNode) {
        if root.childNode(withName: "htIrxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIrxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIrxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrxStone(on root: SCNNode) {
        if root.childNode(withName: "htIrxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrxSoil(on root: SCNNode) {
        if root.childNode(withName: "htIrxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrxCloth(on root: SCNNode) {
        if root.childNode(withName: "htIrxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrxBase(on root: SCNNode) {
        if root.childNode(withName: "htIrxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrxShadow(on root: SCNNode) {
        if root.childNode(withName: "htIrxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
