import SceneKit
import UIKit

/// Soft HT SoftLidTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAXBlooms(on: root)
        addKAXStems(on: root)
        addKAXLeaves(on: root)
        addKAXBees(on: root)
        addKAXDew(on: root)
        addKAXGrass(on: root)
        addKAXButterfly(on: root)
        addKAXStone(on: root)
        addKAXSoil(on: root)
        addKAXCloth(on: root)
        addKAXBase(on: root)
        addKAXShadow(on: root)
        polishSoftLidTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAXStems(on root: SCNNode) {
        if root.childNode(withName: "htKAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAXBees(on root: SCNNode) {
        if root.childNode(withName: "htKAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAXDew(on root: SCNNode) {
        if root.childNode(withName: "htKAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAXStone(on root: SCNNode) {
        if root.childNode(withName: "htKAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAXBase(on root: SCNNode) {
        if root.childNode(withName: "htKAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
