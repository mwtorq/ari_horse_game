import SceneKit
import UIKit

/// Soft HT SoftRollCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTEBlooms(on: root)
        addJTEStems(on: root)
        addJTELeaves(on: root)
        addJTEBees(on: root)
        addJTEDew(on: root)
        addJTEGrass(on: root)
        addJTEButterfly(on: root)
        addJTEStone(on: root)
        addJTESoil(on: root)
        addJTECloth(on: root)
        addJTEBase(on: root)
        addJTEShadow(on: root)
        polishSoftRollCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTEStems(on root: SCNNode) {
        if root.childNode(withName: "htJTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTEBees(on root: SCNNode) {
        if root.childNode(withName: "htJTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTEDew(on root: SCNNode) {
        if root.childNode(withName: "htJTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTEStone(on root: SCNNode) {
        if root.childNode(withName: "htJTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTESoil(on root: SCNNode) {
        if root.childNode(withName: "htJTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTECloth(on root: SCNNode) {
        if root.childNode(withName: "htJTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTEBase(on root: SCNNode) {
        if root.childNode(withName: "htJTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRollCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
