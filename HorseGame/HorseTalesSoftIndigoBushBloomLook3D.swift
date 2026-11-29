import SceneKit
import UIKit

/// Soft HT SoftIndigoBushBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndigoBushBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addIbbBlooms(on: root)
        addIbbStems(on: root)
        addIbbLeaves(on: root)
        addIbbBees(on: root)
        addIbbDew(on: root)
        addIbbGrass(on: root)
        addIbbButterfly(on: root)
        addIbbStone(on: root)
        addIbbSoil(on: root)
        addIbbCloth(on: root)
        addIbbBase(on: root)
        addIbbShadow(on: root)
        polishSoftIndigoBushBloomMaterials(on: root)
    }

    private static func addIbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndigoBushBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbbStems(on root: SCNNode) {
        if root.childNode(withName: "htIbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndigoBushBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndigoBushBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbbBees(on root: SCNNode) {
        if root.childNode(withName: "htIbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndigoBushBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbbDew(on root: SCNNode) {
        if root.childNode(withName: "htIbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndigoBushBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndigoBushBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndigoBushBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbbStone(on root: SCNNode) {
        if root.childNode(withName: "htIbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndigoBushBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbbBase(on root: SCNNode) {
        if root.childNode(withName: "htIbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndigoBushBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
