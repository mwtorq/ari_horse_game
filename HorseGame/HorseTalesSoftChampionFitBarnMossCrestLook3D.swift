import SceneKit
import UIKit

/// Soft HT SoftChampionFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBQBlooms(on: root)
        addJBQStems(on: root)
        addJBQLeaves(on: root)
        addJBQBees(on: root)
        addJBQDew(on: root)
        addJBQGrass(on: root)
        addJBQButterfly(on: root)
        addJBQStone(on: root)
        addJBQSoil(on: root)
        addJBQCloth(on: root)
        addJBQBase(on: root)
        addJBQShadow(on: root)
        polishSoftChampionFitBarnMossCrestMaterials(on: root)
    }

    private static func addJBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBQStems(on root: SCNNode) {
        if root.childNode(withName: "htJBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBQBees(on root: SCNNode) {
        if root.childNode(withName: "htJBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBQDew(on root: SCNNode) {
        if root.childNode(withName: "htJBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBQStone(on root: SCNNode) {
        if root.childNode(withName: "htJBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBQBase(on root: SCNNode) {
        if root.childNode(withName: "htJBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
