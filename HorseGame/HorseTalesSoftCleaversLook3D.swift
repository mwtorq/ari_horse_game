import SceneKit
import UIKit

/// Soft HT SoftCleavers accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCleaversLook3D {

    static func applyAll(on root: SCNNode) {
        addClrBlooms(on: root)
        addClrStems(on: root)
        addClrLeaves(on: root)
        addClrBees(on: root)
        addClrDew(on: root)
        addClrGrass(on: root)
        addClrButterfly(on: root)
        addClrStone(on: root)
        addClrSoil(on: root)
        addClrCloth(on: root)
        addClrBase(on: root)
        addClrShadow(on: root)
        polishSoftCleaversMaterials(on: root)
    }

    private static func addClrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCleaversBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClrStems(on root: SCNNode) {
        if root.childNode(withName: "htClrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCleaversStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCleaversLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClrBees(on root: SCNNode) {
        if root.childNode(withName: "htClrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCleaversBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClrDew(on root: SCNNode) {
        if root.childNode(withName: "htClrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCleaversDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClrGrass(on root: SCNNode) {
        if root.childNode(withName: "htClrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCleaversGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCleaversButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClrStone(on root: SCNNode) {
        if root.childNode(withName: "htClrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCleaversStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClrSoil(on root: SCNNode) {
        if root.childNode(withName: "htClrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCleaversSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClrCloth(on root: SCNNode) {
        if root.childNode(withName: "htClrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCleaversCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClrBase(on root: SCNNode) {
        if root.childNode(withName: "htClrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCleaversBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClrShadow(on root: SCNNode) {
        if root.childNode(withName: "htClrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCleaversShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCleaversMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
