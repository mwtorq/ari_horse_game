import SceneKit
import UIKit

/// Soft HT SoftPumpkinKernel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinKernelLook3D {

    static func applyAll(on root: SCNNode) {
        addPknBlooms(on: root)
        addPknStems(on: root)
        addPknLeaves(on: root)
        addPknBees(on: root)
        addPknDew(on: root)
        addPknGrass(on: root)
        addPknButterfly(on: root)
        addPknStone(on: root)
        addPknSoil(on: root)
        addPknCloth(on: root)
        addPknBase(on: root)
        addPknShadow(on: root)
        polishSoftPumpkinKernelMaterials(on: root)
    }

    private static func addPknBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPknBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinKernelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPknStems(on root: SCNNode) {
        if root.childNode(withName: "htPknStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinKernelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPknLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPknLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinKernelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPknBees(on root: SCNNode) {
        if root.childNode(withName: "htPknBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinKernelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPknDew(on root: SCNNode) {
        if root.childNode(withName: "htPknDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinKernelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPknGrass(on root: SCNNode) {
        if root.childNode(withName: "htPknGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinKernelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPknButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPknButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinKernelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPknStone(on root: SCNNode) {
        if root.childNode(withName: "htPknStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinKernelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPknSoil(on root: SCNNode) {
        if root.childNode(withName: "htPknSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinKernelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPknCloth(on root: SCNNode) {
        if root.childNode(withName: "htPknCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinKernelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPknBase(on root: SCNNode) {
        if root.childNode(withName: "htPknBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinKernelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPknShadow(on root: SCNNode) {
        if root.childNode(withName: "htPknShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPknShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinKernelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinKernelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
