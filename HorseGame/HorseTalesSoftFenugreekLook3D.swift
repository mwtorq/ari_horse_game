import SceneKit
import UIKit

/// Soft HT SoftFenugreek accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenugreekLook3D {

    static func applyAll(on root: SCNNode) {
        addFngBlooms(on: root)
        addFngStems(on: root)
        addFngLeaves(on: root)
        addFngBees(on: root)
        addFngDew(on: root)
        addFngGrass(on: root)
        addFngButterfly(on: root)
        addFngStone(on: root)
        addFngSoil(on: root)
        addFngCloth(on: root)
        addFngBase(on: root)
        addFngShadow(on: root)
        polishSoftFenugreekMaterials(on: root)
    }

    private static func addFngBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFngBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenugreekBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFngStems(on root: SCNNode) {
        if root.childNode(withName: "htFngStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenugreekStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFngLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFngLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenugreekLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFngBees(on root: SCNNode) {
        if root.childNode(withName: "htFngBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenugreekBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFngDew(on root: SCNNode) {
        if root.childNode(withName: "htFngDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenugreekDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFngGrass(on root: SCNNode) {
        if root.childNode(withName: "htFngGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenugreekGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFngButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFngButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenugreekButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFngStone(on root: SCNNode) {
        if root.childNode(withName: "htFngStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenugreekStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFngSoil(on root: SCNNode) {
        if root.childNode(withName: "htFngSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenugreekSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFngCloth(on root: SCNNode) {
        if root.childNode(withName: "htFngCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenugreekCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFngBase(on root: SCNNode) {
        if root.childNode(withName: "htFngBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenugreekBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFngShadow(on root: SCNNode) {
        if root.childNode(withName: "htFngShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFngShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenugreekShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenugreekMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
