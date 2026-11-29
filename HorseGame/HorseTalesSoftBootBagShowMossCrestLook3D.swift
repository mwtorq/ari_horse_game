import SceneKit
import UIKit

/// Soft HT SoftBootBagShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootBagShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTIBlooms(on: root)
        addFTIStems(on: root)
        addFTILeaves(on: root)
        addFTIBees(on: root)
        addFTIDew(on: root)
        addFTIGrass(on: root)
        addFTIButterfly(on: root)
        addFTIStone(on: root)
        addFTISoil(on: root)
        addFTICloth(on: root)
        addFTIBase(on: root)
        addFTIShadow(on: root)
        polishSoftBootBagShowMossCrestMaterials(on: root)
    }

    private static func addFTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootBagShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTIStems(on root: SCNNode) {
        if root.childNode(withName: "htFTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootBagShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootBagShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTIBees(on root: SCNNode) {
        if root.childNode(withName: "htFTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootBagShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTIDew(on root: SCNNode) {
        if root.childNode(withName: "htFTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootBagShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootBagShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootBagShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTIStone(on root: SCNNode) {
        if root.childNode(withName: "htFTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootBagShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTISoil(on root: SCNNode) {
        if root.childNode(withName: "htFTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootBagShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTICloth(on root: SCNNode) {
        if root.childNode(withName: "htFTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootBagShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTIBase(on root: SCNNode) {
        if root.childNode(withName: "htFTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootBagShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootBagShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootBagShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
