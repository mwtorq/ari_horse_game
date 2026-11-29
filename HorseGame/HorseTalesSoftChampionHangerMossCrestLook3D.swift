import SceneKit
import UIKit

/// Soft HT SoftChampionHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBVBlooms(on: root)
        addJBVStems(on: root)
        addJBVLeaves(on: root)
        addJBVBees(on: root)
        addJBVDew(on: root)
        addJBVGrass(on: root)
        addJBVButterfly(on: root)
        addJBVStone(on: root)
        addJBVSoil(on: root)
        addJBVCloth(on: root)
        addJBVBase(on: root)
        addJBVShadow(on: root)
        polishSoftChampionHangerMossCrestMaterials(on: root)
    }

    private static func addJBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBVStems(on root: SCNNode) {
        if root.childNode(withName: "htJBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBVBees(on root: SCNNode) {
        if root.childNode(withName: "htJBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBVDew(on root: SCNNode) {
        if root.childNode(withName: "htJBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBVStone(on root: SCNNode) {
        if root.childNode(withName: "htJBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBVBase(on root: SCNNode) {
        if root.childNode(withName: "htJBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChampionHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
