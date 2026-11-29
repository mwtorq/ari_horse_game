import SceneKit
import UIKit

/// Soft HT SoftWildBergamot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildBergamotLook3D {

    static func applyAll(on root: SCNNode) {
        addWbmBlooms(on: root)
        addWbmStems(on: root)
        addWbmLeaves(on: root)
        addWbmBees(on: root)
        addWbmDew(on: root)
        addWbmGrass(on: root)
        addWbmButterfly(on: root)
        addWbmStone(on: root)
        addWbmSoil(on: root)
        addWbmCloth(on: root)
        addWbmBase(on: root)
        addWbmShadow(on: root)
        polishSoftWildBergamotMaterials(on: root)
    }

    private static func addWbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildBergamotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbmStems(on root: SCNNode) {
        if root.childNode(withName: "htWbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildBergamotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildBergamotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbmBees(on root: SCNNode) {
        if root.childNode(withName: "htWbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildBergamotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbmDew(on root: SCNNode) {
        if root.childNode(withName: "htWbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildBergamotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildBergamotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildBergamotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbmStone(on root: SCNNode) {
        if root.childNode(withName: "htWbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildBergamotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildBergamotSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildBergamotCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbmBase(on root: SCNNode) {
        if root.childNode(withName: "htWbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildBergamotBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildBergamotShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildBergamotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
