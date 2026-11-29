import SceneKit
import UIKit

/// Soft HT SoftChiveStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiveStemLook3D {

    static func applyAll(on root: SCNNode) {
        addChsBlooms(on: root)
        addChsStems(on: root)
        addChsLeaves(on: root)
        addChsBees(on: root)
        addChsDew(on: root)
        addChsGrass(on: root)
        addChsButterfly(on: root)
        addChsStone(on: root)
        addChsSoil(on: root)
        addChsCloth(on: root)
        addChsBase(on: root)
        addChsShadow(on: root)
        polishSoftChiveStemMaterials(on: root)
    }

    private static func addChsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiveStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChsStems(on root: SCNNode) {
        if root.childNode(withName: "htChsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiveStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiveStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChsBees(on root: SCNNode) {
        if root.childNode(withName: "htChsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiveStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChsDew(on root: SCNNode) {
        if root.childNode(withName: "htChsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiveStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChsGrass(on root: SCNNode) {
        if root.childNode(withName: "htChsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiveStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiveStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChsStone(on root: SCNNode) {
        if root.childNode(withName: "htChsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiveStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChsSoil(on root: SCNNode) {
        if root.childNode(withName: "htChsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChsCloth(on root: SCNNode) {
        if root.childNode(withName: "htChsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChsBase(on root: SCNNode) {
        if root.childNode(withName: "htChsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChsShadow(on root: SCNNode) {
        if root.childNode(withName: "htChsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiveStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
