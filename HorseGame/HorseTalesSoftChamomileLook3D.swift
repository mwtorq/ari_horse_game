import SceneKit
import UIKit

/// Soft HT SoftChamomile accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileLook3D {

    static func applyAll(on root: SCNNode) {
        addChmBlooms(on: root)
        addChmStems(on: root)
        addChmLeaves(on: root)
        addChmBees(on: root)
        addChmDew(on: root)
        addChmGrass(on: root)
        addChmButterfly(on: root)
        addChmStone(on: root)
        addChmSoil(on: root)
        addChmCloth(on: root)
        addChmBase(on: root)
        addChmShadow(on: root)
        polishSoftChamomileMaterials(on: root)
    }

    private static func addChmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChmStems(on root: SCNNode) {
        if root.childNode(withName: "htChmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChmBees(on root: SCNNode) {
        if root.childNode(withName: "htChmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChmDew(on root: SCNNode) {
        if root.childNode(withName: "htChmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChmGrass(on root: SCNNode) {
        if root.childNode(withName: "htChmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChmStone(on root: SCNNode) {
        if root.childNode(withName: "htChmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChmSoil(on root: SCNNode) {
        if root.childNode(withName: "htChmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChmCloth(on root: SCNNode) {
        if root.childNode(withName: "htChmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChmBase(on root: SCNNode) {
        if root.childNode(withName: "htChmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChmShadow(on root: SCNNode) {
        if root.childNode(withName: "htChmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
