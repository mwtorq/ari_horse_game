import SceneKit
import UIKit

/// Soft HT SoftMesaBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMesaBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsaBlooms(on: root)
        addMsaStems(on: root)
        addMsaLeaves(on: root)
        addMsaBees(on: root)
        addMsaDew(on: root)
        addMsaGrass(on: root)
        addMsaButterfly(on: root)
        addMsaStone(on: root)
        addMsaSoil(on: root)
        addMsaCloth(on: root)
        addMsaBase(on: root)
        addMsaShadow(on: root)
        polishSoftMesaBlazingCrestMaterials(on: root)
    }

    private static func addMsaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMesaBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsaStems(on root: SCNNode) {
        if root.childNode(withName: "htMsaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMesaBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMesaBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsaBees(on root: SCNNode) {
        if root.childNode(withName: "htMsaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMesaBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsaDew(on root: SCNNode) {
        if root.childNode(withName: "htMsaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMesaBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMesaBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMesaBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsaStone(on root: SCNNode) {
        if root.childNode(withName: "htMsaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMesaBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMesaBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMesaBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsaBase(on root: SCNNode) {
        if root.childNode(withName: "htMsaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMesaBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMesaBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMesaBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
