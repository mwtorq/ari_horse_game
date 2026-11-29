import SceneKit
import UIKit

/// Soft HT SoftLaurelCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEKBlooms(on: root)
        addJEKStems(on: root)
        addJEKLeaves(on: root)
        addJEKBees(on: root)
        addJEKDew(on: root)
        addJEKGrass(on: root)
        addJEKButterfly(on: root)
        addJEKStone(on: root)
        addJEKSoil(on: root)
        addJEKCloth(on: root)
        addJEKBase(on: root)
        addJEKShadow(on: root)
        polishSoftLaurelCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEKStems(on root: SCNNode) {
        if root.childNode(withName: "htJEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEKBees(on root: SCNNode) {
        if root.childNode(withName: "htJEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEKDew(on root: SCNNode) {
        if root.childNode(withName: "htJEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEKStone(on root: SCNNode) {
        if root.childNode(withName: "htJEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEKBase(on root: SCNNode) {
        if root.childNode(withName: "htJEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLaurelCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
