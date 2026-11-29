import SceneKit
import UIKit

/// Soft HT SoftSaltmarshMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltmarshMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZpiBlooms(on: root)
        addZpiStems(on: root)
        addZpiLeaves(on: root)
        addZpiBees(on: root)
        addZpiDew(on: root)
        addZpiGrass(on: root)
        addZpiButterfly(on: root)
        addZpiStone(on: root)
        addZpiSoil(on: root)
        addZpiCloth(on: root)
        addZpiBase(on: root)
        addZpiShadow(on: root)
        polishSoftSaltmarshMossCrestMaterials(on: root)
    }

    private static func addZpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltmarshMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpiStems(on root: SCNNode) {
        if root.childNode(withName: "htZpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltmarshMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltmarshMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZpiBees(on root: SCNNode) {
        if root.childNode(withName: "htZpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltmarshMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpiDew(on root: SCNNode) {
        if root.childNode(withName: "htZpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltmarshMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltmarshMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltmarshMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZpiStone(on root: SCNNode) {
        if root.childNode(withName: "htZpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltmarshMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpiBase(on root: SCNNode) {
        if root.childNode(withName: "htZpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaltmarshMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltmarshMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
