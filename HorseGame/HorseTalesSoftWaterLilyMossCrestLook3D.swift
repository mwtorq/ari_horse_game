import SceneKit
import UIKit

/// Soft HT SoftWaterLilyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterLilyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJakBlooms(on: root)
        addJakStems(on: root)
        addJakLeaves(on: root)
        addJakBees(on: root)
        addJakDew(on: root)
        addJakGrass(on: root)
        addJakButterfly(on: root)
        addJakStone(on: root)
        addJakSoil(on: root)
        addJakCloth(on: root)
        addJakBase(on: root)
        addJakShadow(on: root)
        polishSoftWaterLilyMossCrestMaterials(on: root)
    }

    private static func addJakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterLilyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJakStems(on root: SCNNode) {
        if root.childNode(withName: "htJakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterLilyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterLilyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJakBees(on root: SCNNode) {
        if root.childNode(withName: "htJakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterLilyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJakDew(on root: SCNNode) {
        if root.childNode(withName: "htJakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterLilyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJakGrass(on root: SCNNode) {
        if root.childNode(withName: "htJakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterLilyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterLilyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJakStone(on root: SCNNode) {
        if root.childNode(withName: "htJakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterLilyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJakSoil(on root: SCNNode) {
        if root.childNode(withName: "htJakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterLilyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJakCloth(on root: SCNNode) {
        if root.childNode(withName: "htJakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterLilyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJakBase(on root: SCNNode) {
        if root.childNode(withName: "htJakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterLilyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJakShadow(on root: SCNNode) {
        if root.childNode(withName: "htJakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJakShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWaterLilyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterLilyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
