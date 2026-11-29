import SceneKit
import UIKit

/// Soft HT SoftFluidFilmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFluidFilmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERABlooms(on: root)
        addERAStems(on: root)
        addERALeaves(on: root)
        addERABees(on: root)
        addERADew(on: root)
        addERAGrass(on: root)
        addERAButterfly(on: root)
        addERAStone(on: root)
        addERASoil(on: root)
        addERACloth(on: root)
        addERABase(on: root)
        addERAShadow(on: root)
        polishSoftFluidFilmMossCrestMaterials(on: root)
    }

    private static func addERABlooms(on root: SCNNode) {
        if root.childNode(withName: "htERABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFluidFilmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERAStems(on root: SCNNode) {
        if root.childNode(withName: "htERAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFluidFilmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERALeaves(on root: SCNNode) {
        if root.childNode(withName: "htERALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFluidFilmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERABees(on root: SCNNode) {
        if root.childNode(withName: "htERABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFluidFilmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERADew(on root: SCNNode) {
        if root.childNode(withName: "htERADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFluidFilmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERAGrass(on root: SCNNode) {
        if root.childNode(withName: "htERAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFluidFilmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFluidFilmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERAStone(on root: SCNNode) {
        if root.childNode(withName: "htERAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFluidFilmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERASoil(on root: SCNNode) {
        if root.childNode(withName: "htERASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFluidFilmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERACloth(on root: SCNNode) {
        if root.childNode(withName: "htERACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFluidFilmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERABase(on root: SCNNode) {
        if root.childNode(withName: "htERABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFluidFilmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERAShadow(on root: SCNNode) {
        if root.childNode(withName: "htERAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFluidFilmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFluidFilmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
