import SceneKit
import UIKit

/// Soft HT SoftHoofOilCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofOilCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIYBlooms(on: root)
        addCIYStems(on: root)
        addCIYLeaves(on: root)
        addCIYBees(on: root)
        addCIYDew(on: root)
        addCIYGrass(on: root)
        addCIYButterfly(on: root)
        addCIYStone(on: root)
        addCIYSoil(on: root)
        addCIYCloth(on: root)
        addCIYBase(on: root)
        addCIYShadow(on: root)
        polishSoftHoofOilCanMossCrestMaterials(on: root)
    }

    private static func addCIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofOilCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIYStems(on root: SCNNode) {
        if root.childNode(withName: "htCIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofOilCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofOilCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIYBees(on root: SCNNode) {
        if root.childNode(withName: "htCIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofOilCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIYDew(on root: SCNNode) {
        if root.childNode(withName: "htCIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofOilCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofOilCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofOilCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIYStone(on root: SCNNode) {
        if root.childNode(withName: "htCIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofOilCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofOilCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofOilCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIYBase(on root: SCNNode) {
        if root.childNode(withName: "htCIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofOilCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofOilCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofOilCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
