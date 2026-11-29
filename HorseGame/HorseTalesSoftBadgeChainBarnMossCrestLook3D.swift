import SceneKit
import UIKit

/// Soft HT SoftBadgeChainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeChainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNEBlooms(on: root)
        addJNEStems(on: root)
        addJNELeaves(on: root)
        addJNEBees(on: root)
        addJNEDew(on: root)
        addJNEGrass(on: root)
        addJNEButterfly(on: root)
        addJNEStone(on: root)
        addJNESoil(on: root)
        addJNECloth(on: root)
        addJNEBase(on: root)
        addJNEShadow(on: root)
        polishSoftBadgeChainBarnMossCrestMaterials(on: root)
    }

    private static func addJNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeChainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNEStems(on root: SCNNode) {
        if root.childNode(withName: "htJNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeChainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeChainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNEBees(on root: SCNNode) {
        if root.childNode(withName: "htJNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeChainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNEDew(on root: SCNNode) {
        if root.childNode(withName: "htJNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeChainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeChainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeChainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNEStone(on root: SCNNode) {
        if root.childNode(withName: "htJNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeChainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNESoil(on root: SCNNode) {
        if root.childNode(withName: "htJNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeChainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNECloth(on root: SCNNode) {
        if root.childNode(withName: "htJNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeChainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNEBase(on root: SCNNode) {
        if root.childNode(withName: "htJNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeChainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeChainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeChainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
