import SceneKit
import UIKit

/// Soft HT SoftBritishSoldiersCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBritishSoldiersCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsiBlooms(on: root)
        addMsiStems(on: root)
        addMsiLeaves(on: root)
        addMsiBees(on: root)
        addMsiDew(on: root)
        addMsiGrass(on: root)
        addMsiButterfly(on: root)
        addMsiStone(on: root)
        addMsiSoil(on: root)
        addMsiCloth(on: root)
        addMsiBase(on: root)
        addMsiShadow(on: root)
        polishSoftBritishSoldiersCrestMaterials(on: root)
    }

    private static func addMsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBritishSoldiersCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsiStems(on root: SCNNode) {
        if root.childNode(withName: "htMsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBritishSoldiersCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBritishSoldiersCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsiBees(on root: SCNNode) {
        if root.childNode(withName: "htMsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBritishSoldiersCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsiDew(on root: SCNNode) {
        if root.childNode(withName: "htMsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBritishSoldiersCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBritishSoldiersCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBritishSoldiersCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsiStone(on root: SCNNode) {
        if root.childNode(withName: "htMsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBritishSoldiersCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBritishSoldiersCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBritishSoldiersCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsiBase(on root: SCNNode) {
        if root.childNode(withName: "htMsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBritishSoldiersCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBritishSoldiersCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBritishSoldiersCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
