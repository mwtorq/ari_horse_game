import SceneKit
import UIKit

/// Soft HT SoftLichenCrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLichenCrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRieBlooms(on: root)
        addRieStems(on: root)
        addRieLeaves(on: root)
        addRieBees(on: root)
        addRieDew(on: root)
        addRieGrass(on: root)
        addRieButterfly(on: root)
        addRieStone(on: root)
        addRieSoil(on: root)
        addRieCloth(on: root)
        addRieBase(on: root)
        addRieShadow(on: root)
        polishSoftLichenCrustMossCrestMaterials(on: root)
    }

    private static func addRieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLichenCrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRieStems(on root: SCNNode) {
        if root.childNode(withName: "htRieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLichenCrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLichenCrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRieBees(on root: SCNNode) {
        if root.childNode(withName: "htRieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLichenCrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRieDew(on root: SCNNode) {
        if root.childNode(withName: "htRieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLichenCrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRieGrass(on root: SCNNode) {
        if root.childNode(withName: "htRieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLichenCrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLichenCrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRieStone(on root: SCNNode) {
        if root.childNode(withName: "htRieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLichenCrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRieSoil(on root: SCNNode) {
        if root.childNode(withName: "htRieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLichenCrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRieCloth(on root: SCNNode) {
        if root.childNode(withName: "htRieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLichenCrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRieBase(on root: SCNNode) {
        if root.childNode(withName: "htRieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLichenCrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRieShadow(on root: SCNNode) {
        if root.childNode(withName: "htRieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRieShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLichenCrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLichenCrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
