import SceneKit
import UIKit

/// Soft HT ShootingStar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesShootingStarLook3D {

    static func applyAll(on root: SCNNode) {
        addShsBlooms(on: root)
        addShsStems(on: root)
        addShsLeaves(on: root)
        addShsBees(on: root)
        addShsDew(on: root)
        addShsGrass(on: root)
        addShsButterfly(on: root)
        addShsStone(on: root)
        addShsSoil(on: root)
        addShsCloth(on: root)
        addShsBase(on: root)
        addShsShadow(on: root)
        polishShootingStarMaterials(on: root)
    }

    private static func addShsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.shootingStarBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.16, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShsStems(on root: SCNNode) {
        if root.childNode(withName: "htShsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.shootingStarStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.08, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.shootingStarLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.19, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShsBees(on root: SCNNode) {
        if root.childNode(withName: "htShsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.shootingStarBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.26, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShsDew(on root: SCNNode) {
        if root.childNode(withName: "htShsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.shootingStarDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.09, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShsGrass(on root: SCNNode) {
        if root.childNode(withName: "htShsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.shootingStarGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.18, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.shootingStarButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.32, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShsStone(on root: SCNNode) {
        if root.childNode(withName: "htShsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.shootingStarStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShsSoil(on root: SCNNode) {
        if root.childNode(withName: "htShsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.shootingStarSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addShsCloth(on root: SCNNode) {
        if root.childNode(withName: "htShsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.shootingStarCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addShsBase(on root: SCNNode) {
        if root.childNode(withName: "htShsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.shootingStarBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addShsShadow(on root: SCNNode) {
        if root.childNode(withName: "htShsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.shootingStarShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishShootingStarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
