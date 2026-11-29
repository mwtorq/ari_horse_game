import SceneKit
import UIKit

/// Soft HT SoftRClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQDBlooms(on: root)
        addCQDStems(on: root)
        addCQDLeaves(on: root)
        addCQDBees(on: root)
        addCQDDew(on: root)
        addCQDGrass(on: root)
        addCQDButterfly(on: root)
        addCQDStone(on: root)
        addCQDSoil(on: root)
        addCQDCloth(on: root)
        addCQDBase(on: root)
        addCQDShadow(on: root)
        polishSoftRClipMossCrestMaterials(on: root)
    }

    private static func addCQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQDStems(on root: SCNNode) {
        if root.childNode(withName: "htCQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQDBees(on root: SCNNode) {
        if root.childNode(withName: "htCQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQDDew(on root: SCNNode) {
        if root.childNode(withName: "htCQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQDStone(on root: SCNNode) {
        if root.childNode(withName: "htCQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQDBase(on root: SCNNode) {
        if root.childNode(withName: "htCQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
