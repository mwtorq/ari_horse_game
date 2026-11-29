import SceneKit
import UIKit

/// Soft HT SoftMedalSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQRBlooms(on: root)
        addIQRStems(on: root)
        addIQRLeaves(on: root)
        addIQRBees(on: root)
        addIQRDew(on: root)
        addIQRGrass(on: root)
        addIQRButterfly(on: root)
        addIQRStone(on: root)
        addIQRSoil(on: root)
        addIQRCloth(on: root)
        addIQRBase(on: root)
        addIQRShadow(on: root)
        polishSoftMedalSignBarnMossCrestMaterials(on: root)
    }

    private static func addIQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQRStems(on root: SCNNode) {
        if root.childNode(withName: "htIQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQRBees(on root: SCNNode) {
        if root.childNode(withName: "htIQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQRDew(on root: SCNNode) {
        if root.childNode(withName: "htIQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQRStone(on root: SCNNode) {
        if root.childNode(withName: "htIQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQRBase(on root: SCNNode) {
        if root.childNode(withName: "htIQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMedalSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
