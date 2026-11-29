import SceneKit
import UIKit

/// Soft HT SoftCupCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDEBlooms(on: root)
        addJDEStems(on: root)
        addJDELeaves(on: root)
        addJDEBees(on: root)
        addJDEDew(on: root)
        addJDEGrass(on: root)
        addJDEButterfly(on: root)
        addJDEStone(on: root)
        addJDESoil(on: root)
        addJDECloth(on: root)
        addJDEBase(on: root)
        addJDEShadow(on: root)
        polishSoftCupCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDEStems(on root: SCNNode) {
        if root.childNode(withName: "htJDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDEBees(on root: SCNNode) {
        if root.childNode(withName: "htJDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDEDew(on root: SCNNode) {
        if root.childNode(withName: "htJDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDEStone(on root: SCNNode) {
        if root.childNode(withName: "htJDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDESoil(on root: SCNNode) {
        if root.childNode(withName: "htJDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDECloth(on root: SCNNode) {
        if root.childNode(withName: "htJDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDEBase(on root: SCNNode) {
        if root.childNode(withName: "htJDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
