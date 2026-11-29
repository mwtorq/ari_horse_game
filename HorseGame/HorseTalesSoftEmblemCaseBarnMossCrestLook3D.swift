import SceneKit
import UIKit

/// Soft HT SoftEmblemCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUKBlooms(on: root)
        addJUKStems(on: root)
        addJUKLeaves(on: root)
        addJUKBees(on: root)
        addJUKDew(on: root)
        addJUKGrass(on: root)
        addJUKButterfly(on: root)
        addJUKStone(on: root)
        addJUKSoil(on: root)
        addJUKCloth(on: root)
        addJUKBase(on: root)
        addJUKShadow(on: root)
        polishSoftEmblemCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUKStems(on root: SCNNode) {
        if root.childNode(withName: "htJUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUKBees(on root: SCNNode) {
        if root.childNode(withName: "htJUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUKDew(on root: SCNNode) {
        if root.childNode(withName: "htJUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUKStone(on root: SCNNode) {
        if root.childNode(withName: "htJUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUKBase(on root: SCNNode) {
        if root.childNode(withName: "htJUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
