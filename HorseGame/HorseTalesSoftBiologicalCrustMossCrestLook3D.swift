import SceneKit
import UIKit

/// Soft HT SoftBiologicalCrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBiologicalCrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOieBlooms(on: root)
        addOieStems(on: root)
        addOieLeaves(on: root)
        addOieBees(on: root)
        addOieDew(on: root)
        addOieGrass(on: root)
        addOieButterfly(on: root)
        addOieStone(on: root)
        addOieSoil(on: root)
        addOieCloth(on: root)
        addOieBase(on: root)
        addOieShadow(on: root)
        polishSoftBiologicalCrustMossCrestMaterials(on: root)
    }

    private static func addOieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBiologicalCrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOieStems(on root: SCNNode) {
        if root.childNode(withName: "htOieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBiologicalCrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBiologicalCrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOieBees(on root: SCNNode) {
        if root.childNode(withName: "htOieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBiologicalCrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOieDew(on root: SCNNode) {
        if root.childNode(withName: "htOieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBiologicalCrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOieGrass(on root: SCNNode) {
        if root.childNode(withName: "htOieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBiologicalCrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBiologicalCrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOieStone(on root: SCNNode) {
        if root.childNode(withName: "htOieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBiologicalCrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOieSoil(on root: SCNNode) {
        if root.childNode(withName: "htOieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBiologicalCrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOieCloth(on root: SCNNode) {
        if root.childNode(withName: "htOieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBiologicalCrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOieBase(on root: SCNNode) {
        if root.childNode(withName: "htOieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBiologicalCrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOieShadow(on root: SCNNode) {
        if root.childNode(withName: "htOieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOieShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBiologicalCrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBiologicalCrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
