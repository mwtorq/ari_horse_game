import SceneKit
import UIKit

/// Soft HT SoftCropTipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropTipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBABlooms(on: root)
        addIBAStems(on: root)
        addIBALeaves(on: root)
        addIBABees(on: root)
        addIBADew(on: root)
        addIBAGrass(on: root)
        addIBAButterfly(on: root)
        addIBAStone(on: root)
        addIBASoil(on: root)
        addIBACloth(on: root)
        addIBABase(on: root)
        addIBAShadow(on: root)
        polishSoftCropTipBarnMossCrestMaterials(on: root)
    }

    private static func addIBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropTipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBAStems(on root: SCNNode) {
        if root.childNode(withName: "htIBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropTipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropTipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBABees(on root: SCNNode) {
        if root.childNode(withName: "htIBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropTipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBADew(on root: SCNNode) {
        if root.childNode(withName: "htIBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropTipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropTipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropTipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBAStone(on root: SCNNode) {
        if root.childNode(withName: "htIBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropTipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBASoil(on root: SCNNode) {
        if root.childNode(withName: "htIBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropTipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBACloth(on root: SCNNode) {
        if root.childNode(withName: "htIBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropTipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBABase(on root: SCNNode) {
        if root.childNode(withName: "htIBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropTipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropTipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropTipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
