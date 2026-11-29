import SceneKit
import UIKit

/// Soft HT SoftQuinoaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuinoaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQuiBlooms(on: root)
        addQuiStems(on: root)
        addQuiLeaves(on: root)
        addQuiBees(on: root)
        addQuiDew(on: root)
        addQuiGrass(on: root)
        addQuiButterfly(on: root)
        addQuiStone(on: root)
        addQuiSoil(on: root)
        addQuiCloth(on: root)
        addQuiBase(on: root)
        addQuiShadow(on: root)
        polishSoftQuinoaCrestMaterials(on: root)
    }

    private static func addQuiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQuiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuinoaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuiStems(on root: SCNNode) {
        if root.childNode(withName: "htQuiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuinoaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQuiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQuiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuinoaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQuiBees(on root: SCNNode) {
        if root.childNode(withName: "htQuiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuinoaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuiDew(on root: SCNNode) {
        if root.childNode(withName: "htQuiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuinoaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQuiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQuiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuinoaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQuiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQuiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuinoaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQuiStone(on root: SCNNode) {
        if root.childNode(withName: "htQuiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuinoaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQuiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQuiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuinoaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQuiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuinoaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuiBase(on root: SCNNode) {
        if root.childNode(withName: "htQuiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuinoaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQuiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQuiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQuiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuinoaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuinoaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
