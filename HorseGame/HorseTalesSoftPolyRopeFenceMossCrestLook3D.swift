import SceneKit
import UIKit

/// Soft HT SoftPolyRopeFenceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolyRopeFenceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOBBlooms(on: root)
        addCOBStems(on: root)
        addCOBLeaves(on: root)
        addCOBBees(on: root)
        addCOBDew(on: root)
        addCOBGrass(on: root)
        addCOBButterfly(on: root)
        addCOBStone(on: root)
        addCOBSoil(on: root)
        addCOBCloth(on: root)
        addCOBBase(on: root)
        addCOBShadow(on: root)
        polishSoftPolyRopeFenceMossCrestMaterials(on: root)
    }

    private static func addCOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolyRopeFenceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOBStems(on root: SCNNode) {
        if root.childNode(withName: "htCOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolyRopeFenceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolyRopeFenceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOBBees(on root: SCNNode) {
        if root.childNode(withName: "htCOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolyRopeFenceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOBDew(on root: SCNNode) {
        if root.childNode(withName: "htCOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolyRopeFenceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolyRopeFenceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolyRopeFenceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOBStone(on root: SCNNode) {
        if root.childNode(withName: "htCOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolyRopeFenceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolyRopeFenceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolyRopeFenceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOBBase(on root: SCNNode) {
        if root.childNode(withName: "htCOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolyRopeFenceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPolyRopeFenceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolyRopeFenceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
