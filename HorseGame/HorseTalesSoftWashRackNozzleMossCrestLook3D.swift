import SceneKit
import UIKit

/// Soft HT SoftWashRackNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFDBlooms(on: root)
        addHFDStems(on: root)
        addHFDLeaves(on: root)
        addHFDBees(on: root)
        addHFDDew(on: root)
        addHFDGrass(on: root)
        addHFDButterfly(on: root)
        addHFDStone(on: root)
        addHFDSoil(on: root)
        addHFDCloth(on: root)
        addHFDBase(on: root)
        addHFDShadow(on: root)
        polishSoftWashRackNozzleMossCrestMaterials(on: root)
    }

    private static func addHFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFDStems(on root: SCNNode) {
        if root.childNode(withName: "htHFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFDBees(on root: SCNNode) {
        if root.childNode(withName: "htHFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFDDew(on root: SCNNode) {
        if root.childNode(withName: "htHFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFDStone(on root: SCNNode) {
        if root.childNode(withName: "htHFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFDBase(on root: SCNNode) {
        if root.childNode(withName: "htHFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
