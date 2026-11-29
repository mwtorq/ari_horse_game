import SceneKit
import UIKit

/// Soft HT SoftArtistConkCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArtistConkCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCoqBlooms(on: root)
        addCoqStems(on: root)
        addCoqLeaves(on: root)
        addCoqBees(on: root)
        addCoqDew(on: root)
        addCoqGrass(on: root)
        addCoqButterfly(on: root)
        addCoqStone(on: root)
        addCoqSoil(on: root)
        addCoqCloth(on: root)
        addCoqBase(on: root)
        addCoqShadow(on: root)
        polishSoftArtistConkCrestMaterials(on: root)
    }

    private static func addCoqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCoqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softArtistConkCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoqStems(on root: SCNNode) {
        if root.childNode(withName: "htCoqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softArtistConkCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCoqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softArtistConkCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCoqBees(on root: SCNNode) {
        if root.childNode(withName: "htCoqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softArtistConkCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoqDew(on root: SCNNode) {
        if root.childNode(withName: "htCoqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softArtistConkCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCoqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCoqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softArtistConkCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCoqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCoqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softArtistConkCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoqStone(on root: SCNNode) {
        if root.childNode(withName: "htCoqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softArtistConkCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCoqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArtistConkCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCoqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArtistConkCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoqBase(on root: SCNNode) {
        if root.childNode(withName: "htCoqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArtistConkCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCoqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArtistConkCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArtistConkCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
