import SceneKit
import UIKit

/// Soft HT SoftCaddisflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaddisflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbpBlooms(on: root)
        addLbpStems(on: root)
        addLbpLeaves(on: root)
        addLbpBees(on: root)
        addLbpDew(on: root)
        addLbpGrass(on: root)
        addLbpButterfly(on: root)
        addLbpStone(on: root)
        addLbpSoil(on: root)
        addLbpCloth(on: root)
        addLbpBase(on: root)
        addLbpShadow(on: root)
        polishSoftCaddisflyMossCrestMaterials(on: root)
    }

    private static func addLbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaddisflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbpStems(on root: SCNNode) {
        if root.childNode(withName: "htLbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaddisflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaddisflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbpBees(on root: SCNNode) {
        if root.childNode(withName: "htLbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaddisflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbpDew(on root: SCNNode) {
        if root.childNode(withName: "htLbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaddisflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaddisflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaddisflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbpStone(on root: SCNNode) {
        if root.childNode(withName: "htLbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaddisflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaddisflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaddisflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbpBase(on root: SCNNode) {
        if root.childNode(withName: "htLbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaddisflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbpShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCaddisflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaddisflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
