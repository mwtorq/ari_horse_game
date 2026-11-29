import SceneKit
import UIKit

/// Soft HT SoftChampionDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBXBlooms(on: root)
        addJBXStems(on: root)
        addJBXLeaves(on: root)
        addJBXBees(on: root)
        addJBXDew(on: root)
        addJBXGrass(on: root)
        addJBXButterfly(on: root)
        addJBXStone(on: root)
        addJBXSoil(on: root)
        addJBXCloth(on: root)
        addJBXBase(on: root)
        addJBXShadow(on: root)
        polishSoftChampionDryBarnMossCrestMaterials(on: root)
    }

    private static func addJBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBXStems(on root: SCNNode) {
        if root.childNode(withName: "htJBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBXBees(on root: SCNNode) {
        if root.childNode(withName: "htJBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBXDew(on root: SCNNode) {
        if root.childNode(withName: "htJBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBXStone(on root: SCNNode) {
        if root.childNode(withName: "htJBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBXBase(on root: SCNNode) {
        if root.childNode(withName: "htJBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
