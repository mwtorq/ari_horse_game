import SceneKit
import UIKit

/// Soft HT SoftSulphurWingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSulphurWingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUneBlooms(on: root)
        addUneStems(on: root)
        addUneLeaves(on: root)
        addUneBees(on: root)
        addUneDew(on: root)
        addUneGrass(on: root)
        addUneButterfly(on: root)
        addUneStone(on: root)
        addUneSoil(on: root)
        addUneCloth(on: root)
        addUneBase(on: root)
        addUneShadow(on: root)
        polishSoftSulphurWingMossCrestMaterials(on: root)
    }

    private static func addUneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSulphurWingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUneStems(on root: SCNNode) {
        if root.childNode(withName: "htUneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSulphurWingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSulphurWingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUneBees(on root: SCNNode) {
        if root.childNode(withName: "htUneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSulphurWingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUneDew(on root: SCNNode) {
        if root.childNode(withName: "htUneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSulphurWingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUneGrass(on root: SCNNode) {
        if root.childNode(withName: "htUneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSulphurWingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSulphurWingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUneStone(on root: SCNNode) {
        if root.childNode(withName: "htUneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSulphurWingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUneSoil(on root: SCNNode) {
        if root.childNode(withName: "htUneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSulphurWingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUneCloth(on root: SCNNode) {
        if root.childNode(withName: "htUneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSulphurWingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUneBase(on root: SCNNode) {
        if root.childNode(withName: "htUneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSulphurWingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUneShadow(on root: SCNNode) {
        if root.childNode(withName: "htUneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUneShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSulphurWingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSulphurWingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
