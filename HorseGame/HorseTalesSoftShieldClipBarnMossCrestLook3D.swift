import SceneKit
import UIKit

/// Soft HT SoftShieldClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPRBlooms(on: root)
        addJPRStems(on: root)
        addJPRLeaves(on: root)
        addJPRBees(on: root)
        addJPRDew(on: root)
        addJPRGrass(on: root)
        addJPRButterfly(on: root)
        addJPRStone(on: root)
        addJPRSoil(on: root)
        addJPRCloth(on: root)
        addJPRBase(on: root)
        addJPRShadow(on: root)
        polishSoftShieldClipBarnMossCrestMaterials(on: root)
    }

    private static func addJPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPRStems(on root: SCNNode) {
        if root.childNode(withName: "htJPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPRBees(on root: SCNNode) {
        if root.childNode(withName: "htJPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPRDew(on root: SCNNode) {
        if root.childNode(withName: "htJPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPRStone(on root: SCNNode) {
        if root.childNode(withName: "htJPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPRBase(on root: SCNNode) {
        if root.childNode(withName: "htJPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShieldClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
