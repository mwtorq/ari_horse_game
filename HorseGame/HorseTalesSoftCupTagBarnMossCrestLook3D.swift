import SceneKit
import UIKit

/// Soft HT SoftCupTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCUBlooms(on: root)
        addJCUStems(on: root)
        addJCULeaves(on: root)
        addJCUBees(on: root)
        addJCUDew(on: root)
        addJCUGrass(on: root)
        addJCUButterfly(on: root)
        addJCUStone(on: root)
        addJCUSoil(on: root)
        addJCUCloth(on: root)
        addJCUBase(on: root)
        addJCUShadow(on: root)
        polishSoftCupTagBarnMossCrestMaterials(on: root)
    }

    private static func addJCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCUStems(on root: SCNNode) {
        if root.childNode(withName: "htJCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCUBees(on root: SCNNode) {
        if root.childNode(withName: "htJCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCUDew(on root: SCNNode) {
        if root.childNode(withName: "htJCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCUStone(on root: SCNNode) {
        if root.childNode(withName: "htJCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCUBase(on root: SCNNode) {
        if root.childNode(withName: "htJCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
