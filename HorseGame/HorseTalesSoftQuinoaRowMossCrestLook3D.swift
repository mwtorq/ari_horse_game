import SceneKit
import UIKit

/// Soft HT SoftQuinoaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuinoaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEDBlooms(on: root)
        addAEDStems(on: root)
        addAEDLeaves(on: root)
        addAEDBees(on: root)
        addAEDDew(on: root)
        addAEDGrass(on: root)
        addAEDButterfly(on: root)
        addAEDStone(on: root)
        addAEDSoil(on: root)
        addAEDCloth(on: root)
        addAEDBase(on: root)
        addAEDShadow(on: root)
        polishSoftQuinoaRowMossCrestMaterials(on: root)
    }

    private static func addAEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuinoaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEDStems(on root: SCNNode) {
        if root.childNode(withName: "htAEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuinoaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuinoaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEDBees(on root: SCNNode) {
        if root.childNode(withName: "htAEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuinoaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEDDew(on root: SCNNode) {
        if root.childNode(withName: "htAEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuinoaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuinoaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuinoaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEDStone(on root: SCNNode) {
        if root.childNode(withName: "htAEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuinoaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuinoaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuinoaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEDBase(on root: SCNNode) {
        if root.childNode(withName: "htAEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuinoaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuinoaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuinoaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
