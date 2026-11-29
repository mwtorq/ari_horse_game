import SceneKit
import UIKit

/// Soft HT SoftFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFyiBlooms(on: root)
        addFyiStems(on: root)
        addFyiLeaves(on: root)
        addFyiBees(on: root)
        addFyiDew(on: root)
        addFyiGrass(on: root)
        addFyiButterfly(on: root)
        addFyiStone(on: root)
        addFyiSoil(on: root)
        addFyiCloth(on: root)
        addFyiBase(on: root)
        addFyiShadow(on: root)
        polishSoftFossilMossCrestMaterials(on: root)
    }

    private static func addFyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyiStems(on root: SCNNode) {
        if root.childNode(withName: "htFyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFyiBees(on root: SCNNode) {
        if root.childNode(withName: "htFyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyiDew(on root: SCNNode) {
        if root.childNode(withName: "htFyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFyiStone(on root: SCNNode) {
        if root.childNode(withName: "htFyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyiBase(on root: SCNNode) {
        if root.childNode(withName: "htFyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFyiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
