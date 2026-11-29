import SceneKit
import UIKit

/// Soft HT SoftTrailerHitchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerHitchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUWBlooms(on: root)
        addFUWStems(on: root)
        addFUWLeaves(on: root)
        addFUWBees(on: root)
        addFUWDew(on: root)
        addFUWGrass(on: root)
        addFUWButterfly(on: root)
        addFUWStone(on: root)
        addFUWSoil(on: root)
        addFUWCloth(on: root)
        addFUWBase(on: root)
        addFUWShadow(on: root)
        polishSoftTrailerHitchBarnMossCrestMaterials(on: root)
    }

    private static func addFUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerHitchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUWStems(on root: SCNNode) {
        if root.childNode(withName: "htFUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerHitchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerHitchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUWBees(on root: SCNNode) {
        if root.childNode(withName: "htFUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerHitchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUWDew(on root: SCNNode) {
        if root.childNode(withName: "htFUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerHitchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerHitchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerHitchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUWStone(on root: SCNNode) {
        if root.childNode(withName: "htFUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerHitchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerHitchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerHitchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUWBase(on root: SCNNode) {
        if root.childNode(withName: "htFUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerHitchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailerHitchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerHitchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
