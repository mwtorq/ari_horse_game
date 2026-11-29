import SceneKit
import UIKit

/// Soft HT SoftFavaPod accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFavaPodLook3D {

    static func applyAll(on root: SCNNode) {
        addFpdBlooms(on: root)
        addFpdStems(on: root)
        addFpdLeaves(on: root)
        addFpdBees(on: root)
        addFpdDew(on: root)
        addFpdGrass(on: root)
        addFpdButterfly(on: root)
        addFpdStone(on: root)
        addFpdSoil(on: root)
        addFpdCloth(on: root)
        addFpdBase(on: root)
        addFpdShadow(on: root)
        polishSoftFavaPodMaterials(on: root)
    }

    private static func addFpdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFpdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFavaPodBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFpdStems(on root: SCNNode) {
        if root.childNode(withName: "htFpdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFavaPodStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFpdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFpdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFavaPodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFpdBees(on root: SCNNode) {
        if root.childNode(withName: "htFpdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFavaPodBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFpdDew(on root: SCNNode) {
        if root.childNode(withName: "htFpdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFavaPodDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFpdGrass(on root: SCNNode) {
        if root.childNode(withName: "htFpdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFavaPodGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFpdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFpdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFavaPodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFpdStone(on root: SCNNode) {
        if root.childNode(withName: "htFpdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFavaPodStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFpdSoil(on root: SCNNode) {
        if root.childNode(withName: "htFpdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaPodSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFpdCloth(on root: SCNNode) {
        if root.childNode(withName: "htFpdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaPodCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFpdBase(on root: SCNNode) {
        if root.childNode(withName: "htFpdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaPodBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFpdShadow(on root: SCNNode) {
        if root.childNode(withName: "htFpdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFpdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaPodShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFavaPodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
