import SceneKit
import UIKit

/// Soft HT SoftSealCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKOBlooms(on: root)
        addJKOStems(on: root)
        addJKOLeaves(on: root)
        addJKOBees(on: root)
        addJKODew(on: root)
        addJKOGrass(on: root)
        addJKOButterfly(on: root)
        addJKOStone(on: root)
        addJKOSoil(on: root)
        addJKOCloth(on: root)
        addJKOBase(on: root)
        addJKOShadow(on: root)
        polishSoftSealCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKOStems(on root: SCNNode) {
        if root.childNode(withName: "htJKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKOBees(on root: SCNNode) {
        if root.childNode(withName: "htJKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKODew(on root: SCNNode) {
        if root.childNode(withName: "htJKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKOStone(on root: SCNNode) {
        if root.childNode(withName: "htJKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKOBase(on root: SCNNode) {
        if root.childNode(withName: "htJKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
