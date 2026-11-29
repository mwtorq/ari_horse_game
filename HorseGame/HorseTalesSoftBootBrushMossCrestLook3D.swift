import SceneKit
import UIKit

/// Soft HT SoftBootBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFDBlooms(on: root)
        addBFDStems(on: root)
        addBFDLeaves(on: root)
        addBFDBees(on: root)
        addBFDDew(on: root)
        addBFDGrass(on: root)
        addBFDButterfly(on: root)
        addBFDStone(on: root)
        addBFDSoil(on: root)
        addBFDCloth(on: root)
        addBFDBase(on: root)
        addBFDShadow(on: root)
        polishSoftBootBrushMossCrestMaterials(on: root)
    }

    private static func addBFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFDStems(on root: SCNNode) {
        if root.childNode(withName: "htBFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFDBees(on root: SCNNode) {
        if root.childNode(withName: "htBFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFDDew(on root: SCNNode) {
        if root.childNode(withName: "htBFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFDStone(on root: SCNNode) {
        if root.childNode(withName: "htBFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFDBase(on root: SCNNode) {
        if root.childNode(withName: "htBFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
