import SceneKit
import UIKit

/// Soft HT SoftPeltigeraCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeltigeraCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPelBlooms(on: root)
        addPelStems(on: root)
        addPelLeaves(on: root)
        addPelBees(on: root)
        addPelDew(on: root)
        addPelGrass(on: root)
        addPelButterfly(on: root)
        addPelStone(on: root)
        addPelSoil(on: root)
        addPelCloth(on: root)
        addPelBase(on: root)
        addPelShadow(on: root)
        polishSoftPeltigeraCrestMaterials(on: root)
    }

    private static func addPelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeltigeraCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPelStems(on root: SCNNode) {
        if root.childNode(withName: "htPelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeltigeraCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeltigeraCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPelBees(on root: SCNNode) {
        if root.childNode(withName: "htPelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeltigeraCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPelDew(on root: SCNNode) {
        if root.childNode(withName: "htPelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeltigeraCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPelGrass(on root: SCNNode) {
        if root.childNode(withName: "htPelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeltigeraCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeltigeraCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPelStone(on root: SCNNode) {
        if root.childNode(withName: "htPelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeltigeraCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPelSoil(on root: SCNNode) {
        if root.childNode(withName: "htPelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeltigeraCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPelCloth(on root: SCNNode) {
        if root.childNode(withName: "htPelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeltigeraCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPelBase(on root: SCNNode) {
        if root.childNode(withName: "htPelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeltigeraCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPelShadow(on root: SCNNode) {
        if root.childNode(withName: "htPelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPelShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPeltigeraCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeltigeraCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
