import SceneKit
import UIKit

/// Soft HT SoftQuiltRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGniBlooms(on: root)
        addGniStems(on: root)
        addGniLeaves(on: root)
        addGniBees(on: root)
        addGniDew(on: root)
        addGniGrass(on: root)
        addGniButterfly(on: root)
        addGniStone(on: root)
        addGniSoil(on: root)
        addGniCloth(on: root)
        addGniBase(on: root)
        addGniShadow(on: root)
        polishSoftQuiltRackMossCrestMaterials(on: root)
    }

    private static func addGniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGniStems(on root: SCNNode) {
        if root.childNode(withName: "htGniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGniBees(on root: SCNNode) {
        if root.childNode(withName: "htGniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGniDew(on root: SCNNode) {
        if root.childNode(withName: "htGniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGniGrass(on root: SCNNode) {
        if root.childNode(withName: "htGniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGniStone(on root: SCNNode) {
        if root.childNode(withName: "htGniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGniSoil(on root: SCNNode) {
        if root.childNode(withName: "htGniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuiltRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGniCloth(on root: SCNNode) {
        if root.childNode(withName: "htGniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuiltRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGniBase(on root: SCNNode) {
        if root.childNode(withName: "htGniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuiltRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGniShadow(on root: SCNNode) {
        if root.childNode(withName: "htGniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGniShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuiltRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
