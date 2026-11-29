import SceneKit
import UIKit

/// Soft HT SoftCauliflowerMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCauliflowerMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCafBlooms(on: root)
        addCafStems(on: root)
        addCafLeaves(on: root)
        addCafBees(on: root)
        addCafDew(on: root)
        addCafGrass(on: root)
        addCafButterfly(on: root)
        addCafStone(on: root)
        addCafSoil(on: root)
        addCafCloth(on: root)
        addCafBase(on: root)
        addCafShadow(on: root)
        polishSoftCauliflowerMushroomCrestMaterials(on: root)
    }

    private static func addCafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCauliflowerMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCafStems(on root: SCNNode) {
        if root.childNode(withName: "htCafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCauliflowerMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCauliflowerMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCafBees(on root: SCNNode) {
        if root.childNode(withName: "htCafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCauliflowerMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCafDew(on root: SCNNode) {
        if root.childNode(withName: "htCafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCauliflowerMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCafGrass(on root: SCNNode) {
        if root.childNode(withName: "htCafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCauliflowerMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCauliflowerMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCafStone(on root: SCNNode) {
        if root.childNode(withName: "htCafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCauliflowerMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCafSoil(on root: SCNNode) {
        if root.childNode(withName: "htCafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCafCloth(on root: SCNNode) {
        if root.childNode(withName: "htCafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCafBase(on root: SCNNode) {
        if root.childNode(withName: "htCafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCafShadow(on root: SCNNode) {
        if root.childNode(withName: "htCafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCafShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCauliflowerMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
