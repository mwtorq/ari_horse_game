import SceneKit
import UIKit

/// Soft HT SoftAirFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQWBlooms(on: root)
        addCQWStems(on: root)
        addCQWLeaves(on: root)
        addCQWBees(on: root)
        addCQWDew(on: root)
        addCQWGrass(on: root)
        addCQWButterfly(on: root)
        addCQWStone(on: root)
        addCQWSoil(on: root)
        addCQWCloth(on: root)
        addCQWBase(on: root)
        addCQWShadow(on: root)
        polishSoftAirFilterMossCrestMaterials(on: root)
    }

    private static func addCQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQWStems(on root: SCNNode) {
        if root.childNode(withName: "htCQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQWBees(on root: SCNNode) {
        if root.childNode(withName: "htCQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQWDew(on root: SCNNode) {
        if root.childNode(withName: "htCQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQWStone(on root: SCNNode) {
        if root.childNode(withName: "htCQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQWBase(on root: SCNNode) {
        if root.childNode(withName: "htCQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
