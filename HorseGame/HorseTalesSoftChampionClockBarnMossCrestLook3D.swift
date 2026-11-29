import SceneKit
import UIKit

/// Soft HT SoftChampionClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBUBlooms(on: root)
        addJBUStems(on: root)
        addJBULeaves(on: root)
        addJBUBees(on: root)
        addJBUDew(on: root)
        addJBUGrass(on: root)
        addJBUButterfly(on: root)
        addJBUStone(on: root)
        addJBUSoil(on: root)
        addJBUCloth(on: root)
        addJBUBase(on: root)
        addJBUShadow(on: root)
        polishSoftChampionClockBarnMossCrestMaterials(on: root)
    }

    private static func addJBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBUStems(on root: SCNNode) {
        if root.childNode(withName: "htJBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBUBees(on root: SCNNode) {
        if root.childNode(withName: "htJBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBUDew(on root: SCNNode) {
        if root.childNode(withName: "htJBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBUStone(on root: SCNNode) {
        if root.childNode(withName: "htJBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBUBase(on root: SCNNode) {
        if root.childNode(withName: "htJBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChampionClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
