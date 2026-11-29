import SceneKit
import UIKit

/// Soft HT SoftStableYardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableYardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRfqBlooms(on: root)
        addRfqStems(on: root)
        addRfqLeaves(on: root)
        addRfqBees(on: root)
        addRfqDew(on: root)
        addRfqGrass(on: root)
        addRfqButterfly(on: root)
        addRfqStone(on: root)
        addRfqSoil(on: root)
        addRfqCloth(on: root)
        addRfqBase(on: root)
        addRfqShadow(on: root)
        polishSoftStableYardMossCrestMaterials(on: root)
    }

    private static func addRfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableYardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRfqStems(on root: SCNNode) {
        if root.childNode(withName: "htRfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableYardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableYardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRfqBees(on root: SCNNode) {
        if root.childNode(withName: "htRfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableYardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRfqDew(on root: SCNNode) {
        if root.childNode(withName: "htRfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableYardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htRfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableYardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableYardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRfqStone(on root: SCNNode) {
        if root.childNode(withName: "htRfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableYardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htRfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableYardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htRfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableYardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRfqBase(on root: SCNNode) {
        if root.childNode(withName: "htRfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableYardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htRfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRfqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableYardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableYardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
