import SceneKit
import UIKit

/// Soft HT SoftCupBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCPBlooms(on: root)
        addJCPStems(on: root)
        addJCPLeaves(on: root)
        addJCPBees(on: root)
        addJCPDew(on: root)
        addJCPGrass(on: root)
        addJCPButterfly(on: root)
        addJCPStone(on: root)
        addJCPSoil(on: root)
        addJCPCloth(on: root)
        addJCPBase(on: root)
        addJCPShadow(on: root)
        polishSoftCupBagBarnMossCrestMaterials(on: root)
    }

    private static func addJCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCPStems(on root: SCNNode) {
        if root.childNode(withName: "htJCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCPBees(on root: SCNNode) {
        if root.childNode(withName: "htJCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCPDew(on root: SCNNode) {
        if root.childNode(withName: "htJCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCPStone(on root: SCNNode) {
        if root.childNode(withName: "htJCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCPBase(on root: SCNNode) {
        if root.childNode(withName: "htJCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCupBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
