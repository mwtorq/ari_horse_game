import SceneKit
import UIKit

/// Soft HT SoftStarTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRABlooms(on: root)
        addJRAStems(on: root)
        addJRALeaves(on: root)
        addJRABees(on: root)
        addJRADew(on: root)
        addJRAGrass(on: root)
        addJRAButterfly(on: root)
        addJRAStone(on: root)
        addJRASoil(on: root)
        addJRACloth(on: root)
        addJRABase(on: root)
        addJRAShadow(on: root)
        polishSoftStarTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRAStems(on root: SCNNode) {
        if root.childNode(withName: "htJRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRABees(on root: SCNNode) {
        if root.childNode(withName: "htJRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRADew(on root: SCNNode) {
        if root.childNode(withName: "htJRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRAStone(on root: SCNNode) {
        if root.childNode(withName: "htJRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRASoil(on root: SCNNode) {
        if root.childNode(withName: "htJRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRACloth(on root: SCNNode) {
        if root.childNode(withName: "htJRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRABase(on root: SCNNode) {
        if root.childNode(withName: "htJRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
