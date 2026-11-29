import SceneKit
import UIKit

/// Soft HT SoftInsoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInsoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNifBlooms(on: root)
        addNifStems(on: root)
        addNifLeaves(on: root)
        addNifBees(on: root)
        addNifDew(on: root)
        addNifGrass(on: root)
        addNifButterfly(on: root)
        addNifStone(on: root)
        addNifSoil(on: root)
        addNifCloth(on: root)
        addNifBase(on: root)
        addNifShadow(on: root)
        polishSoftInsoleMossCrestMaterials(on: root)
    }

    private static func addNifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softInsoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNifStems(on root: SCNNode) {
        if root.childNode(withName: "htNifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softInsoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softInsoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNifBees(on root: SCNNode) {
        if root.childNode(withName: "htNifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softInsoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNifDew(on root: SCNNode) {
        if root.childNode(withName: "htNifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softInsoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNifGrass(on root: SCNNode) {
        if root.childNode(withName: "htNifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softInsoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softInsoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNifStone(on root: SCNNode) {
        if root.childNode(withName: "htNifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softInsoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNifSoil(on root: SCNNode) {
        if root.childNode(withName: "htNifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInsoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNifCloth(on root: SCNNode) {
        if root.childNode(withName: "htNifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInsoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNifBase(on root: SCNNode) {
        if root.childNode(withName: "htNifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInsoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNifShadow(on root: SCNNode) {
        if root.childNode(withName: "htNifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNifShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softInsoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInsoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
