import SceneKit
import UIKit

/// Soft HT SoftWasabi accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWasabiLook3D {

    static func applyAll(on root: SCNNode) {
        addSwaBlooms(on: root)
        addSwaStems(on: root)
        addSwaLeaves(on: root)
        addSwaBees(on: root)
        addSwaDew(on: root)
        addSwaGrass(on: root)
        addSwaButterfly(on: root)
        addSwaStone(on: root)
        addSwaSoil(on: root)
        addSwaCloth(on: root)
        addSwaBase(on: root)
        addSwaShadow(on: root)
        polishSoftWasabiMaterials(on: root)
    }

    private static func addSwaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWasabiBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwaStems(on root: SCNNode) {
        if root.childNode(withName: "htSwaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWasabiStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWasabiLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwaBees(on root: SCNNode) {
        if root.childNode(withName: "htSwaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWasabiBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwaDew(on root: SCNNode) {
        if root.childNode(withName: "htSwaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWasabiDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWasabiGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWasabiButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwaStone(on root: SCNNode) {
        if root.childNode(withName: "htSwaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWasabiStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWasabiSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWasabiCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwaBase(on root: SCNNode) {
        if root.childNode(withName: "htSwaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWasabiBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWasabiShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWasabiMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
