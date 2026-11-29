import SceneKit
import UIKit

/// Soft HT SoftArenaDragBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaDragBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYWBlooms(on: root)
        addFYWStems(on: root)
        addFYWLeaves(on: root)
        addFYWBees(on: root)
        addFYWDew(on: root)
        addFYWGrass(on: root)
        addFYWButterfly(on: root)
        addFYWStone(on: root)
        addFYWSoil(on: root)
        addFYWCloth(on: root)
        addFYWBase(on: root)
        addFYWShadow(on: root)
        polishSoftArenaDragBarnMossCrestMaterials(on: root)
    }

    private static func addFYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaDragBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYWStems(on root: SCNNode) {
        if root.childNode(withName: "htFYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaDragBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaDragBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYWBees(on root: SCNNode) {
        if root.childNode(withName: "htFYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaDragBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYWDew(on root: SCNNode) {
        if root.childNode(withName: "htFYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaDragBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaDragBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaDragBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYWStone(on root: SCNNode) {
        if root.childNode(withName: "htFYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaDragBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaDragBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaDragBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYWBase(on root: SCNNode) {
        if root.childNode(withName: "htFYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaDragBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softArenaDragBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaDragBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
