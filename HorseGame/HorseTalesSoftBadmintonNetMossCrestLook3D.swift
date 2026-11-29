import SceneKit
import UIKit

/// Soft HT SoftBadmintonNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadmintonNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDeiBlooms(on: root)
        addDeiStems(on: root)
        addDeiLeaves(on: root)
        addDeiBees(on: root)
        addDeiDew(on: root)
        addDeiGrass(on: root)
        addDeiButterfly(on: root)
        addDeiStone(on: root)
        addDeiSoil(on: root)
        addDeiCloth(on: root)
        addDeiBase(on: root)
        addDeiShadow(on: root)
        polishSoftBadmintonNetMossCrestMaterials(on: root)
    }

    private static func addDeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadmintonNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeiStems(on root: SCNNode) {
        if root.childNode(withName: "htDeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadmintonNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadmintonNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDeiBees(on root: SCNNode) {
        if root.childNode(withName: "htDeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadmintonNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeiDew(on root: SCNNode) {
        if root.childNode(withName: "htDeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadmintonNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadmintonNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadmintonNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDeiStone(on root: SCNNode) {
        if root.childNode(withName: "htDeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadmintonNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadmintonNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadmintonNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeiBase(on root: SCNNode) {
        if root.childNode(withName: "htDeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadmintonNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDeiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadmintonNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadmintonNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
