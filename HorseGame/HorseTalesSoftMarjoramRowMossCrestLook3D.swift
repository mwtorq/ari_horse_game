import SceneKit
import UIKit

/// Soft HT SoftMarjoramRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarjoramRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHDBlooms(on: root)
        addAHDStems(on: root)
        addAHDLeaves(on: root)
        addAHDBees(on: root)
        addAHDDew(on: root)
        addAHDGrass(on: root)
        addAHDButterfly(on: root)
        addAHDStone(on: root)
        addAHDSoil(on: root)
        addAHDCloth(on: root)
        addAHDBase(on: root)
        addAHDShadow(on: root)
        polishSoftMarjoramRowMossCrestMaterials(on: root)
    }

    private static func addAHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarjoramRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHDStems(on root: SCNNode) {
        if root.childNode(withName: "htAHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarjoramRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarjoramRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHDBees(on root: SCNNode) {
        if root.childNode(withName: "htAHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarjoramRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHDDew(on root: SCNNode) {
        if root.childNode(withName: "htAHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarjoramRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarjoramRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarjoramRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHDStone(on root: SCNNode) {
        if root.childNode(withName: "htAHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarjoramRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHDBase(on root: SCNNode) {
        if root.childNode(withName: "htAHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarjoramRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarjoramRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
