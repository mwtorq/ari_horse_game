import SceneKit
import UIKit

/// Soft HT SoftSealBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJUBlooms(on: root)
        addJJUStems(on: root)
        addJJULeaves(on: root)
        addJJUBees(on: root)
        addJJUDew(on: root)
        addJJUGrass(on: root)
        addJJUButterfly(on: root)
        addJJUStone(on: root)
        addJJUSoil(on: root)
        addJJUCloth(on: root)
        addJJUBase(on: root)
        addJJUShadow(on: root)
        polishSoftSealBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJUStems(on root: SCNNode) {
        if root.childNode(withName: "htJJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJUBees(on root: SCNNode) {
        if root.childNode(withName: "htJJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJUDew(on root: SCNNode) {
        if root.childNode(withName: "htJJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJUStone(on root: SCNNode) {
        if root.childNode(withName: "htJJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJUBase(on root: SCNNode) {
        if root.childNode(withName: "htJJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
