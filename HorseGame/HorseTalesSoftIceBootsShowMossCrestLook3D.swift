import SceneKit
import UIKit

/// Soft HT SoftIceBootsShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBootsShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUCBlooms(on: root)
        addFUCStems(on: root)
        addFUCLeaves(on: root)
        addFUCBees(on: root)
        addFUCDew(on: root)
        addFUCGrass(on: root)
        addFUCButterfly(on: root)
        addFUCStone(on: root)
        addFUCSoil(on: root)
        addFUCCloth(on: root)
        addFUCBase(on: root)
        addFUCShadow(on: root)
        polishSoftIceBootsShowMossCrestMaterials(on: root)
    }

    private static func addFUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBootsShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUCStems(on root: SCNNode) {
        if root.childNode(withName: "htFUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBootsShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBootsShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUCBees(on root: SCNNode) {
        if root.childNode(withName: "htFUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBootsShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUCDew(on root: SCNNode) {
        if root.childNode(withName: "htFUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBootsShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBootsShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBootsShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUCStone(on root: SCNNode) {
        if root.childNode(withName: "htFUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBootsShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceBootsShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceBootsShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUCBase(on root: SCNNode) {
        if root.childNode(withName: "htFUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceBootsShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceBootsShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBootsShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
