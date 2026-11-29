import SceneKit
import UIKit

/// Soft HT SoftEquiTrainerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEquiTrainerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVNBlooms(on: root)
        addBVNStems(on: root)
        addBVNLeaves(on: root)
        addBVNBees(on: root)
        addBVNDew(on: root)
        addBVNGrass(on: root)
        addBVNButterfly(on: root)
        addBVNStone(on: root)
        addBVNSoil(on: root)
        addBVNCloth(on: root)
        addBVNBase(on: root)
        addBVNShadow(on: root)
        polishSoftEquiTrainerMossCrestMaterials(on: root)
    }

    private static func addBVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEquiTrainerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVNStems(on root: SCNNode) {
        if root.childNode(withName: "htBVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEquiTrainerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEquiTrainerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVNBees(on root: SCNNode) {
        if root.childNode(withName: "htBVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEquiTrainerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVNDew(on root: SCNNode) {
        if root.childNode(withName: "htBVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEquiTrainerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEquiTrainerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEquiTrainerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVNStone(on root: SCNNode) {
        if root.childNode(withName: "htBVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEquiTrainerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEquiTrainerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEquiTrainerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVNBase(on root: SCNNode) {
        if root.childNode(withName: "htBVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEquiTrainerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEquiTrainerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEquiTrainerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
