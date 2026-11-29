import SceneKit
import UIKit

/// Soft HT SoftHoofPackingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPackingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZRBlooms(on: root)
        addEZRStems(on: root)
        addEZRLeaves(on: root)
        addEZRBees(on: root)
        addEZRDew(on: root)
        addEZRGrass(on: root)
        addEZRButterfly(on: root)
        addEZRStone(on: root)
        addEZRSoil(on: root)
        addEZRCloth(on: root)
        addEZRBase(on: root)
        addEZRShadow(on: root)
        polishSoftHoofPackingMossCrestMaterials(on: root)
    }

    private static func addEZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPackingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZRStems(on root: SCNNode) {
        if root.childNode(withName: "htEZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPackingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPackingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZRBees(on root: SCNNode) {
        if root.childNode(withName: "htEZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPackingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZRDew(on root: SCNNode) {
        if root.childNode(withName: "htEZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPackingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPackingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPackingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZRStone(on root: SCNNode) {
        if root.childNode(withName: "htEZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPackingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofPackingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofPackingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZRBase(on root: SCNNode) {
        if root.childNode(withName: "htEZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofPackingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoofPackingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPackingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
