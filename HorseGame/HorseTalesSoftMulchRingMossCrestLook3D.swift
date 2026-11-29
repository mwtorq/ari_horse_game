import SceneKit
import UIKit

/// Soft HT SoftMulchRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulchRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNXBlooms(on: root)
        addDNXStems(on: root)
        addDNXLeaves(on: root)
        addDNXBees(on: root)
        addDNXDew(on: root)
        addDNXGrass(on: root)
        addDNXButterfly(on: root)
        addDNXStone(on: root)
        addDNXSoil(on: root)
        addDNXCloth(on: root)
        addDNXBase(on: root)
        addDNXShadow(on: root)
        polishSoftMulchRingMossCrestMaterials(on: root)
    }

    private static func addDNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulchRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNXStems(on root: SCNNode) {
        if root.childNode(withName: "htDNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulchRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulchRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNXBees(on root: SCNNode) {
        if root.childNode(withName: "htDNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulchRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNXDew(on root: SCNNode) {
        if root.childNode(withName: "htDNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulchRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulchRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulchRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNXStone(on root: SCNNode) {
        if root.childNode(withName: "htDNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulchRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulchRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulchRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNXBase(on root: SCNNode) {
        if root.childNode(withName: "htDNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulchRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMulchRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulchRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
