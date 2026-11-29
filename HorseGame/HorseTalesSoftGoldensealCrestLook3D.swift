import SceneKit
import UIKit

/// Soft HT SoftGoldensealCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldensealCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGleBlooms(on: root)
        addGleStems(on: root)
        addGleLeaves(on: root)
        addGleBees(on: root)
        addGleDew(on: root)
        addGleGrass(on: root)
        addGleButterfly(on: root)
        addGleStone(on: root)
        addGleSoil(on: root)
        addGleCloth(on: root)
        addGleBase(on: root)
        addGleShadow(on: root)
        polishSoftGoldensealCrestMaterials(on: root)
    }

    private static func addGleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldensealCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGleStems(on root: SCNNode) {
        if root.childNode(withName: "htGleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldensealCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldensealCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGleBees(on root: SCNNode) {
        if root.childNode(withName: "htGleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldensealCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGleDew(on root: SCNNode) {
        if root.childNode(withName: "htGleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldensealCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGleGrass(on root: SCNNode) {
        if root.childNode(withName: "htGleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldensealCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldensealCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGleStone(on root: SCNNode) {
        if root.childNode(withName: "htGleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldensealCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGleSoil(on root: SCNNode) {
        if root.childNode(withName: "htGleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoldensealCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGleCloth(on root: SCNNode) {
        if root.childNode(withName: "htGleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoldensealCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGleBase(on root: SCNNode) {
        if root.childNode(withName: "htGleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoldensealCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGleShadow(on root: SCNNode) {
        if root.childNode(withName: "htGleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGleShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGoldensealCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldensealCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
