import SceneKit
import UIKit

/// Soft HT SoftScrollCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJIBlooms(on: root)
        addJJIStems(on: root)
        addJJILeaves(on: root)
        addJJIBees(on: root)
        addJJIDew(on: root)
        addJJIGrass(on: root)
        addJJIButterfly(on: root)
        addJJIStone(on: root)
        addJJISoil(on: root)
        addJJICloth(on: root)
        addJJIBase(on: root)
        addJJIShadow(on: root)
        polishSoftScrollCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJIStems(on root: SCNNode) {
        if root.childNode(withName: "htJJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJIBees(on root: SCNNode) {
        if root.childNode(withName: "htJJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJIDew(on root: SCNNode) {
        if root.childNode(withName: "htJJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJIStone(on root: SCNNode) {
        if root.childNode(withName: "htJJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJISoil(on root: SCNNode) {
        if root.childNode(withName: "htJJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJICloth(on root: SCNNode) {
        if root.childNode(withName: "htJJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJIBase(on root: SCNNode) {
        if root.childNode(withName: "htJJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScrollCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
