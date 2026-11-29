import SceneKit
import UIKit

/// Soft HT SoftManukaSalveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManukaSalveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDSBlooms(on: root)
        addFDSStems(on: root)
        addFDSLeaves(on: root)
        addFDSBees(on: root)
        addFDSDew(on: root)
        addFDSGrass(on: root)
        addFDSButterfly(on: root)
        addFDSStone(on: root)
        addFDSSoil(on: root)
        addFDSCloth(on: root)
        addFDSBase(on: root)
        addFDSShadow(on: root)
        polishSoftManukaSalveMossCrestMaterials(on: root)
    }

    private static func addFDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softManukaSalveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDSStems(on root: SCNNode) {
        if root.childNode(withName: "htFDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softManukaSalveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softManukaSalveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDSBees(on root: SCNNode) {
        if root.childNode(withName: "htFDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softManukaSalveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDSDew(on root: SCNNode) {
        if root.childNode(withName: "htFDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softManukaSalveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softManukaSalveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softManukaSalveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDSStone(on root: SCNNode) {
        if root.childNode(withName: "htFDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softManukaSalveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManukaSalveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManukaSalveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDSBase(on root: SCNNode) {
        if root.childNode(withName: "htFDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManukaSalveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softManukaSalveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManukaSalveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
