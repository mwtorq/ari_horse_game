import SceneKit
import UIKit

/// Soft HT SoftNightLanternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNightLanternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXkoBlooms(on: root)
        addXkoStems(on: root)
        addXkoLeaves(on: root)
        addXkoBees(on: root)
        addXkoDew(on: root)
        addXkoGrass(on: root)
        addXkoButterfly(on: root)
        addXkoStone(on: root)
        addXkoSoil(on: root)
        addXkoCloth(on: root)
        addXkoBase(on: root)
        addXkoShadow(on: root)
        polishSoftNightLanternMossCrestMaterials(on: root)
    }

    private static func addXkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNightLanternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkoStems(on root: SCNNode) {
        if root.childNode(withName: "htXkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNightLanternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNightLanternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXkoBees(on root: SCNNode) {
        if root.childNode(withName: "htXkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNightLanternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkoDew(on root: SCNNode) {
        if root.childNode(withName: "htXkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNightLanternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htXkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNightLanternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNightLanternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXkoStone(on root: SCNNode) {
        if root.childNode(withName: "htXkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNightLanternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htXkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLanternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htXkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLanternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkoBase(on root: SCNNode) {
        if root.childNode(withName: "htXkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLanternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htXkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXkoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLanternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNightLanternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
