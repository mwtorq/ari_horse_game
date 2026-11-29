import SceneKit
import UIKit

/// Soft HT SoftSparklerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparklerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMneBlooms(on: root)
        addMneStems(on: root)
        addMneLeaves(on: root)
        addMneBees(on: root)
        addMneDew(on: root)
        addMneGrass(on: root)
        addMneButterfly(on: root)
        addMneStone(on: root)
        addMneSoil(on: root)
        addMneCloth(on: root)
        addMneBase(on: root)
        addMneShadow(on: root)
        polishSoftSparklerMossCrestMaterials(on: root)
    }

    private static func addMneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparklerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMneStems(on root: SCNNode) {
        if root.childNode(withName: "htMneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparklerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparklerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMneBees(on root: SCNNode) {
        if root.childNode(withName: "htMneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparklerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMneDew(on root: SCNNode) {
        if root.childNode(withName: "htMneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparklerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMneGrass(on root: SCNNode) {
        if root.childNode(withName: "htMneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparklerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparklerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMneStone(on root: SCNNode) {
        if root.childNode(withName: "htMneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparklerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMneSoil(on root: SCNNode) {
        if root.childNode(withName: "htMneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparklerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMneCloth(on root: SCNNode) {
        if root.childNode(withName: "htMneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparklerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMneBase(on root: SCNNode) {
        if root.childNode(withName: "htMneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparklerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMneShadow(on root: SCNNode) {
        if root.childNode(withName: "htMneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMneShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparklerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparklerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
