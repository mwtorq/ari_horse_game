import SceneKit
import UIKit

/// Soft HT SoftScrewExtractorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrewExtractorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEWBlooms(on: root)
        addEEWStems(on: root)
        addEEWLeaves(on: root)
        addEEWBees(on: root)
        addEEWDew(on: root)
        addEEWGrass(on: root)
        addEEWButterfly(on: root)
        addEEWStone(on: root)
        addEEWSoil(on: root)
        addEEWCloth(on: root)
        addEEWBase(on: root)
        addEEWShadow(on: root)
        polishSoftScrewExtractorMossCrestMaterials(on: root)
    }

    private static func addEEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrewExtractorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEWStems(on root: SCNNode) {
        if root.childNode(withName: "htEEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrewExtractorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrewExtractorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEWBees(on root: SCNNode) {
        if root.childNode(withName: "htEEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrewExtractorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEWDew(on root: SCNNode) {
        if root.childNode(withName: "htEEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrewExtractorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrewExtractorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrewExtractorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEWStone(on root: SCNNode) {
        if root.childNode(withName: "htEEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrewExtractorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrewExtractorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrewExtractorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEWBase(on root: SCNNode) {
        if root.childNode(withName: "htEEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrewExtractorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrewExtractorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrewExtractorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
