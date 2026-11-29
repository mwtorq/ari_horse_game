import SceneKit
import UIKit

/// Soft HT SoftShepherdPurseLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShepherdPurseLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSpfBlooms(on: root)
        addSpfStems(on: root)
        addSpfLeaves(on: root)
        addSpfBees(on: root)
        addSpfDew(on: root)
        addSpfGrass(on: root)
        addSpfButterfly(on: root)
        addSpfStone(on: root)
        addSpfSoil(on: root)
        addSpfCloth(on: root)
        addSpfBase(on: root)
        addSpfShadow(on: root)
        polishSoftShepherdPurseLeafMaterials(on: root)
    }

    private static func addSpfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShepherdPurseLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpfStems(on root: SCNNode) {
        if root.childNode(withName: "htSpfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShepherdPurseLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShepherdPurseLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpfBees(on root: SCNNode) {
        if root.childNode(withName: "htSpfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShepherdPurseLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpfDew(on root: SCNNode) {
        if root.childNode(withName: "htSpfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShepherdPurseLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShepherdPurseLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShepherdPurseLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpfStone(on root: SCNNode) {
        if root.childNode(withName: "htSpfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShepherdPurseLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpfBase(on root: SCNNode) {
        if root.childNode(withName: "htSpfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShepherdPurseLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShepherdPurseLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
