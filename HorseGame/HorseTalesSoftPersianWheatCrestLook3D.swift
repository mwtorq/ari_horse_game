import SceneKit
import UIKit

/// Soft HT SoftPersianWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPersianWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCiiBlooms(on: root)
        addCiiStems(on: root)
        addCiiLeaves(on: root)
        addCiiBees(on: root)
        addCiiDew(on: root)
        addCiiGrass(on: root)
        addCiiButterfly(on: root)
        addCiiStone(on: root)
        addCiiSoil(on: root)
        addCiiCloth(on: root)
        addCiiBase(on: root)
        addCiiShadow(on: root)
        polishSoftPersianWheatCrestMaterials(on: root)
    }

    private static func addCiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPersianWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiiStems(on root: SCNNode) {
        if root.childNode(withName: "htCiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPersianWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPersianWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiiBees(on root: SCNNode) {
        if root.childNode(withName: "htCiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPersianWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiiDew(on root: SCNNode) {
        if root.childNode(withName: "htCiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPersianWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPersianWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPersianWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiiStone(on root: SCNNode) {
        if root.childNode(withName: "htCiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPersianWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPersianWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPersianWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiiBase(on root: SCNNode) {
        if root.childNode(withName: "htCiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPersianWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPersianWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPersianWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
