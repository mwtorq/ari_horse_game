import SceneKit
import UIKit

/// Soft HT SoftCocoaTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCocoaTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUUBlooms(on: root)
        addDUUStems(on: root)
        addDUULeaves(on: root)
        addDUUBees(on: root)
        addDUUDew(on: root)
        addDUUGrass(on: root)
        addDUUButterfly(on: root)
        addDUUStone(on: root)
        addDUUSoil(on: root)
        addDUUCloth(on: root)
        addDUUBase(on: root)
        addDUUShadow(on: root)
        polishSoftCocoaTinMossCrestMaterials(on: root)
    }

    private static func addDUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCocoaTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUUStems(on root: SCNNode) {
        if root.childNode(withName: "htDUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCocoaTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCocoaTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUUBees(on root: SCNNode) {
        if root.childNode(withName: "htDUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCocoaTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUUDew(on root: SCNNode) {
        if root.childNode(withName: "htDUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCocoaTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCocoaTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCocoaTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUUStone(on root: SCNNode) {
        if root.childNode(withName: "htDUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCocoaTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCocoaTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCocoaTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUUBase(on root: SCNNode) {
        if root.childNode(withName: "htDUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCocoaTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCocoaTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCocoaTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
