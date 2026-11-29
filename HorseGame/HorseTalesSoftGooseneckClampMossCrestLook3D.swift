import SceneKit
import UIKit

/// Soft HT SoftGooseneckClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGooseneckClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGWBlooms(on: root)
        addEGWStems(on: root)
        addEGWLeaves(on: root)
        addEGWBees(on: root)
        addEGWDew(on: root)
        addEGWGrass(on: root)
        addEGWButterfly(on: root)
        addEGWStone(on: root)
        addEGWSoil(on: root)
        addEGWCloth(on: root)
        addEGWBase(on: root)
        addEGWShadow(on: root)
        polishSoftGooseneckClampMossCrestMaterials(on: root)
    }

    private static func addEGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGooseneckClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGWStems(on root: SCNNode) {
        if root.childNode(withName: "htEGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGooseneckClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGooseneckClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGWBees(on root: SCNNode) {
        if root.childNode(withName: "htEGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGooseneckClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGWDew(on root: SCNNode) {
        if root.childNode(withName: "htEGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGooseneckClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGooseneckClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGooseneckClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGWStone(on root: SCNNode) {
        if root.childNode(withName: "htEGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGooseneckClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGooseneckClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGooseneckClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGWBase(on root: SCNNode) {
        if root.childNode(withName: "htEGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGooseneckClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGooseneckClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGooseneckClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
