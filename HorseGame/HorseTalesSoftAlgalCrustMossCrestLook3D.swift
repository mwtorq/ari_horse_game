import SceneKit
import UIKit

/// Soft HT SoftAlgalCrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlgalCrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQieBlooms(on: root)
        addQieStems(on: root)
        addQieLeaves(on: root)
        addQieBees(on: root)
        addQieDew(on: root)
        addQieGrass(on: root)
        addQieButterfly(on: root)
        addQieStone(on: root)
        addQieSoil(on: root)
        addQieCloth(on: root)
        addQieBase(on: root)
        addQieShadow(on: root)
        polishSoftAlgalCrustMossCrestMaterials(on: root)
    }

    private static func addQieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlgalCrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQieStems(on root: SCNNode) {
        if root.childNode(withName: "htQieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlgalCrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlgalCrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQieBees(on root: SCNNode) {
        if root.childNode(withName: "htQieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlgalCrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQieDew(on root: SCNNode) {
        if root.childNode(withName: "htQieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlgalCrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQieGrass(on root: SCNNode) {
        if root.childNode(withName: "htQieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlgalCrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlgalCrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQieStone(on root: SCNNode) {
        if root.childNode(withName: "htQieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlgalCrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQieSoil(on root: SCNNode) {
        if root.childNode(withName: "htQieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlgalCrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQieCloth(on root: SCNNode) {
        if root.childNode(withName: "htQieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlgalCrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQieBase(on root: SCNNode) {
        if root.childNode(withName: "htQieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlgalCrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQieShadow(on root: SCNNode) {
        if root.childNode(withName: "htQieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQieShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlgalCrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlgalCrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
