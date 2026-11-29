import SceneKit
import UIKit

/// Soft HT SoftNightRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNightRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHTBlooms(on: root)
        addFHTStems(on: root)
        addFHTLeaves(on: root)
        addFHTBees(on: root)
        addFHTDew(on: root)
        addFHTGrass(on: root)
        addFHTButterfly(on: root)
        addFHTStone(on: root)
        addFHTSoil(on: root)
        addFHTCloth(on: root)
        addFHTBase(on: root)
        addFHTShadow(on: root)
        polishSoftNightRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNightRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHTStems(on root: SCNNode) {
        if root.childNode(withName: "htFHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNightRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNightRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHTBees(on root: SCNNode) {
        if root.childNode(withName: "htFHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNightRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHTDew(on root: SCNNode) {
        if root.childNode(withName: "htFHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNightRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNightRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNightRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHTStone(on root: SCNNode) {
        if root.childNode(withName: "htFHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNightRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNightRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNightRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHTBase(on root: SCNNode) {
        if root.childNode(withName: "htFHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNightRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNightRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNightRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
