import SceneKit
import UIKit

/// Soft HT SoftCricketSongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCricketSongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEhuBlooms(on: root)
        addEhuStems(on: root)
        addEhuLeaves(on: root)
        addEhuBees(on: root)
        addEhuDew(on: root)
        addEhuGrass(on: root)
        addEhuButterfly(on: root)
        addEhuStone(on: root)
        addEhuSoil(on: root)
        addEhuCloth(on: root)
        addEhuBase(on: root)
        addEhuShadow(on: root)
        polishSoftCricketSongMossCrestMaterials(on: root)
    }

    private static func addEhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCricketSongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhuStems(on root: SCNNode) {
        if root.childNode(withName: "htEhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCricketSongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCricketSongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEhuBees(on root: SCNNode) {
        if root.childNode(withName: "htEhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCricketSongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhuDew(on root: SCNNode) {
        if root.childNode(withName: "htEhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCricketSongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htEhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCricketSongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCricketSongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhuStone(on root: SCNNode) {
        if root.childNode(withName: "htEhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCricketSongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htEhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCricketSongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htEhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCricketSongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhuBase(on root: SCNNode) {
        if root.childNode(withName: "htEhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCricketSongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htEhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCricketSongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCricketSongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
