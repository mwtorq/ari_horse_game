import SceneKit
import UIKit

/// Soft HT SoftHolePunchBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHolePunchBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETXBlooms(on: root)
        addETXStems(on: root)
        addETXLeaves(on: root)
        addETXBees(on: root)
        addETXDew(on: root)
        addETXGrass(on: root)
        addETXButterfly(on: root)
        addETXStone(on: root)
        addETXSoil(on: root)
        addETXCloth(on: root)
        addETXBase(on: root)
        addETXShadow(on: root)
        polishSoftHolePunchBodyMossCrestMaterials(on: root)
    }

    private static func addETXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHolePunchBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETXStems(on root: SCNNode) {
        if root.childNode(withName: "htETXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHolePunchBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHolePunchBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETXBees(on root: SCNNode) {
        if root.childNode(withName: "htETXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHolePunchBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETXDew(on root: SCNNode) {
        if root.childNode(withName: "htETXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHolePunchBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETXGrass(on root: SCNNode) {
        if root.childNode(withName: "htETXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHolePunchBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHolePunchBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETXStone(on root: SCNNode) {
        if root.childNode(withName: "htETXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHolePunchBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETXSoil(on root: SCNNode) {
        if root.childNode(withName: "htETXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolePunchBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETXCloth(on root: SCNNode) {
        if root.childNode(withName: "htETXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolePunchBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETXBase(on root: SCNNode) {
        if root.childNode(withName: "htETXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolePunchBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETXShadow(on root: SCNNode) {
        if root.childNode(withName: "htETXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolePunchBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHolePunchBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
