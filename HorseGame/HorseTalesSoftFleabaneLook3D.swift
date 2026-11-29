import SceneKit
import UIKit

/// Soft HT SoftFleabane accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleabaneLook3D {

    static func applyAll(on root: SCNNode) {
        addFlbBlooms(on: root)
        addFlbStems(on: root)
        addFlbLeaves(on: root)
        addFlbBees(on: root)
        addFlbDew(on: root)
        addFlbGrass(on: root)
        addFlbButterfly(on: root)
        addFlbStone(on: root)
        addFlbSoil(on: root)
        addFlbCloth(on: root)
        addFlbBase(on: root)
        addFlbShadow(on: root)
        polishSoftFleabaneMaterials(on: root)
    }

    private static func addFlbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFlbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleabaneBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlbStems(on root: SCNNode) {
        if root.childNode(withName: "htFlbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleabaneStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFlbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleabaneLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFlbBees(on root: SCNNode) {
        if root.childNode(withName: "htFlbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleabaneBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlbDew(on root: SCNNode) {
        if root.childNode(withName: "htFlbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleabaneDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFlbGrass(on root: SCNNode) {
        if root.childNode(withName: "htFlbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleabaneGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFlbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFlbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleabaneButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFlbStone(on root: SCNNode) {
        if root.childNode(withName: "htFlbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleabaneStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFlbSoil(on root: SCNNode) {
        if root.childNode(withName: "htFlbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFleabaneSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlbCloth(on root: SCNNode) {
        if root.childNode(withName: "htFlbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFleabaneCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlbBase(on root: SCNNode) {
        if root.childNode(withName: "htFlbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFleabaneBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFlbShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFleabaneShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleabaneMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
