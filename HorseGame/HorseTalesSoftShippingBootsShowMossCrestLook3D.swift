import SceneKit
import UIKit

/// Soft HT SoftShippingBootsShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShippingBootsShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTSBlooms(on: root)
        addFTSStems(on: root)
        addFTSLeaves(on: root)
        addFTSBees(on: root)
        addFTSDew(on: root)
        addFTSGrass(on: root)
        addFTSButterfly(on: root)
        addFTSStone(on: root)
        addFTSSoil(on: root)
        addFTSCloth(on: root)
        addFTSBase(on: root)
        addFTSShadow(on: root)
        polishSoftShippingBootsShowMossCrestMaterials(on: root)
    }

    private static func addFTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShippingBootsShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTSStems(on root: SCNNode) {
        if root.childNode(withName: "htFTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShippingBootsShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShippingBootsShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTSBees(on root: SCNNode) {
        if root.childNode(withName: "htFTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShippingBootsShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTSDew(on root: SCNNode) {
        if root.childNode(withName: "htFTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShippingBootsShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShippingBootsShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShippingBootsShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTSStone(on root: SCNNode) {
        if root.childNode(withName: "htFTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShippingBootsShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShippingBootsShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShippingBootsShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTSBase(on root: SCNNode) {
        if root.childNode(withName: "htFTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShippingBootsShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShippingBootsShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShippingBootsShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
