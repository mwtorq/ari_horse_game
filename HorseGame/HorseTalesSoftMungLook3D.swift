import SceneKit
import UIKit

/// Soft HT SoftMung accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMungLook3D {

    static func applyAll(on root: SCNNode) {
        addSmnBlooms(on: root)
        addSmnStems(on: root)
        addSmnLeaves(on: root)
        addSmnBees(on: root)
        addSmnDew(on: root)
        addSmnGrass(on: root)
        addSmnButterfly(on: root)
        addSmnStone(on: root)
        addSmnSoil(on: root)
        addSmnCloth(on: root)
        addSmnBase(on: root)
        addSmnShadow(on: root)
        polishSoftMungMaterials(on: root)
    }

    private static func addSmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMungBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmnStems(on root: SCNNode) {
        if root.childNode(withName: "htSmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMungStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMungLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmnBees(on root: SCNNode) {
        if root.childNode(withName: "htSmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMungBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmnDew(on root: SCNNode) {
        if root.childNode(withName: "htSmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMungDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMungGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMungButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmnStone(on root: SCNNode) {
        if root.childNode(withName: "htSmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMungStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMungSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMungCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmnBase(on root: SCNNode) {
        if root.childNode(withName: "htSmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMungBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMungShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMungMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
