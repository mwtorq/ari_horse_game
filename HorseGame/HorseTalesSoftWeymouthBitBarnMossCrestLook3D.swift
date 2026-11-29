import SceneKit
import UIKit

/// Soft HT SoftWeymouthBitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeymouthBitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIEBlooms(on: root)
        addFIEStems(on: root)
        addFIELeaves(on: root)
        addFIEBees(on: root)
        addFIEDew(on: root)
        addFIEGrass(on: root)
        addFIEButterfly(on: root)
        addFIEStone(on: root)
        addFIESoil(on: root)
        addFIECloth(on: root)
        addFIEBase(on: root)
        addFIEShadow(on: root)
        polishSoftWeymouthBitBarnMossCrestMaterials(on: root)
    }

    private static func addFIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeymouthBitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIEStems(on root: SCNNode) {
        if root.childNode(withName: "htFIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeymouthBitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeymouthBitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIEBees(on root: SCNNode) {
        if root.childNode(withName: "htFIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeymouthBitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIEDew(on root: SCNNode) {
        if root.childNode(withName: "htFIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeymouthBitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeymouthBitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeymouthBitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIEStone(on root: SCNNode) {
        if root.childNode(withName: "htFIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeymouthBitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIESoil(on root: SCNNode) {
        if root.childNode(withName: "htFIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeymouthBitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIECloth(on root: SCNNode) {
        if root.childNode(withName: "htFIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeymouthBitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIEBase(on root: SCNNode) {
        if root.childNode(withName: "htFIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeymouthBitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWeymouthBitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeymouthBitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
