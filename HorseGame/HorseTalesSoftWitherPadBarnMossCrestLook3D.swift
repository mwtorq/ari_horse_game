import SceneKit
import UIKit

/// Soft HT SoftWitherPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWitherPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKDBlooms(on: root)
        addFKDStems(on: root)
        addFKDLeaves(on: root)
        addFKDBees(on: root)
        addFKDDew(on: root)
        addFKDGrass(on: root)
        addFKDButterfly(on: root)
        addFKDStone(on: root)
        addFKDSoil(on: root)
        addFKDCloth(on: root)
        addFKDBase(on: root)
        addFKDShadow(on: root)
        polishSoftWitherPadBarnMossCrestMaterials(on: root)
    }

    private static func addFKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWitherPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKDStems(on root: SCNNode) {
        if root.childNode(withName: "htFKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWitherPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWitherPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKDBees(on root: SCNNode) {
        if root.childNode(withName: "htFKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWitherPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKDDew(on root: SCNNode) {
        if root.childNode(withName: "htFKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWitherPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWitherPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWitherPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKDStone(on root: SCNNode) {
        if root.childNode(withName: "htFKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWitherPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWitherPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWitherPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKDBase(on root: SCNNode) {
        if root.childNode(withName: "htFKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWitherPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWitherPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWitherPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
