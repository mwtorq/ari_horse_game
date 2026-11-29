import SceneKit
import UIKit

/// Soft HT SoftIndigoBushLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndigoBushLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addIblBlooms(on: root)
        addIblStems(on: root)
        addIblLeaves(on: root)
        addIblBees(on: root)
        addIblDew(on: root)
        addIblGrass(on: root)
        addIblButterfly(on: root)
        addIblStone(on: root)
        addIblSoil(on: root)
        addIblCloth(on: root)
        addIblBase(on: root)
        addIblShadow(on: root)
        polishSoftIndigoBushLeafMaterials(on: root)
    }

    private static func addIblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndigoBushLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIblStems(on root: SCNNode) {
        if root.childNode(withName: "htIblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndigoBushLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndigoBushLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIblBees(on root: SCNNode) {
        if root.childNode(withName: "htIblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndigoBushLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIblDew(on root: SCNNode) {
        if root.childNode(withName: "htIblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndigoBushLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIblGrass(on root: SCNNode) {
        if root.childNode(withName: "htIblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndigoBushLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndigoBushLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIblStone(on root: SCNNode) {
        if root.childNode(withName: "htIblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndigoBushLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIblSoil(on root: SCNNode) {
        if root.childNode(withName: "htIblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIblCloth(on root: SCNNode) {
        if root.childNode(withName: "htIblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIblBase(on root: SCNNode) {
        if root.childNode(withName: "htIblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIblShadow(on root: SCNNode) {
        if root.childNode(withName: "htIblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIblShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndigoBushLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
