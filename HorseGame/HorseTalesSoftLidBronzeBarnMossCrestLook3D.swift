import SceneKit
import UIKit

/// Soft HT SoftLidBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZUBlooms(on: root)
        addJZUStems(on: root)
        addJZULeaves(on: root)
        addJZUBees(on: root)
        addJZUDew(on: root)
        addJZUGrass(on: root)
        addJZUButterfly(on: root)
        addJZUStone(on: root)
        addJZUSoil(on: root)
        addJZUCloth(on: root)
        addJZUBase(on: root)
        addJZUShadow(on: root)
        polishSoftLidBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZUStems(on root: SCNNode) {
        if root.childNode(withName: "htJZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZUBees(on root: SCNNode) {
        if root.childNode(withName: "htJZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZUDew(on root: SCNNode) {
        if root.childNode(withName: "htJZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZUStone(on root: SCNNode) {
        if root.childNode(withName: "htJZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZUBase(on root: SCNNode) {
        if root.childNode(withName: "htJZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLidBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
