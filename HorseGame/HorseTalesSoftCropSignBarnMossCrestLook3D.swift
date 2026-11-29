import SceneKit
import UIKit

/// Soft HT SoftCropSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIATBlooms(on: root)
        addIATStems(on: root)
        addIATLeaves(on: root)
        addIATBees(on: root)
        addIATDew(on: root)
        addIATGrass(on: root)
        addIATButterfly(on: root)
        addIATStone(on: root)
        addIATSoil(on: root)
        addIATCloth(on: root)
        addIATBase(on: root)
        addIATShadow(on: root)
        polishSoftCropSignBarnMossCrestMaterials(on: root)
    }

    private static func addIATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIATStems(on root: SCNNode) {
        if root.childNode(withName: "htIATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIATBees(on root: SCNNode) {
        if root.childNode(withName: "htIATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIATDew(on root: SCNNode) {
        if root.childNode(withName: "htIATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIATGrass(on root: SCNNode) {
        if root.childNode(withName: "htIATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIATStone(on root: SCNNode) {
        if root.childNode(withName: "htIATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIATSoil(on root: SCNNode) {
        if root.childNode(withName: "htIATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIATCloth(on root: SCNNode) {
        if root.childNode(withName: "htIATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIATBase(on root: SCNNode) {
        if root.childNode(withName: "htIATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIATShadow(on root: SCNNode) {
        if root.childNode(withName: "htIATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIATShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCropSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
