import SceneKit
import UIKit

/// Soft HT SoftHayNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXmkBlooms(on: root)
        addXmkStems(on: root)
        addXmkLeaves(on: root)
        addXmkBees(on: root)
        addXmkDew(on: root)
        addXmkGrass(on: root)
        addXmkButterfly(on: root)
        addXmkStone(on: root)
        addXmkSoil(on: root)
        addXmkCloth(on: root)
        addXmkBase(on: root)
        addXmkShadow(on: root)
        polishSoftHayNetMossCrestMaterials(on: root)
    }

    private static func addXmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmkStems(on root: SCNNode) {
        if root.childNode(withName: "htXmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXmkBees(on root: SCNNode) {
        if root.childNode(withName: "htXmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmkDew(on root: SCNNode) {
        if root.childNode(withName: "htXmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htXmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmkStone(on root: SCNNode) {
        if root.childNode(withName: "htXmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htXmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htXmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmkBase(on root: SCNNode) {
        if root.childNode(withName: "htXmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htXmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
