import SceneKit
import UIKit

/// Soft HT SoftFrostAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addFrtBlooms(on: root)
        addFrtStems(on: root)
        addFrtLeaves(on: root)
        addFrtBees(on: root)
        addFrtDew(on: root)
        addFrtGrass(on: root)
        addFrtButterfly(on: root)
        addFrtStone(on: root)
        addFrtSoil(on: root)
        addFrtCloth(on: root)
        addFrtBase(on: root)
        addFrtShadow(on: root)
        polishSoftFrostAsterMaterials(on: root)
    }

    private static func addFrtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFrtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrtStems(on root: SCNNode) {
        if root.childNode(withName: "htFrtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFrtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFrtBees(on root: SCNNode) {
        if root.childNode(withName: "htFrtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrtDew(on root: SCNNode) {
        if root.childNode(withName: "htFrtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFrtGrass(on root: SCNNode) {
        if root.childNode(withName: "htFrtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFrtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFrtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrtStone(on root: SCNNode) {
        if root.childNode(withName: "htFrtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrtSoil(on root: SCNNode) {
        if root.childNode(withName: "htFrtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrtCloth(on root: SCNNode) {
        if root.childNode(withName: "htFrtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrtBase(on root: SCNNode) {
        if root.childNode(withName: "htFrtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrtShadow(on root: SCNNode) {
        if root.childNode(withName: "htFrtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
