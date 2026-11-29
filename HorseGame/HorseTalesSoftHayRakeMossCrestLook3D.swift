import SceneKit
import UIKit

/// Soft HT SoftHayRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCATBlooms(on: root)
        addCATStems(on: root)
        addCATLeaves(on: root)
        addCATBees(on: root)
        addCATDew(on: root)
        addCATGrass(on: root)
        addCATButterfly(on: root)
        addCATStone(on: root)
        addCATSoil(on: root)
        addCATCloth(on: root)
        addCATBase(on: root)
        addCATShadow(on: root)
        polishSoftHayRakeMossCrestMaterials(on: root)
    }

    private static func addCATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCATStems(on root: SCNNode) {
        if root.childNode(withName: "htCATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCATBees(on root: SCNNode) {
        if root.childNode(withName: "htCATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCATDew(on root: SCNNode) {
        if root.childNode(withName: "htCATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCATGrass(on root: SCNNode) {
        if root.childNode(withName: "htCATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCATStone(on root: SCNNode) {
        if root.childNode(withName: "htCATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCATSoil(on root: SCNNode) {
        if root.childNode(withName: "htCATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCATCloth(on root: SCNNode) {
        if root.childNode(withName: "htCATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCATBase(on root: SCNNode) {
        if root.childNode(withName: "htCATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCATShadow(on root: SCNNode) {
        if root.childNode(withName: "htCATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCATShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
