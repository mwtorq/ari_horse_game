import SceneKit
import UIKit

/// Soft HT SoftGardenForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardenForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFwiBlooms(on: root)
        addFwiStems(on: root)
        addFwiLeaves(on: root)
        addFwiBees(on: root)
        addFwiDew(on: root)
        addFwiGrass(on: root)
        addFwiButterfly(on: root)
        addFwiStone(on: root)
        addFwiSoil(on: root)
        addFwiCloth(on: root)
        addFwiBase(on: root)
        addFwiShadow(on: root)
        polishSoftGardenForkMossCrestMaterials(on: root)
    }

    private static func addFwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardenForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwiStems(on root: SCNNode) {
        if root.childNode(withName: "htFwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardenForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardenForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFwiBees(on root: SCNNode) {
        if root.childNode(withName: "htFwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardenForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwiDew(on root: SCNNode) {
        if root.childNode(withName: "htFwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardenForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardenForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardenForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFwiStone(on root: SCNNode) {
        if root.childNode(withName: "htFwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardenForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwiBase(on root: SCNNode) {
        if root.childNode(withName: "htFwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFwiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardenForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
