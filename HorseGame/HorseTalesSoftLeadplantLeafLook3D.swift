import SceneKit
import UIKit

/// Soft HT SoftLeadplantLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addLdlBlooms(on: root)
        addLdlStems(on: root)
        addLdlLeaves(on: root)
        addLdlBees(on: root)
        addLdlDew(on: root)
        addLdlGrass(on: root)
        addLdlButterfly(on: root)
        addLdlStone(on: root)
        addLdlSoil(on: root)
        addLdlCloth(on: root)
        addLdlBase(on: root)
        addLdlShadow(on: root)
        polishSoftLeadplantLeafMaterials(on: root)
    }

    private static func addLdlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLdlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdlStems(on root: SCNNode) {
        if root.childNode(withName: "htLdlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLdlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLdlBees(on root: SCNNode) {
        if root.childNode(withName: "htLdlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdlDew(on root: SCNNode) {
        if root.childNode(withName: "htLdlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLdlGrass(on root: SCNNode) {
        if root.childNode(withName: "htLdlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLdlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLdlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdlStone(on root: SCNNode) {
        if root.childNode(withName: "htLdlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdlSoil(on root: SCNNode) {
        if root.childNode(withName: "htLdlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdlCloth(on root: SCNNode) {
        if root.childNode(withName: "htLdlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdlBase(on root: SCNNode) {
        if root.childNode(withName: "htLdlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLdlShadow(on root: SCNNode) {
        if root.childNode(withName: "htLdlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
