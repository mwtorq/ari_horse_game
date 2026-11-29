import SceneKit
import UIKit

/// Soft HT SoftLemonadeStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonadeStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWhuBlooms(on: root)
        addWhuStems(on: root)
        addWhuLeaves(on: root)
        addWhuBees(on: root)
        addWhuDew(on: root)
        addWhuGrass(on: root)
        addWhuButterfly(on: root)
        addWhuStone(on: root)
        addWhuSoil(on: root)
        addWhuCloth(on: root)
        addWhuBase(on: root)
        addWhuShadow(on: root)
        polishSoftLemonadeStandMossCrestMaterials(on: root)
    }

    private static func addWhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonadeStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhuStems(on root: SCNNode) {
        if root.childNode(withName: "htWhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonadeStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonadeStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWhuBees(on root: SCNNode) {
        if root.childNode(withName: "htWhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonadeStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhuDew(on root: SCNNode) {
        if root.childNode(withName: "htWhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonadeStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htWhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonadeStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonadeStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWhuStone(on root: SCNNode) {
        if root.childNode(withName: "htWhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonadeStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htWhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLemonadeStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htWhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLemonadeStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhuBase(on root: SCNNode) {
        if root.childNode(withName: "htWhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLemonadeStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htWhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLemonadeStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonadeStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
