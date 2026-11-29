import SceneKit
import UIKit

/// Soft HT SoftFullChapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullChapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKSBlooms(on: root)
        addFKSStems(on: root)
        addFKSLeaves(on: root)
        addFKSBees(on: root)
        addFKSDew(on: root)
        addFKSGrass(on: root)
        addFKSButterfly(on: root)
        addFKSStone(on: root)
        addFKSSoil(on: root)
        addFKSCloth(on: root)
        addFKSBase(on: root)
        addFKSShadow(on: root)
        polishSoftFullChapBarnMossCrestMaterials(on: root)
    }

    private static func addFKSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullChapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKSStems(on root: SCNNode) {
        if root.childNode(withName: "htFKSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullChapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullChapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKSBees(on root: SCNNode) {
        if root.childNode(withName: "htFKSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullChapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKSDew(on root: SCNNode) {
        if root.childNode(withName: "htFKSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullChapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullChapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullChapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKSStone(on root: SCNNode) {
        if root.childNode(withName: "htFKSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullChapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullChapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullChapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKSBase(on root: SCNNode) {
        if root.childNode(withName: "htFKSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullChapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullChapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullChapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
