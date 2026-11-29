import SceneKit
import UIKit

/// Soft HT SoftFarrierWedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierWedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNABlooms(on: root)
        addHNAStems(on: root)
        addHNALeaves(on: root)
        addHNABees(on: root)
        addHNADew(on: root)
        addHNAGrass(on: root)
        addHNAButterfly(on: root)
        addHNAStone(on: root)
        addHNASoil(on: root)
        addHNACloth(on: root)
        addHNABase(on: root)
        addHNAShadow(on: root)
        polishSoftFarrierWedgeMossCrestMaterials(on: root)
    }

    private static func addHNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierWedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNAStems(on root: SCNNode) {
        if root.childNode(withName: "htHNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierWedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierWedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNABees(on root: SCNNode) {
        if root.childNode(withName: "htHNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierWedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNADew(on root: SCNNode) {
        if root.childNode(withName: "htHNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierWedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierWedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierWedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNAStone(on root: SCNNode) {
        if root.childNode(withName: "htHNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierWedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNASoil(on root: SCNNode) {
        if root.childNode(withName: "htHNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierWedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNACloth(on root: SCNNode) {
        if root.childNode(withName: "htHNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierWedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNABase(on root: SCNNode) {
        if root.childNode(withName: "htHNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierWedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFarrierWedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierWedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
