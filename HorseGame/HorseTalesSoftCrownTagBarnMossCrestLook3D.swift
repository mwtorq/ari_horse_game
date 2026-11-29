import SceneKit
import UIKit

/// Soft HT SoftCrownTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGMBlooms(on: root)
        addJGMStems(on: root)
        addJGMLeaves(on: root)
        addJGMBees(on: root)
        addJGMDew(on: root)
        addJGMGrass(on: root)
        addJGMButterfly(on: root)
        addJGMStone(on: root)
        addJGMSoil(on: root)
        addJGMCloth(on: root)
        addJGMBase(on: root)
        addJGMShadow(on: root)
        polishSoftCrownTagBarnMossCrestMaterials(on: root)
    }

    private static func addJGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGMStems(on root: SCNNode) {
        if root.childNode(withName: "htJGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGMBees(on root: SCNNode) {
        if root.childNode(withName: "htJGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGMDew(on root: SCNNode) {
        if root.childNode(withName: "htJGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGMStone(on root: SCNNode) {
        if root.childNode(withName: "htJGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGMBase(on root: SCNNode) {
        if root.childNode(withName: "htJGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCrownTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
