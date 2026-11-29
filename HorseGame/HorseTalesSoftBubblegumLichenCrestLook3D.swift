import SceneKit
import UIKit

/// Soft HT SoftBubblegumLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBubblegumLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFviBlooms(on: root)
        addFviStems(on: root)
        addFviLeaves(on: root)
        addFviBees(on: root)
        addFviDew(on: root)
        addFviGrass(on: root)
        addFviButterfly(on: root)
        addFviStone(on: root)
        addFviSoil(on: root)
        addFviCloth(on: root)
        addFviBase(on: root)
        addFviShadow(on: root)
        polishSoftBubblegumLichenCrestMaterials(on: root)
    }

    private static func addFviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBubblegumLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFviStems(on root: SCNNode) {
        if root.childNode(withName: "htFviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBubblegumLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBubblegumLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFviBees(on root: SCNNode) {
        if root.childNode(withName: "htFviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBubblegumLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFviDew(on root: SCNNode) {
        if root.childNode(withName: "htFviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBubblegumLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFviGrass(on root: SCNNode) {
        if root.childNode(withName: "htFviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBubblegumLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBubblegumLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFviStone(on root: SCNNode) {
        if root.childNode(withName: "htFviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBubblegumLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFviSoil(on root: SCNNode) {
        if root.childNode(withName: "htFviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBubblegumLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFviCloth(on root: SCNNode) {
        if root.childNode(withName: "htFviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBubblegumLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFviBase(on root: SCNNode) {
        if root.childNode(withName: "htFviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBubblegumLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFviShadow(on root: SCNNode) {
        if root.childNode(withName: "htFviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFviShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBubblegumLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBubblegumLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
