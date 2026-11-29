import SceneKit
import UIKit

/// Soft HT SoftDeeRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeeRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOXBlooms(on: root)
        addCOXStems(on: root)
        addCOXLeaves(on: root)
        addCOXBees(on: root)
        addCOXDew(on: root)
        addCOXGrass(on: root)
        addCOXButterfly(on: root)
        addCOXStone(on: root)
        addCOXSoil(on: root)
        addCOXCloth(on: root)
        addCOXBase(on: root)
        addCOXShadow(on: root)
        polishSoftDeeRingMossCrestMaterials(on: root)
    }

    private static func addCOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeeRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOXStems(on root: SCNNode) {
        if root.childNode(withName: "htCOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeeRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeeRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOXBees(on root: SCNNode) {
        if root.childNode(withName: "htCOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeeRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOXDew(on root: SCNNode) {
        if root.childNode(withName: "htCOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeeRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeeRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeeRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOXStone(on root: SCNNode) {
        if root.childNode(withName: "htCOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeeRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeeRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeeRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOXBase(on root: SCNNode) {
        if root.childNode(withName: "htCOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeeRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeeRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeeRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
