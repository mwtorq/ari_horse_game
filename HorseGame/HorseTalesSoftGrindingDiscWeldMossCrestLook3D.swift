import SceneKit
import UIKit

/// Soft HT SoftGrindingDiscWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrindingDiscWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKMBlooms(on: root)
        addEKMStems(on: root)
        addEKMLeaves(on: root)
        addEKMBees(on: root)
        addEKMDew(on: root)
        addEKMGrass(on: root)
        addEKMButterfly(on: root)
        addEKMStone(on: root)
        addEKMSoil(on: root)
        addEKMCloth(on: root)
        addEKMBase(on: root)
        addEKMShadow(on: root)
        polishSoftGrindingDiscWeldMossCrestMaterials(on: root)
    }

    private static func addEKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrindingDiscWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKMStems(on root: SCNNode) {
        if root.childNode(withName: "htEKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrindingDiscWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrindingDiscWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKMBees(on root: SCNNode) {
        if root.childNode(withName: "htEKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrindingDiscWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKMDew(on root: SCNNode) {
        if root.childNode(withName: "htEKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrindingDiscWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrindingDiscWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrindingDiscWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKMStone(on root: SCNNode) {
        if root.childNode(withName: "htEKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrindingDiscWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrindingDiscWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrindingDiscWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKMBase(on root: SCNNode) {
        if root.childNode(withName: "htEKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrindingDiscWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrindingDiscWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrindingDiscWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
