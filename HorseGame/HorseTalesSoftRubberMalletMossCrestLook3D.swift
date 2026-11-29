import SceneKit
import UIKit

/// Soft HT SoftRubberMalletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberMalletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAJBlooms(on: root)
        addDAJStems(on: root)
        addDAJLeaves(on: root)
        addDAJBees(on: root)
        addDAJDew(on: root)
        addDAJGrass(on: root)
        addDAJButterfly(on: root)
        addDAJStone(on: root)
        addDAJSoil(on: root)
        addDAJCloth(on: root)
        addDAJBase(on: root)
        addDAJShadow(on: root)
        polishSoftRubberMalletMossCrestMaterials(on: root)
    }

    private static func addDAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberMalletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAJStems(on root: SCNNode) {
        if root.childNode(withName: "htDAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberMalletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberMalletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAJBees(on root: SCNNode) {
        if root.childNode(withName: "htDAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberMalletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAJDew(on root: SCNNode) {
        if root.childNode(withName: "htDAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberMalletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberMalletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberMalletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAJStone(on root: SCNNode) {
        if root.childNode(withName: "htDAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberMalletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRubberMalletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRubberMalletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAJBase(on root: SCNNode) {
        if root.childNode(withName: "htDAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRubberMalletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRubberMalletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberMalletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
