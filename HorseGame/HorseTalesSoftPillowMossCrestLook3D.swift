import SceneKit
import UIKit

/// Soft HT SoftPillowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPillowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPirBlooms(on: root)
        addPirStems(on: root)
        addPirLeaves(on: root)
        addPirBees(on: root)
        addPirDew(on: root)
        addPirGrass(on: root)
        addPirButterfly(on: root)
        addPirStone(on: root)
        addPirSoil(on: root)
        addPirCloth(on: root)
        addPirBase(on: root)
        addPirShadow(on: root)
        polishSoftPillowMossCrestMaterials(on: root)
    }

    private static func addPirBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPirBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPillowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPirStems(on root: SCNNode) {
        if root.childNode(withName: "htPirStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPillowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPirLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPirLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPillowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPirBees(on root: SCNNode) {
        if root.childNode(withName: "htPirBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPillowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPirDew(on root: SCNNode) {
        if root.childNode(withName: "htPirDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPillowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPirGrass(on root: SCNNode) {
        if root.childNode(withName: "htPirGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPillowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPirButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPirButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPillowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPirStone(on root: SCNNode) {
        if root.childNode(withName: "htPirStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPillowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPirSoil(on root: SCNNode) {
        if root.childNode(withName: "htPirSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPillowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPirCloth(on root: SCNNode) {
        if root.childNode(withName: "htPirCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPillowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPirBase(on root: SCNNode) {
        if root.childNode(withName: "htPirBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPillowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPirShadow(on root: SCNNode) {
        if root.childNode(withName: "htPirShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPirShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPillowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPillowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
