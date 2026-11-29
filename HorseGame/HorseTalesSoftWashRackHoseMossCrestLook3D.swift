import SceneKit
import UIKit

/// Soft HT SoftWashRackHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFCBlooms(on: root)
        addHFCStems(on: root)
        addHFCLeaves(on: root)
        addHFCBees(on: root)
        addHFCDew(on: root)
        addHFCGrass(on: root)
        addHFCButterfly(on: root)
        addHFCStone(on: root)
        addHFCSoil(on: root)
        addHFCCloth(on: root)
        addHFCBase(on: root)
        addHFCShadow(on: root)
        polishSoftWashRackHoseMossCrestMaterials(on: root)
    }

    private static func addHFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFCStems(on root: SCNNode) {
        if root.childNode(withName: "htHFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFCBees(on root: SCNNode) {
        if root.childNode(withName: "htHFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFCDew(on root: SCNNode) {
        if root.childNode(withName: "htHFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFCStone(on root: SCNNode) {
        if root.childNode(withName: "htHFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFCBase(on root: SCNNode) {
        if root.childNode(withName: "htHFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
