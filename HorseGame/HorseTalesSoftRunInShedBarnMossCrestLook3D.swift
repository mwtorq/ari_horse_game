import SceneKit
import UIKit

/// Soft HT SoftRunInShedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunInShedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYDBlooms(on: root)
        addFYDStems(on: root)
        addFYDLeaves(on: root)
        addFYDBees(on: root)
        addFYDDew(on: root)
        addFYDGrass(on: root)
        addFYDButterfly(on: root)
        addFYDStone(on: root)
        addFYDSoil(on: root)
        addFYDCloth(on: root)
        addFYDBase(on: root)
        addFYDShadow(on: root)
        polishSoftRunInShedBarnMossCrestMaterials(on: root)
    }

    private static func addFYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunInShedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYDStems(on root: SCNNode) {
        if root.childNode(withName: "htFYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunInShedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunInShedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYDBees(on root: SCNNode) {
        if root.childNode(withName: "htFYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunInShedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYDDew(on root: SCNNode) {
        if root.childNode(withName: "htFYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunInShedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunInShedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunInShedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYDStone(on root: SCNNode) {
        if root.childNode(withName: "htFYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunInShedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunInShedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunInShedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYDBase(on root: SCNNode) {
        if root.childNode(withName: "htFYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunInShedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRunInShedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunInShedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
