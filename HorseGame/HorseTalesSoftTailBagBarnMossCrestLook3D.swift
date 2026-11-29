import SceneKit
import UIKit

/// Soft HT SoftTailBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHDBlooms(on: root)
        addFHDStems(on: root)
        addFHDLeaves(on: root)
        addFHDBees(on: root)
        addFHDDew(on: root)
        addFHDGrass(on: root)
        addFHDButterfly(on: root)
        addFHDStone(on: root)
        addFHDSoil(on: root)
        addFHDCloth(on: root)
        addFHDBase(on: root)
        addFHDShadow(on: root)
        polishSoftTailBagBarnMossCrestMaterials(on: root)
    }

    private static func addFHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHDStems(on root: SCNNode) {
        if root.childNode(withName: "htFHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHDBees(on root: SCNNode) {
        if root.childNode(withName: "htFHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHDDew(on root: SCNNode) {
        if root.childNode(withName: "htFHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHDStone(on root: SCNNode) {
        if root.childNode(withName: "htFHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHDBase(on root: SCNNode) {
        if root.childNode(withName: "htFHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTailBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
