import SceneKit
import UIKit

/// Soft HT SoftViceroyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViceroyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCneBlooms(on: root)
        addCneStems(on: root)
        addCneLeaves(on: root)
        addCneBees(on: root)
        addCneDew(on: root)
        addCneGrass(on: root)
        addCneButterfly(on: root)
        addCneStone(on: root)
        addCneSoil(on: root)
        addCneCloth(on: root)
        addCneBase(on: root)
        addCneShadow(on: root)
        polishSoftViceroyMossCrestMaterials(on: root)
    }

    private static func addCneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softViceroyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCneStems(on root: SCNNode) {
        if root.childNode(withName: "htCneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softViceroyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softViceroyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCneBees(on root: SCNNode) {
        if root.childNode(withName: "htCneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softViceroyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCneDew(on root: SCNNode) {
        if root.childNode(withName: "htCneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softViceroyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCneGrass(on root: SCNNode) {
        if root.childNode(withName: "htCneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softViceroyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softViceroyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCneStone(on root: SCNNode) {
        if root.childNode(withName: "htCneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softViceroyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCneSoil(on root: SCNNode) {
        if root.childNode(withName: "htCneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViceroyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCneCloth(on root: SCNNode) {
        if root.childNode(withName: "htCneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViceroyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCneBase(on root: SCNNode) {
        if root.childNode(withName: "htCneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViceroyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCneShadow(on root: SCNNode) {
        if root.childNode(withName: "htCneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCneShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softViceroyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViceroyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
