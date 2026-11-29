import SceneKit
import UIKit

/// Soft HT SoftWashRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRSBlooms(on: root)
        addFRSStems(on: root)
        addFRSLeaves(on: root)
        addFRSBees(on: root)
        addFRSDew(on: root)
        addFRSGrass(on: root)
        addFRSButterfly(on: root)
        addFRSStone(on: root)
        addFRSSoil(on: root)
        addFRSCloth(on: root)
        addFRSBase(on: root)
        addFRSShadow(on: root)
        polishSoftWashRackBarnMossCrestMaterials(on: root)
    }

    private static func addFRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRSStems(on root: SCNNode) {
        if root.childNode(withName: "htFRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRSBees(on root: SCNNode) {
        if root.childNode(withName: "htFRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRSDew(on root: SCNNode) {
        if root.childNode(withName: "htFRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRSStone(on root: SCNNode) {
        if root.childNode(withName: "htFRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRSBase(on root: SCNNode) {
        if root.childNode(withName: "htFRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
