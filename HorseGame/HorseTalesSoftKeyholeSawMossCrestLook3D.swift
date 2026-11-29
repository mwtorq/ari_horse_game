import SceneKit
import UIKit

/// Soft HT SoftKeyholeSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKeyholeSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCZBlooms(on: root)
        addDCZStems(on: root)
        addDCZLeaves(on: root)
        addDCZBees(on: root)
        addDCZDew(on: root)
        addDCZGrass(on: root)
        addDCZButterfly(on: root)
        addDCZStone(on: root)
        addDCZSoil(on: root)
        addDCZCloth(on: root)
        addDCZBase(on: root)
        addDCZShadow(on: root)
        polishSoftKeyholeSawMossCrestMaterials(on: root)
    }

    private static func addDCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKeyholeSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCZStems(on root: SCNNode) {
        if root.childNode(withName: "htDCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKeyholeSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKeyholeSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCZBees(on root: SCNNode) {
        if root.childNode(withName: "htDCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKeyholeSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCZDew(on root: SCNNode) {
        if root.childNode(withName: "htDCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKeyholeSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKeyholeSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKeyholeSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCZStone(on root: SCNNode) {
        if root.childNode(withName: "htDCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKeyholeSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCZBase(on root: SCNNode) {
        if root.childNode(withName: "htDCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKeyholeSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKeyholeSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
