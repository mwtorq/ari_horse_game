import SceneKit
import UIKit

/// Soft HT SoftMachaWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMachaWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJiiBlooms(on: root)
        addJiiStems(on: root)
        addJiiLeaves(on: root)
        addJiiBees(on: root)
        addJiiDew(on: root)
        addJiiGrass(on: root)
        addJiiButterfly(on: root)
        addJiiStone(on: root)
        addJiiSoil(on: root)
        addJiiCloth(on: root)
        addJiiBase(on: root)
        addJiiShadow(on: root)
        polishSoftMachaWheatCrestMaterials(on: root)
    }

    private static func addJiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMachaWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiiStems(on root: SCNNode) {
        if root.childNode(withName: "htJiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMachaWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMachaWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJiiBees(on root: SCNNode) {
        if root.childNode(withName: "htJiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMachaWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiiDew(on root: SCNNode) {
        if root.childNode(withName: "htJiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMachaWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMachaWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMachaWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJiiStone(on root: SCNNode) {
        if root.childNode(withName: "htJiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMachaWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachaWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachaWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiiBase(on root: SCNNode) {
        if root.childNode(withName: "htJiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachaWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJiiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachaWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMachaWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
