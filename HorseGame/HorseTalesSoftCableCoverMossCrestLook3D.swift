import SceneKit
import UIKit

/// Soft HT SoftCableCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKABlooms(on: root)
        addEKAStems(on: root)
        addEKALeaves(on: root)
        addEKABees(on: root)
        addEKADew(on: root)
        addEKAGrass(on: root)
        addEKAButterfly(on: root)
        addEKAStone(on: root)
        addEKASoil(on: root)
        addEKACloth(on: root)
        addEKABase(on: root)
        addEKAShadow(on: root)
        polishSoftCableCoverMossCrestMaterials(on: root)
    }

    private static func addEKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKAStems(on root: SCNNode) {
        if root.childNode(withName: "htEKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKABees(on root: SCNNode) {
        if root.childNode(withName: "htEKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKADew(on root: SCNNode) {
        if root.childNode(withName: "htEKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKAStone(on root: SCNNode) {
        if root.childNode(withName: "htEKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKASoil(on root: SCNNode) {
        if root.childNode(withName: "htEKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKACloth(on root: SCNNode) {
        if root.childNode(withName: "htEKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKABase(on root: SCNNode) {
        if root.childNode(withName: "htEKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
