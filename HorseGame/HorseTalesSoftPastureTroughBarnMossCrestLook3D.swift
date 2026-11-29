import SceneKit
import UIKit

/// Soft HT SoftPastureTroughBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureTroughBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZSBlooms(on: root)
        addGZSStems(on: root)
        addGZSLeaves(on: root)
        addGZSBees(on: root)
        addGZSDew(on: root)
        addGZSGrass(on: root)
        addGZSButterfly(on: root)
        addGZSStone(on: root)
        addGZSSoil(on: root)
        addGZSCloth(on: root)
        addGZSBase(on: root)
        addGZSShadow(on: root)
        polishSoftPastureTroughBarnMossCrestMaterials(on: root)
    }

    private static func addGZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureTroughBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZSStems(on root: SCNNode) {
        if root.childNode(withName: "htGZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureTroughBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureTroughBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZSBees(on root: SCNNode) {
        if root.childNode(withName: "htGZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureTroughBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZSDew(on root: SCNNode) {
        if root.childNode(withName: "htGZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureTroughBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureTroughBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureTroughBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZSStone(on root: SCNNode) {
        if root.childNode(withName: "htGZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureTroughBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureTroughBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureTroughBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZSBase(on root: SCNNode) {
        if root.childNode(withName: "htGZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureTroughBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureTroughBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureTroughBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
