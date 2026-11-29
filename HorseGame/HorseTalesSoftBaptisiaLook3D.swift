import SceneKit
import UIKit

/// Soft HT SoftBaptisia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaLook3D {

    static func applyAll(on root: SCNNode) {
        addBtsBlooms(on: root)
        addBtsStems(on: root)
        addBtsLeaves(on: root)
        addBtsBees(on: root)
        addBtsDew(on: root)
        addBtsGrass(on: root)
        addBtsButterfly(on: root)
        addBtsStone(on: root)
        addBtsSoil(on: root)
        addBtsCloth(on: root)
        addBtsBase(on: root)
        addBtsShadow(on: root)
        polishSoftBaptisiaMaterials(on: root)
    }

    private static func addBtsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtsStems(on root: SCNNode) {
        if root.childNode(withName: "htBtsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtsBees(on root: SCNNode) {
        if root.childNode(withName: "htBtsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtsDew(on root: SCNNode) {
        if root.childNode(withName: "htBtsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtsStone(on root: SCNNode) {
        if root.childNode(withName: "htBtsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtsBase(on root: SCNNode) {
        if root.childNode(withName: "htBtsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
