import SceneKit
import UIKit

/// Soft HT SoftBeanTeepeeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeanTeepeeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADFBlooms(on: root)
        addADFStems(on: root)
        addADFLeaves(on: root)
        addADFBees(on: root)
        addADFDew(on: root)
        addADFGrass(on: root)
        addADFButterfly(on: root)
        addADFStone(on: root)
        addADFSoil(on: root)
        addADFCloth(on: root)
        addADFBase(on: root)
        addADFShadow(on: root)
        polishSoftBeanTeepeeMossCrestMaterials(on: root)
    }

    private static func addADFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeanTeepeeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADFStems(on root: SCNNode) {
        if root.childNode(withName: "htADFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeanTeepeeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeanTeepeeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADFBees(on root: SCNNode) {
        if root.childNode(withName: "htADFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeanTeepeeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADFDew(on root: SCNNode) {
        if root.childNode(withName: "htADFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeanTeepeeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADFGrass(on root: SCNNode) {
        if root.childNode(withName: "htADFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeanTeepeeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeanTeepeeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADFStone(on root: SCNNode) {
        if root.childNode(withName: "htADFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeanTeepeeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADFSoil(on root: SCNNode) {
        if root.childNode(withName: "htADFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanTeepeeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADFCloth(on root: SCNNode) {
        if root.childNode(withName: "htADFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanTeepeeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADFBase(on root: SCNNode) {
        if root.childNode(withName: "htADFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanTeepeeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADFShadow(on root: SCNNode) {
        if root.childNode(withName: "htADFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanTeepeeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeanTeepeeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
