import SceneKit
import UIKit

/// Soft HT SoftInkCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLUBlooms(on: root)
        addJLUStems(on: root)
        addJLULeaves(on: root)
        addJLUBees(on: root)
        addJLUDew(on: root)
        addJLUGrass(on: root)
        addJLUButterfly(on: root)
        addJLUStone(on: root)
        addJLUSoil(on: root)
        addJLUCloth(on: root)
        addJLUBase(on: root)
        addJLUShadow(on: root)
        polishSoftInkCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLUStems(on root: SCNNode) {
        if root.childNode(withName: "htJLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLUBees(on root: SCNNode) {
        if root.childNode(withName: "htJLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLUDew(on root: SCNNode) {
        if root.childNode(withName: "htJLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLUStone(on root: SCNNode) {
        if root.childNode(withName: "htJLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLUBase(on root: SCNNode) {
        if root.childNode(withName: "htJLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInkCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
